```gate
language: tw
concepts: 206
written_by: session 8 author agent (interim notes, 9 Dec 2026), resolver revision 9 Dec 2026, migrated to STANDARD §2.2 by the session 8 migration agent, 2026-12-09
```

# Twi (tw): grammar and usage notes

**Status:** the teaching notes of the Twi map, one entry per concept id in map order, in the
format of `docs/languages/STANDARD.md` §2.2. Written by the session 8 author agent on
9 December 2026 in the interim format (`docs/curriculum/notes/README.md`), reviewed by two
independent AI reviewers and a resolver (`docs/curriculum/reviews/tw.md`), and migrated to the
standard the same day. **AI only:** no native speaker or Akan linguist has reviewed the map or
these notes, and none is assumed or promised.

**What moved in the migration (9 December 2026).** The completeness table (old §1) is now the
map's `## Completeness checklist` (coverage block plus the interim tables); the pronunciation,
tone and phoneme notes (old §3) are `docs/curriculum/phonology/tw.md`; the frequency plan (old
§4) is `docs/curriculum/frequency/tw.md`; the open questions (old §5) are `owner` rows in the
review file's disagreement log and judgement calls 13–24 of the map. Each old block was
converted field by field:
- grammar: Form / Meaning and use / Typical errors / Teach and test became Form / Use /
  Pitfalls / Teach and prove;
- vocabulary: Scope, Frequency band and Entry data became Form; the map row's situations
  became Use; Pitfalls were written in the migration for the blocks that had none ([I]);
- pronunciation: Contrast became Form; the map row became Use; Pitfalls come from the old
  hard-contrasts table (old §3.5) and the block's typical errors; Scoring and minimal-pair
  families moved into Teach and prove; the full entry is in the phonology file;
- phrasing and register: Frame by label became Form, Situation became Use and Register
  boundary became Pitfalls.

The **Sources** field is new: it names the map's source codes for the concept (the reference
works were **not opened** for this file, so they keep their [I] tags) and the map row and
example cell, whose attested spellings carry [V-att] tags. One entry is new
(`confusable-verbs`), and `past-state-na` gained one sentence (past before the past); both are
listed in `reviews/tw.md`, "Post-review changes (migration)".

**Variety taught (from the map):** Asante Twi as spoken in Kumasi and in Twi media, written in
the 1978 Unified Akan Orthography with the Asante spellings native writers use today (final -ɛ
in *deɛ*, *berɛ*, *-foɔ*; *firi*), no tone marks. Akuapem spellings and forms are always
accepted and taught for recognition at B2; Fante and Bono are recognition only (C1–C2). Twi
with English words is taught as real usage: accepted, never required
[V-doc: `docs/curriculum/tw.md`, "Dialect, orthography and the code-switching decision"].

**Evidence tags** as in the standard: [V] opened at the named source on the stated date;
[V computed] counted from a named file; [V-doc] from another Okiri document (named); [I] the
author's knowledge, unchecked; *(judgement)* a placement or policy choice. **[V-att X via map]**:
the spelling is attested per the map's [V-att] tag (WAX = WAXAL `twi_tts` test transcripts, not
the `aka_asr` corpus counted for the frequency plan; AKN = akannews.com; FW2 = FineWeb-2
`twi_Latn`); the gloss is [I]. Source codes AGY (Agyekum 2006, 2010), OBENG (Obeng 2003),
YANK95 (Yankah 1995), OSAM, DOL88, FSI63, BOA05, SAAH, CHR, FORSON79 are the map's reference
codes; full references in the map's Sources. **Every grammar, usage, tone and error claim below
is [I] unless tagged otherwise**: the reference grammars were not opened by the author, the
reviewers, the resolver or the migration. Ranks quoted below refer to the WAXAL `aka_asr`
**test** split unless an entry says otherwise (method in `docs/curriculum/frequency/tw.md`).

**Old section references.** "Old notes §3.x" inside an entry is now `docs/curriculum/phonology/tw.md`; §4.x is `docs/curriculum/frequency/tw.md`.

**No invented Twi sentences.** Forms below are morphemes, particles, function words, single
citation forms and fixed greeting formulas, used as labels (`can-do.md` §3; STANDARD ground
rules). Recognition-only concepts say so. Tone is never tested by typing.

**Mastery evidence (the D6 rule, `docs/curriculum-map.md` §8, applies to every block unless it
says otherwise; resolver, 9 Dec 2026).** Recognition on day 1 and recall on a later day,
without repeating the same item; for grammar, **two independent productive routes** (typed,
Say it, scene). "Teach and prove" lines name the item types; this convention says how they
count, on both paths:
- **Lesson path:** micro-lesson items (recognition); typed recall in a fill-blank or tile item
  on a later day (recall); for grammar a typed production item plus either a Say-it line or a
  scene turn (productive).
- **Feed path:** ≥ 3 micro-lesson items (recognition); ≥ 2 concept-tagged recall quick checks
  on a later day (for grammar, choosing or typing the target form, e.g. the right copula among
  *yɛ*, *wɔ*, *de*, *ne*); ≥ 3 Say-it lines accepted on ASR word match; ≥ 1 Talk or Text scene
  whose target is the concept, with a "correct use" check.
- **Tone-only contrasts** (wo-/wɔ- before advanced-root verbs, optative against negative): the
  productive route is choosing or typing the form in a context where only one reading fits;
  ASR word match never decides them.
- **Phrasing and register, B1 and up:** the scene check names the frame (e.g. greet → title →
  mission for `visiting-and-hospitality`); the activity names in the blocks ("calm a thread",
  "steer a discussion") are scene prompts, scored by the AI rubric below.
- **C1–C2 open tasks:** an AI judge scores against a stated rubric (task done; target frame or
  formula used; register right for the addressee; Twi intelligible by ASR word match; no
  invented proverb or idiom). Pass is all five on two separate tasks *(judgement)*; the judge's
  output is logged for review, and no native rating is assumed.
- **Pronunciation:** discrimination and choice items are the evidence; Say-it feedback is
  advisory (map "Proving content" 2 and 7).

**Vocabulary entries (every vocabulary block):** each entry carries the Asante citation form,
the Akuapem variant where one exists, the plural, a pitch line (audio), and an English-loan
flag; verbs add the past form and serial uses. **Size targets** *(judgement; planning numbers,
resolver, 9 Dec 2026)* divide the map's cumulative lemma targets among the vocabulary
concepts; the rest of each band comes from the frequency stream (`docs/curriculum/frequency/tw.md`, Targets and bands; tap-to-learn and
per-lemma review) and counts toward the receptive estimate, not toward level-up.

| Level | Concept: lemma target (band: R = frequency-ranked from WAXAL, P = domain-pinned list) | Concepts | Stream | Cumulative |
|---|---|---|---|---|
| A1 | everyday 300 R; numbers-time 60 R; family 30 P; food-drink 50 P; home 40 R; colors 15 R; body 40 R; places-town 40 P; directions 20 P; jobs 30 P; days-months-seasons 25 P; common-adjectives 40 R; common-verbs 80 R; counting-people 10 P; akan-day-names 14 P | ~794 | ~100 pinned function words and formulas | ~900 |
| A2 | shopping-money 60 P; big-numbers 30 P; travel-transport 60 P; health 60 P; daily-routine 50 R; leisure-sports 60 P; describing-people 50 R; feelings 30 P; nature-animals 80 R; clothing 40 R; weather 30 P | ~550 | ~350 (ranks 901–1,800) | ~1,800 |
| B1 | work-study 150; technology 60; housing 60; everyday-admin 60; ideophones 60; abusua 40; life-events 60; confusable-verbs 20 (all P) | ~510 | ~490 | ~2,800 |
| B2 | news-media 200; society-politics 200; business 150; science-environment 150; arts-culture 150; word-building 150; chieftaincy 100 (all P) | ~1,100 | ~600 | ~4,500 |
| C1 | academic 400; proverbs-and-references 150 phrase entries; synonym-precision 200; youth-slang 150 (recognition) (all P) | ~900 | ~1,100 | ~6,500 |
| C2 | connotation-and-nuance 300; rare-and-literary 500 (all P) | ~800 | ~1,700 | ~9,000 |

Native-language error notes use the codes en, es, zh-Hans, hi, pt-BR, fr; "heritage" means Ghanaian-heritage learners, the
core audience [V-doc: map].

## A1

### `svo-word-order`
- **Form:** subject (noun or prefix) + verb + object; adjectives, numbers and determiners follow the noun; place nouns follow their ground (`locative-postpositions`).
- **Use:** the frame for every early clause; order is rigid, so it is the main way to tell subject from object (no case).
- **Pitfalls:** en, es, fr, pt-BR: put adjectives or determiners before the noun; hi: verb-final drift (Hindi is SOV); zh-Hans: little trouble with SVO.
- **Teach and prove:** taught through chunks with one slot changed; test by ordering tiles of morpheme labels and by listening for who did what. Mastery: correct order in productive items.
- **Sources:** map source column: FSI63 [I]; OSAM [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *me-* + verb + object (labels); *nsuo* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `subject-pronoun-prefixes`
- **Form:** *me-*, *wo-*, *ɔ-*/*o-*, *ɛ-*/*e-*, *yɛ-*/*ye-*, *mo-*, *wɔ-*/*wo-* on the verb; the vowel of the prefix follows the root by `vowel-harmony-atr`.
- **Use:** obligatory person marking; one third-person form for he and she, *ɛ-* for inanimate it. Second singular *wo-* and third plural *wɔ-* differ by vowel quality (and tone), a listening trap. Before advanced-root verbs, third plural *wɔ-* is written *wo-*, the same as second singular; the two then differ by tone only (`grammatical-tone`). Grading accepts either reading where context does not decide.
- **Pitfalls:** en, fr, es, pt-BR: look for a he/she split; everyone: confuses *wo-* and *wɔ-* in listening; writing the prefix as a separate word is accepted (spelling tolerance).
- **Teach and prove:** prefix + one high-frequency verb grid; production by choosing the prefix for a pictured person. At A1 the *wo-*/*wɔ-* split is tested by meaning (pictured referent), not by ear; audio discrimination waits for `vowel-harmony-atr` and `grammatical-tone` (A2).
- **Sources:** map source column: FSI63 [I]; DOL88 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *mekɔ*, *wokɔ*, *ɔkɔ*, *yɛkɔ* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `independent-pronouns`
- **Form:** *me*, *wo*, *ɔno*, *yɛn*, *mo*, *wɔn* [V-doc: map]; *ɛno* (it, that one) for a thing [I].
- **Use:** standing alone (one-word answers), after *ne* (and, with), before *deɛ* or *na* for contrast and focus; using one before a prefixed verb adds emphasis. *ɔno* is for people (often animals); for things *ɛno*, or nothing [I].
- **Pitfalls:** en, es: add the free pronoun to every clause, which sounds insistent; everyone: uses *ɔno* for things; heritage: fine.
- **Teach and prove:** "who? me" answers first, then contrast with *deɛ* at B1; test with short answers and with the free-versus-prefix choice.
- **Sources:** map source column: FSI63 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *me*, *ɔno*, *wɔn*, *ɛno* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `object-pronouns`
- **Form:** *me*, *wo*, *no*, *yɛn*, *mo*, *wɔn* after the verb; *no* for him or her.
- **Use:** a known inanimate object is normally left out rather than said as *no* [I]; *no* the pronoun and *no* the determiner are told apart by position.
- **Pitfalls:** en, fr, es: say *no* for "it" every time; fr, es, pt-BR: put the object before the verb (clitic habit).
- **Teach and prove:** contrast human and thing objects; listening items where the object is dropped; production with a pictured person as object.
- **Sources:** map source column: FSI63 [I]; OSAM [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *no* (him, her) [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `possessive-pronouns`
- **Form:** *me*, *wo*, *ne*, *yɛn*, *mo*, *wɔn* before the noun; contracted *m'*, *w'*, *n'* before a vowel (*w'anim*, *n'ani* [V-att WAX via map]).
- **Use:** possession and kinship; the same set builds place words (*ne so*, *ne nkyɛn*) and the reflexive (*ne ho*).
- **Pitfalls:** everyone: hears *ne* (his/her) as *ne* (and); en: places the possessor after the noun in copied English "of" structures.
- **Teach and prove:** family photos and "my/your" items; recognition of contracted forms in audio; apostrophe forms ' and ’ both accepted.
- **Sources:** map source column: FSI63 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *me*, *ne* (labels); *w'anim* [V-att WAX], *n'ani* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `noun-possession-associative`
- **Form:** possessor noun + possessed noun, no linker; the possessed noun's tone may change [I] (added by the resolver, 9 Dec 2026). The same order builds compounds and the place words (noun + *so*, *mu*, *anim*).
- **Use:** "Kofi's house", "the teacher's child"; family, home and names from the first lesson.
- **Pitfalls:** en: looks for *'s*; es, fr, pt-BR: put the possessed noun first with a "de/of" word; hi: looks for a *kā*-type linker; zh-Hans: looks for 的.
- **Teach and prove:** whose-is-it pictures; order tiles of two nouns; the tone change is heard, not graded. Mastery: correct order in typed recall and in one scene turn.
- **Sources:** map source column: FSI63 [I]; DOL88 [I]; added by the resolver, 9 Dec 2026 (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: possessor noun + possessed noun (labels) [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `copula-ye`
- **Form:** *yɛ*, negative *nyɛ*; with a prefix (*ɛyɛ*).
- **Use:** identity and class membership, and qualities with some adjectives; impersonal *ɛyɛ* for "it is (good, sweet, how much)".
- **Pitfalls:** es, pt-BR: map ser/estar wrongly (location is not *yɛ*); en: uses *yɛ* for location and names.
- **Teach and prove:** taught as one of four "be" verbs with a picture sort (who, where, name, this-is); mastery: right copula in fresh items.
- **Sources:** map source column: FSI63 [I]; BOA05 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *yɛ*, *nyɛ* [I]; *Ɛnyɛ* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `copula-wo-location-having`
- **Form:** *wɔ* (be at, have); negative *nni* for both; *wɔ hɔ* for existence.
- **Use:** location, possession and existence; the negative is suppletive.
- **Pitfalls:** everyone: negates with *n-* + *wɔ* instead of *nni*; en: uses a "have" verb other than *wɔ*.
- **Teach and prove:** positive/negative pairs by audio; picture questions about where and who has what. Posture verbs (`posture-verbs-location`) extend it at A2.
- **Sources:** map source column: FSI63 [I]; BOA05 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *wɔ*, *nni* [I]; *nni mu* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `copula-de-names`
- **Form:** *din* + *de*; the impersonal *wɔfrɛ* frame (they call) as an alternative.
- **Use:** names only; tied to day names (`akan-day-names`).
- **Pitfalls:** en, es, fr: use *yɛ* for names; heritage: knows the chunk, not the analysis.
- **Teach and prove:** chunk first; then name substitution; production in the self-introduction task.
- **Sources:** map source column: FSI63 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *din* + *de* (frame label) [I]; *no de Ama* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `equative-ne`
- **Form:** *ne* between two noun phrases [V-att WAX via map: *Ɛno ne sika*].
- **Use:** identifying (this is X); distinct from *ne* "and, with" and from *ne* "his/her" by position and tone.
- **Pitfalls:** everyone: confuses the three *ne* forms in listening.
- **Teach and prove:** a three-way *ne* sorting task from audio; production in "this is my …" photo items.
- **Sources:** map source column: BOA05 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *Ɛno ne sika* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `definite-no-indefinite-bi`
- **Form:** *no* after the whole noun phrase; *bi* (a certain, some).
- **Use:** *no* marks known or mentioned referents; bare nouns are generic or new; *bi* marks a specific unknown or "some". Both are among the three most frequent word forms in the WAXAL Akan transcripts [V computed,  `frequency/tw.md` Targets and bands].
- **Pitfalls:** fr, es, pt-BR, en: put the article first; zh-Hans, hi: omit *no* where a known referent needs it.
- **Teach and prove:** first-mention/second-mention pairs; listening for *no* at the end of a noun phrase; production in short descriptions.
- **Sources:** map source column: FSI63 [I]; OSAM [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *Gyata no* [V-att WAX], *Berɛ bi* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `demonstratives-yi-saa`
- **Form:** *yi*/*eyi* (this) after the noun; *no* after the noun also as "that" when pointing; *ɛno* (that one) alone; *saa* (so, such, like that; *saa* … *no*, that very …); *ha* (here), *hɔ* (there) [I].
- **Use:** pointing in shops and directions; *hɔ* is extremely frequent as "there" and in *wɔ hɔ*.
- **Pitfalls:** en, es, fr: put the demonstrative before the noun; everyone: uses noun + *saa* for "that X" (resolver correction: *saa* is not the plain distal).
- **Teach and prove:** point-and-name items; *ha*/*hɔ* listening; production in buying tasks.
- **Sources:** map source column: FSI63 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *nnawɔtwe yi* [V-att WAX], *wɔ hɔ* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `noun-plural-prefixes`
- **Form:** prefix changes (*o-*/*ɔ-* → *a-*, nasal *n-*/*m-*), *-foɔ* for people, many nouns unchanged; pairs such as *onipa*/*nnipa* [V-att WAX via map].
- **Use:** plural is optional after numbers and quantifiers [I]; learners need recognition more than production at first.
- **Pitfalls:** en, es, fr, pt-BR: look for a suffix; zh-Hans: omits plural marking (often acceptable).
- **Teach and prove:** learn the plural with each person noun on the card; recognition first; production for the 20 commonest people nouns.
- **Sources:** map source column: CHR [I]; DOL88 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *abofra/mmofra*, *onipa* / *nnipa* [V-att WAX], *Ghanafoɔ* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `adjectives-after-noun`
- **Form:** noun + adjective + number + determiner (*no*/*yi*).
- **Use:** many property concepts are verbs instead (*ɛyɛ dɛ*, *ɔware*) [I]; colour words come after the noun.
- **Pitfalls:** en, zh-Hans, hi: adjective before noun; fr, es: determiner order.
- **Teach and prove:** order tiles; describing pictured objects (colour and size are the top WAXAL content words [V computed]).
- **Sources:** map source column: FSI63 [I]; BOA05 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *dua kɛseɛ* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `habitual-present`
- **Form:** subject prefix + bare verb.
- **Use:** habits, states, general truths; with stative verbs (*nim*, *pɛ*, *te*) it is the natural present.
- **Pitfalls:** en, es, fr, pt-BR: use it for "right now" (needs *re-*); hi: fine.
- **Teach and prove:** "every day" versus "now" picture pairs; mastery: choosing bare verb versus *re-* correctly.
- **Sources:** map source column: OSAM [I]; DOL88 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *mekɔ* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `progressive-re`
- **Form:** subject + *re-* + verb (*ɛredi* [V-att WAX via map]); before some roots realised differently in fast speech [I].
- **Use:** action in progress; with motion verbs also near future [I].
- **Pitfalls:** en: overuses it for states; es, fr: underuses it.
- **Teach and prove:** contrast with `habitual-present`; audio identification of *re-*.
- **Sources:** map source column: OSAM [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *me-re-kɔ* [I]; *ɛredi* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `future-be`
- **Form:** *bɛ-*; *me-* + *bɛ-* → *mɛ-*.
- **Use:** future and prediction; plans.
- **Pitfalls:** everyone: writes or hears *mɛ-* as a different prefix; confuses with the ventive *bɛ-* (come and) at A2.
- **Teach and prove:** time-word anchors (tomorrow); contraction listening; production in plans.
- **Sources:** map source column: OSAM [I]; FSI63 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *mɛ-ba* [I]; *ɔbɛboa* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `negation-nasal-prefix`
- **Form:** homorganic nasal *n-*/*m-* before the root, after the subject prefix.
- **Use:** alone it negates the habitual and the imperative; with *re-* it negates the progressive and the future (`future-negative`), with *a-* the past (`past-and-perfect-negation`) [I].
- **Pitfalls:** everyone: drops the nasal in speech (it is a short syllabic nasal) and so says the positive; en: adds a separate "not" word.
- **Teach and prove:** audio minimal pairs positive/negative; production with typed *m*/*n* choice (assimilation rule: *m* before labials).
- **Sources:** map source column: DOL88 [I]; OSAM [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *me-m-pɛ* [I]; *nkɔ afuom* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `imperatives-tw`
- **Form:** bare verb; negative *n-* + verb; *ma yɛn-* for let's, as an unanalysed chunk (its analysis is `causative-ma`, B1); plural *mo-* [I].
- **Use:** commands are softened with *mepa wo kyɛw* to elders (`polite-requests`); bare commands to elders are rude.
- **Pitfalls:** en: assumes "please" alone is enough; heritage: fine.
- **Teach and prove:** positive commands first (bare verb, needs only `habitual-present`), then negative commands as a second step once `negation-nasal-prefix` is in; role-play with an elder flag.
- **Sources:** map source column: FSI63 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *bra*, *kɔ*, *ma yɛn-* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `question-words-tw`
- **Form:** *ɛdeɛn*/*dɛn*, *hwan*, *ɛhe*, *daben*, *adɛn nti*, *sɛn*, *ahe*, *bɛn*; often fronted with *na*.
- **Use:** in situ or fronted with *na* (`focus-na`); *ahe* for prices.
- **Pitfalls:** es, fr: expect inversion; everyone: mishears *ɛhe* and *ahe*.
- **Teach and prove:** question-word-to-picture matching; price questions; production in information-gap tasks.
- **Sources:** map source column: FSI63 [I]; SAAH [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *Adɛn nti* [V-att WAX], *hwan* [V-att WAX], *ahe* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `yes-no-questions`
- **Form:** statement order with question intonation, optional final *anaa*; answers *aane*, *daabi*.
- **Use:** *anaa*: 8 tokens in 51,815 in the WAXAL Akan test transcripts [V computed]; the corpus is monologue picture description with almost no questions, so this does not measure question marking. How questions are marked is [I]: statement order, often a lengthened final vowel on a low or falling pitch (`question-intonation`).
- **Pitfalls:** fr, es: inversion; en, es, fr, pt-BR: a final rise; zh-Hans: looks for a 吗-type particle and over-uses *anaa*.
- **Teach and prove:** statement versus question audio; answer with *aane*/*daabi*.
- **Sources:** map source column: FSI63 [I]; DOL88 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *aane*, *daabi* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `locative-postpositions`
- **Form:** *wɔ* + noun + place noun: *so*, *mu*, *ase*, *akyi*, *anim*, *ho*, *nkyɛn*; in the WAXAL Akan test split *so*, *mu*, *ho*, *hɔ*, *akyi*, *anim* and *nkyɛn* rank in the top 40, *ase* 78 [V computed; ranks recomputed by the resolver].
- **Use:** body-part nouns as relational nouns (front = face, back = back).
- **Pitfalls:** en, es, fr, pt-BR: put the place word before the noun; hi: easy (postpositions).
- **Teach and prove:** scene descriptions (the WAXAL task type itself); recognition, then production of where-items.
- **Sources:** map source column: BOA05 [I]; OSAM [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *ne nkyɛn* [V-att WAX], *wɔ* … *so* (label) [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `pe-want-se`
- **Form:** *pɛ* + noun; *pɛ sɛ* + clause with its own subject prefix.
- **Use:** wants and likes; the gateway to `complementiser-se`.
- **Pitfalls:** en, es, fr: use a bare verb after *pɛ sɛ* without a subject prefix.
- **Teach and prove:** "I want X / I want to Y" pairs; mastery: subject prefix inside the *sɛ* clause.
- **Sources:** map source column: FSI63 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *Sɛ wopɛ sɛ wokɔ* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `everyday-vocab`
- **Form:** about 300 core lemmas: people, objects, places, time; the top of the spoken list (`frequency/tw.md`, Targets and bands), with pinned function words. Frequency band: WAXAL rank 1–500 after filtering, minus picture-task artefacts (`frequency/tw.md`, Build). Entry data: citation form in Asante spelling, Akuapem variant, plural, tone pattern as a pitch line (audio), English-loan flag.
- **Use:** Situations (map row): Core high-frequency words for people, objects and daily life from the spoken frequency list, including the English words Ghanaians use inside Twi.
- **Pitfalls:** everyone: learning the English loan (*table*, *car*, *phone*) as if it were the Twi lemma; it is accepted in answers but not counted. en, es, fr, pt-BR: expecting a written tone or accent to tell homographs apart; tone is heard, not written. Akuapem variants in listening are accepted, never marked wrong [I].
- **Teach and prove:** picture cards with audio; recognition then recall; English loans used inside Twi (*table*, *car*, *phone* are frequent in WAXAL [V computed]) are accepted but not counted as Twi lemmas. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: frequency list; CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `numbers-time`
- **Form:** 1–100, *nnɔn* + number for clock time, prices in cedis. Frequency band: *baako* and *mmienu* are top-30 forms [V computed]. Entry data: Asante and Akuapem forms (*mmienu*/*abien*, both attested in WAXAL [V computed]), the people-counting counterpart (`counting-people-forms`).
- **Use:** Situations (map row): Numbers 1 to 100, telling the time with nnɔn, prices; English numbers are common in fast speech and are accepted.
- **Pitfalls:** everyone: using the ordinary numbers for people (`counting-people-forms`); en: saying clock time with English word order instead of *nnɔn* + number; heritage: switching to English numbers in long prices (accepted). Asante *mmienu* and Akuapem *abien* are both right [I].
- **Teach and prove:** listening to prices and times; English numbers accepted in answers. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: FSI63 [I]; WAX (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *mmienu* [V-att WAX], *nnum* [V-att WAX], *nnɔn nnum* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `family-vocab`
- **Form:** *maame*, *papa*/*agya*, *nua*, *ba*, *nana*, spouse words. Frequency band: *maame* rank 33 and *papa* rank 72 in the WAXAL Akan test split [V computed; corrected by the resolver]. Entry data: note that *nua* covers sibling and cousin (`abusua-and-kinship`).
- **Use:** Situations (map row): Maame, papa or agya, nua (sibling, also cousin), ba, nana; the full matrilineal kin system comes at B1.
- **Pitfalls:** en, es, fr, pt-BR: taking *nua* as "brother/sister" only, when it also covers cousins; everyone: leaving out the possessive (*me*, *wo*, *ne*) when talking about a relative, although bare *maame*, *papa* and *nana* are normal in address; heritage: knows the words passively, mixes *papa* and *agya* registers [I].
- **Teach and prove:** family-tree items; heritage learners usually know these passively. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: FSI63 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *nua* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `food-drink-vocab`
- **Form:** staples (fufu, banku, kenkey, ampesi), *nkwan*, *nsuo*, fruit, drinks. Frequency band: *nsuo* top 60 [V computed]; dish names are culture-pinned, not frequency-ranked. Entry data: dish names keep their Twi spelling in English too.
- **Use:** Situations (map row): Ghanaian staples and drinks: fufu, banku, kenkey, ampesi, nkwan (soup), nsuo; dishes are usually named in Twi even in English.
- **Pitfalls:** en: translating dish names into English (*fufu*, *banku*, *kenkey* stay Twi in every language); everyone: confusing *nkwan* (soup) with a drink word; zh-Hans, hi: none specific [I].
- **Teach and prove:** chop-bar ordering role-play; picture recognition. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: frequency list; (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *nkwan* [V-att WAX], *nsuo* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `home-vocab`
- **Form:** *fie*, *dan*, compound-house words, kitchen, yard, furniture (often English). Entry data: English loans (*table*, *chair*) flagged and accepted.
- **Use:** Situations (map row): Fie (home), dan (room, house), compound house words, kitchen and yard.
- **Pitfalls:** everyone: treating *dan* as only "room" (it is also "house, building"); en: avoiding the English furniture words natives actually use (accepted) [I].
- **Teach and prove:** room-picture labelling; listening for location of objects. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: FSI63 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *fie*, *dan* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `colors-vocab`
- **Form:** *tuntum*, *fitaa*, *kɔkɔɔ* (the three core terms), colours named after things, English colour words. Frequency band: all three core terms are top-30 forms in WAXAL [V computed] (picture task bias).
- **Use:** Situations (map row): The three core colour words (tuntum, fitaa, kɔkɔɔ), colours named after things, and English colour words in everyday use.
- **Pitfalls:** en, es, fr, pt-BR: expecting a Twi word for every English colour; only three core terms are native and the rest are English or named after things; en: reading *kɔkɔɔ* as red only, when it also covers orange and reddish-brown shades [I].
- **Teach and prove:** colour sorting; accept English colour words for green, blue and others. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: DOL88 [I]; (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *fitaa* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `body-vocab`
- **Form:** body parts, especially those that build place words and feelings (*ani*, *anim*, *akyi*, *so*, *bo*, *tirim*, *nsa*, *ti*). Entry data: each entry links to its grammatical uses.
- **Use:** Situations (map row): Body parts, which also build place words (anim, akyi, so) and feeling idioms (ani, bo).
- **Pitfalls:** everyone: missing that *ani*, *anim*, *akyi*, *so* and *bo* also build place words and feeling idioms, so a body word heard in a location phrase is misread; en: reading *nsa* (hand, arm) as hand only [I].
- **Teach and prove:** picture labelling, then the place-word extension. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: FSI63 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *nsa* [V-att WAX], *ani* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `places-town-vocab`
- **Form:** market (*dwam*, *gua*), lorry station, church, school, hospital, chop bar, *Nkran*.
- **Use:** Situations (map row): Market (dwam, gua), lorry station, church, school, hospital, chop bar, Kumasi and Accra (Nkran) place names.
- **Pitfalls:** everyone: not recognising Akuapem *dwa* (market; *dwam*, in public) as the counterpart of Asante *gua*; en: saying Accra instead of *Nkran* in Twi speech (both are understood) [I].
- **Teach and prove:** map tasks; listening to where someone is going. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: frequency list; (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *Nkran* [V-att WAX], *sukuu* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `directions-vocab`
- **Form:** *benkum*, *nifa*, straight ahead, near, far, turn.
- **Use:** Situations (map row): Left, right, straight ahead, near, far, turn; giving and following simple directions.
- **Pitfalls:** en, es, fr: putting the direction word before the place noun; everyone: confusing *benkum* (left) and *nifa* (right) under time pressure; heritage: switches to English for directions (accepted) [I].
- **Teach and prove:** follow-the-route audio; production with pictured maps. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: WAX; FSI63 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *benkum* [V-att WAX], *nifa* [V-att WAX], *kɔ w'anim* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `jobs-vocab`
- **Form:** trader, farmer (*akuafoɔ*), teacher, driver, nurse; *-ni* (one) and *-foɔ* (people); English job words accepted.
- **Use:** Situations (map row): Common jobs, many built with -ni (one person) and -foɔ (people), plus English job words.
- **Pitfalls:** everyone: adding *-foɔ* to a singular job noun or *-ni* to a plural; en: inventing a Twi word where natives use the English job word [I].
- **Teach and prove:** picture matching; self-introduction slot. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: FSI63 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *akuafoɔ* [V-att WAX], *ɔkyerɛkyerɛni* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `days-months-seasons`
- **Form:** the seven day names; Akan month names for recognition; English months in use; rainy and dry seasons. Entry data: day names link to `akan-day-names`.
- **Use:** Situations (map row): The seven days, the Akan month names (recognition) with English months in everyday use, and the rainy and dry seasons.
- **Pitfalls:** everyone: producing the Akan month names, which are recognition only and rare in speech; en: assuming the weekday names are unrelated to the day names of people (`akan-day-names`) [I].
- **Teach and prove:** calendar listening; production of days only. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: WAX; (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *Dwoada* [V-att WAX], *Wukuada* [V-att WAX], *Fiada* [V-att WAX], *Memeneda* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `common-adjectives`
- **Form:** big, small, good, bad, hot, sweet, long, new, old; several are verbs in Twi [I]. Entry data: whether the item is an adjective or a property verb; plural form where it exists (`adjective-plural-agreement`).
- **Use:** Situations (map row): Big, small, good, bad, hot, sweet (dɛ), long, new, old.
- **Pitfalls:** en, es, fr, pt-BR: putting the adjective before the noun; everyone: using an adjective where Twi uses a property verb (sweet, be big), so the prefix and aspect are missing [I].
- **Teach and prove:** opposites with pictures; production in descriptions. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: frequency list (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *kɛseɛ* [V-att WAX], *hye* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `common-verbs`
- **Form:** *yɛ*, *wɔ*, *kɔ*, *ba*, *di*, *nom*, *hunu*, *pɛ*, *ka*, *te*, *tumi*, *nim*, plus posture verbs from WAXAL's top 30 (*gyina*, *si*, *hyɛ*) [V computed]. Entry data: root, past form, ventive/itive combinations, serial uses.
- **Use:** Situations (map row): The highest-frequency verbs: yɛ, wɔ, kɔ, ba, di, nom, hunu, pɛ, ka, te, tumi, nim.
- **Pitfalls:** en: reading *te* only as "hear" (it also means live, sit and understand); everyone: forgetting that *kɔ* and *ba* change form in the past (lengthening) and in the imperative (*bra*); posture verbs counted in WAXAL are inflated by the picture task, so learners may over-use them [I].
- **Teach and prove:** action pictures; aspect prefixes added as they are taught. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: frequency list (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *hunuu* [V-att WAX], *kaa* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `counting-people-forms`
- **Form:** *baako*, *baanu*, *baasa* … for people.
- **Use:** ordinary numbers for things, these for people [I]. Situations (map row): People are counted with their own forms (baako, baanu, baasa …) instead of the ordinary numbers.
- **Pitfalls:** everyone: uses ordinary numbers for people; zh-Hans: may expect a classifier.
- **Teach and prove:** "how many children" items; sorting people versus thing counts. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: CHR [I]; FSI63 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *baanu* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `akan-day-names`
- **Form:** fourteen names (male and female per weekday) and their variants.
- **Use:** identity, nicknames, first-meeting questions; culturally loaded, so taught with respect (AGY [I]). Situations (map row): Every Akan has a day name for the weekday of birth (male and female forms: Kwadwo/Adwoa, Kofi/Afua, Kwame/Ama …); a common first question and a source of identity.
- **Pitfalls:** en, es, fr, pt-BR, hi, zh-Hans: treating day names as nicknames that can be used for anyone; everyone: mixing the male and female forms; heritage: may know only the English-spelled form of their own name [I].
- **Teach and prove:** "born on which day" matching; production of one's own day name. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: WAX; AGY [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *Ama* [V-att WAX] (Saturday, female), *Kofi*, *Afua* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `open-vowels-e-o`
- **Form:** *e*/*ɛ* and *o*/*ɔ* as letters and sounds; the ATR system means each letter can cover two spoken qualities (`phonology/tw.md`, Inventory).
- **Use:** What the learner must hear and say (map row): a e ɛ i o ɔ u: ɛ and ɔ are separate letters with separate sounds, and swapping them changes words.
- **Pitfalls:** en: hears *ɛ*/*e* and *ɔ*/*o* as one vowel each and types e and o; es: one e and one o, so both contrasts are new; hi: spelling of *ɛ*/*ɔ*; pt-BR, fr: little trouble (*é*/*ê*, *ó*/*ô*) (old notes §3.5).
- **Teach and prove:** audio discrimination, then typing ɛ/ɔ. Scoring: transcript-only today (ASR output compared with the target spelling); phoneme-level scoring later. Minimal-pair families: mid-vowel pairs differing only in openness, by label (*kɔ* versus *ko* type) [I]. Full entry: `docs/curriculum/phonology/tw.md`, Concept notes.
- **Sources:** map source column: UAO78 [I]; DOL88 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *kɔ* vs *ko* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `alphabet-and-spelling-aloud`
- **Form:** the 22-letter Akan alphabet [V English Wikipedia "Akan language", https://en.wikipedia.org/wiki/Akan_language, read 2026-12-09] with ɛ and ɔ, letter names, typing ɛ and ɔ.
- **Use:** What the learner must hear and say (map row): The Akan alphabet with ɛ and ɔ, how letters are named, and typing ɛ and ɔ on a phone keyboard.
- **Pitfalls:** everyone: typing look-alike characters (Greek ε, ↄ) or chat stand-ins (*3*) for ɛ and ɔ; en: expecting c, j, q, v, x, z outside loans; heritage: spells by English habit.
- **Teach and prove:** dictation of names and places; keyboard setup screen for ɛ/ɔ. Scoring: spelling tasks; look-alike characters and chat stand-ins normalised (`phonology/tw.md`, Sound and spelling). Full entry: `docs/curriculum/phonology/tw.md`, Concept notes.
- **Sources:** map source column: UAO78 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `two-level-tones`
- **Form:** high versus low on each syllable, including syllabic nasals, and downstep (a high stepped down after a low), which the A1 pitch line already draws; lexical minimal pairs exist but tone is never written.
- **Use:** What the learner must hear and say (map row): Twi has high and low tones, and a high can be stepped down (downstep); tone distinguishes words, is not written and is learnt by ear.
- **Pitfalls:** en: stress habits flatten Twi tone; es, fr, pt-BR, hi: tone is new; zh-Hans: tone as a concept is familiar, but Twi has two level tones with downstep, not Mandarin contours (old notes §3.5).
- **Teach and prove:** pitch-line cards; same/different and odd-one-out audio items. Scoring: listening only; spoken tone feedback advisory (no validated scorer). Full entry: `docs/curriculum/phonology/tw.md`, Concept notes.
- **Sources:** map source column: DOL88 [I]; SCHFR68 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `digraph-consonants`
- **Form:** *ky*, *gy*, *hy*, *tw*, *dw*, *kw*, *hw*, *nw*, *ny* as single sounds; *tw*/*dw*/*hw* are rounded affricate/fricative sounds close to English ch, j, sh with lip rounding [I].
- **Use:** What the learner must hear and say (map row): Two-letter spellings for single sounds; tw, dw and hw sound close to ch, j and sh said with rounded lips.
- **Pitfalls:** en, es, fr, zh-Hans: say *tw*, *dw*, *hw* as two sounds or without lip rounding; everyone: reads *ky* and *gy* as k + y (old notes §3.1, §3.5).
- **Teach and prove:** read-aloud of names (*Kwadwo*, *Adwoa*); listening to *tw* versus *ky*. Scoring: transcript-only today. Full entry: `docs/curriculum/phonology/tw.md`, Concept notes.
- **Sources:** map source column: DOL88 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *Twi*, *dwom* 'song' [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `syllabic-nasals`
- **Form:** *m*, *n* as tone-bearing syllables (*mmienu*, *nnum*, negation, plurals); homorganic with the next consonant.
- **Use:** What the learner must hear and say (map row): M and n can be whole syllables with their own tone (negation, plurals); they take the place of articulation of the following consonant (m before p/b, n before t/d, ŋ before k/g).
- **Pitfalls:** en: inserts a vowel before *m*/*n* or drops the nasal, which flips negation or the plural; zh-Hans: syllabic nasals before consonants are new (old notes §3.1, §3.5).
- **Teach and prove:** count the syllables; positive/negative pairs. Scoring: listening; production checked by transcript. Full entry: `docs/curriculum/phonology/tw.md`, Concept notes.
- **Sources:** map source column: DOL88 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *mmienu*, *nnum* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `question-intonation`
- **Form:** yes/no questions are typically marked by a sentence-final low or falling pitch with lengthening of the final vowel (sometimes analysed as a low-toned question morpheme), not a global or final rise [I; to check against DOL88 and Kügler's Akan intonation work].
- **Use:** What the learner must hear and say (map row): Yes/no questions are often marked at the end by a lengthened final vowel on a low or falling pitch, not a rising one, layered over word tones; anaa is optional.
- **Pitfalls:** en, es, fr, pt-BR: a final rise; zh-Hans, hi: may expect a question particle or a rise and miss the final lengthening; heritage: perceives the melody, may use an English rise when code-switching (old notes §3.4).
- **Teach and prove:** statement versus question audio; production advisory. The reference voice's question audio is checked by the two AI reviewers against the description before any question-intonation item ships. Scoring: listening only. Full entry: `docs/curriculum/phonology/tw.md`, Concept notes.
- **Sources:** map source column: DOL88 [I]; (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `introducing-yourself`
- **Form:** name with *din* + *de*, day name, origin with *firi* and residence with *te* or *wɔ* as unanalysed chunks (analysed at A2 in `from-until-fi-kosi` and `posture-verbs-location`), job with *yɛ*.
- **Use:** meeting a relative, a classmate or an elder.
- **Pitfalls:** to elders, greet first and use a title; no bare first names.
- **Teach and prove:** guided self-introduction; mastery: all four slots correct.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *din* + *de* (frame label) [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `likes-and-dislikes`
- **Form:** *pɛ*, *ɛyɛ me dɛ* (chunk; spelling [V-att WAX via map], gloss [I]), negative with the nasal.
- **Use:** food, music, football.
- **Pitfalls:** neutral.
- **Teach and prove:** picture preference items; free production.
- **Sources:** map source column: CEFR; WAX (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *ɛyɛ me dɛ* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `everyday-transactions`
- **Form:** greet, ask the price with *ahe*, accept or say it is too much.
- **Use:** buying at a stall, chop bar, trotro fare.
- **Pitfalls:** greet before asking; titles for older sellers (*maame*, *auntie*).
- **Teach and prove:** simulated stall with prices in cedis.
- **Sources:** map source column: CEFR; (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *ahe* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `simple-online-posts`
- **Form:** greeting formulas, emoji norms; two or three high-frequency past forms (root + the past length, e.g. the past of *kɔ*, *di*, *hunu*) as copied chunks for "what I did", recognition and copy only, analysed at A2 in `past-completive`; *ɛyɛ me dɛ* for "I liked" (resolver, 9 Dec 2026). *Ayekoo* (B1) appears only as a recognised chunk.
- **Use:** greeting and commenting; saying what one did and liked.
- **Pitfalls:** chat spellings accepted when reading and writing (`informal-messages`).
- **Teach and prove:** write a three-word comment; recognise chat spellings; copy a past chunk into a "what I did" comment.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `relaying-simple-information`
- **Form:** demonstrative + number, *ka* (say).
- **Use:** passing on a name, price, time or place to someone else.
- **Pitfalls:** English relay to non-speakers is fine.
- **Teach and prove:** hear a price, tell it to a third person (two-step item).
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `greetings-politeness`
- **Form:** the *wo ho te sɛn* formula and answers, *medaase*, *mepa wo kyɛw*, *akwaaba*, leave-taking.
- **Use:** every encounter; greeting precedes any request.
- **Pitfalls:** greeting elders first and fully; the right hand.
- **Teach and prove:** greeting sequences in role-play; mastery: correct order and responses.
- **Sources:** map source column: FSI63 [I]; AGY [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *Wo ho te sɛn? Me ho yɛ.* *Medaase.* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `time-of-day-greetings`
- **Form:** *maakye*, *maaha*, *maadwo* answered with *yaa* + a word chosen by the greeter's age and sex (*agya*, *ɛna*, *nua*).
- **Use:** morning, afternoon, evening greetings.
- **Pitfalls:** the response choice is socially marked; current youth usage is an open question (map judgement call 3).
- **Teach and prove:** picture of the greeter → choose the response.
- **Sources:** map source column: FSI63 [I]; AGY [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *Maakye!* *Yaa ɛna.* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `respect-titles-and-elders`
- **Form:** *Nana*, *agya*, *maame*, *wofa*, *auntie*, *opanin*, *owura*, *awuraa*.
- **Use:** addressing elders and strangers.
- **Pitfalls:** never a bare first name to an elder; heritage learners know this passively and need production practice.
- **Teach and prove:** choose the title for a pictured person; role-play.
- **Sources:** map source column: AGY [I]; (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *Nana*, *Wofa* [I]; *Nana* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `twi-english-everyday-mixing`
- **Form:** English stems inside Twi frames (prefixes, determiners).
- **Use:** everyday speech with English nouns, numbers, technology words.
- **Pitfalls:** accepted, never required; pure Twi never marked wrong.
- **Teach and prove:** recognition of mixed captions; grading accepts both.
- **Sources:** map source column: FORSON79 [I]; (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

## A2

### `past-completive`
- **Form:** lengthened final vowel of the root; in Asante, clause-final *-ɛ*/*-eɛ* (*kɔɔ*, *kɔeɛ*, *kaeɛ* [V-att WAX via map]); tone change on the subject prefix [I].
- **Use:** completed past events; the clause-final form appears when nothing follows the verb.
- **Pitfalls:** everyone: hears no difference from the habitual; Akuapem-influenced input writes the final -e without -ɛ (accepted).
- **Teach and prove:** time-anchored pairs (yesterday/every day); listening for vowel length; production with both clause-final and non-final forms.
- **Sources:** map source column: OSAM [I]; DOL88 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *kɔɔ* [V-att WAX], *kaeɛ* [V-att WAX], *kɔeɛ* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `perfect-a`
- **Form:** *a-* before the root, third singular *wa-* (*wadi*, *agye din* [V-att WAX via map]).
- **Use:** completed with present relevance; with stative and posture verbs it gives a resulting state (has stood = is standing) (`posture-verbs-location`).
- **Pitfalls:** en: maps to English "have" only; es, fr, pt-BR: confuses with the past.
- **Teach and prove:** "already/just" contexts; state pictures; production contrasted with the past.
- **Sources:** map source column: OSAM [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *wadi* [V-att WAX], *agye din* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `past-state-na`
- **Form:** clause-initial *na* + a present, stative or progressive clause (*na* + *wɔ*, *na* + *re-* verb) [I] (added by the resolver, 9 Dec 2026).
- **Use:** "was doing", "was at", "had", "used to"; the only productive past for stative verbs like *wɔ* and *te*, and constant in narrative. With the perfect *a-*, clause-initial *na* gives the past before the past (had done) [I] (added in the migration, 9 Dec 2026, for the universal domain `g-anteriority-past`; not seen by the reviewers; map judgement call 17).
- **Pitfalls:** everyone: reads clause-initial *na* as "and"; en, es, fr: put the past suffix on *wɔ*. Three *na* to tell apart: "and" between clauses (`conjunctions-tw`), focus after a fronted word (`focus-na`), and past-time *na* at the start of a clause with no fronted word.
- **Teach and prove:** then-and-now picture pairs; a three-way *na* sorting task from text. Mastery: typed recall of *na* + progressive for "was doing" and one scene turn.
- **Sources:** map source column: OSAM [I]; BOA05 [I]; added by the resolver, 9 Dec 2026 (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *na* + clause (label) [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `past-and-perfect-negation`
- **Form:** negative past: subject + *a-* + nasal + root, no past suffix (*ma-n-kɔ* type); negative perfect: subject + nasal + root + the completive vowel (Asante *-eɛ* when clause-final). The *a-* and the suffix swap places relative to the positive forms (positive past = suffix, positive perfect = *a-*) [I] (map judgement call 1; resolver, 9 Dec 2026).
- **Use:** "didn't" and "haven't".
- **Pitfalls:** everyone: negates the positive past form directly (nasal + root + past length); puts *a-* on the negative perfect by analogy with the positive perfect; listening confusion between the two negatives.
- **Teach and prove:** audio-led; recognition before production; graded at prefix level (map "Aspect grading").
- **Sources:** map source column: OSAM [I]; DOL88 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *ma-n-kɔ* 'I didn't go' [I]; *a-*, *N-*, *-eɛ* (labels) [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `future-negative`
- **Form:** *re-* + nasal + root (not *bɛ-* + nasal) [I].
- **Use:** "will not" and also "is not doing": the same form is the negative of the progressive; context and time words tell them apart [I].
- **Pitfalls:** everyone: builds *bɛ-* + negative by analogy; reads every *re-N-* form as future and misses present-progressive negatives.
- **Teach and prove:** positive/negative future pairs; production in refusals.
- **Sources:** map source column: OSAM [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *me-re-n-kɔ* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `immediate-future-rebe`
- **Form:** *rebɛ-* (*ɔrebɛkyere* [V-att WAX via map]).
- **Use:** about to, on the way to doing, intention.
- **Pitfalls:** everyone: treats it as plain future.
- **Teach and prove:** timeline items; listening for the double prefix.
- **Sources:** map source column: OSAM [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *ɔrebɛkyere* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `serial-verbs-basic`
- **Form:** verb + verb with one subject; *fa … bra* (bring) type. After a past first verb every verb carries the past; after a future (*bɛ-*) or progressive (*re-*) first verb the later verbs take the consecutive prefix *a-* [I]; negation by rule (`negation-in-serial-verbs`).
- **Use:** does the work of prepositions and of many compound English verbs.
- **Pitfalls:** en, es, fr, pt-BR, hi: look for a preposition; everyone: puts *bɛ-* on every verb, or drops *a-* on the second verb after *bɛ-*/*re-*; zh-Hans: transfers well.
- **Teach and prove:** serial chunks as vocabulary items first; then slot substitution; mastery: producing *fa* + *bra*/*kɔ* serials in fresh contexts.
- **Sources:** map source column: OSAM [I]; BOA05 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *fa … bra* [I]; *fa w'ani kyerɛ* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `benefactive-ma`
- **Form:** main verb + object + *ma* + beneficiary.
- **Use:** doing for someone; polite requests (`polite-requests`).
- **Pitfalls:** everyone: puts *ma* first (that is the causative, `causative-ma`).
- **Teach and prove:** "do X for Y" pictures; contrast with causative at B1.
- **Sources:** map source column: OSAM [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *ma* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `instrumental-de`
- **Form:** *de* + instrument or moved thing + main verb.
- **Use:** with, using, and the thing being moved or given.
- **Pitfalls:** en: expects "with" after the verb; confuses with copula *de* (names).
- **Teach and prove:** tool pictures; sorting *de* uses; production.
- **Sources:** map source column: OSAM [I]; BOA05 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *de ne nsa* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `comparative-sen`
- **Form:** property verb + *sen*/*kyɛn* + standard; superlative *sen biara*; equality with *sɛ*/*te sɛ* (re-described 9 Dec 2026).
- **Use:** comparing prices, sizes, people.
- **Pitfalls:** en, es, fr: look for a "more" word; zh-Hans: 比-order transfer.
- **Teach and prove:** pairs of pictured items; production in shopping comparisons.
- **Sources:** map source column: FSI63 [I]; BOA05 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *ɛkyɛn* [V-att WAX]; *sen biara*, *te sɛ* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `conjunctions-tw`
- **Form:** *ne* (nouns), *na* (clauses), *nso* (also; rank 5 in WAXAL Akan test [V computed]), *nanso*, *anaa*, *enti*.
- **Use:** noun and clause coordination are different words.
- **Pitfalls:** en, es, fr: join clauses with *ne*.
- **Teach and prove:** sorting noun versus clause joins; gap fills.
- **Sources:** map source column: FSI63 [I]; WAX (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *nso* [V computed: WAXAL, rank 5]; *nanso* [V-att WAX], *anaa* [V-att WAX], *enti* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `complementiser-se`
- **Form:** *sɛ* after say, know, think, want.
- **Use:** also starts conditions (*sɛ … a*) and comparisons; context tells.
- **Pitfalls:** everyone: omits the subject prefix in the following clause.
- **Teach and prove:** say/think frames; production with a full clause.
- **Sources:** map source column: BOA05 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *kaa sɛ* [V-att WAX], *kyerɛ sɛ* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `modals-tumi-ese-se`
- **Form:** *tumi* + verb; *nim* + verb (know how to); impersonal *ɛsɛ sɛ* + clause; *ɛnsɛ sɛ*; *hia* (need) and *ɛhia sɛ* (it is necessary that) [I] (resolver, 9 Dec 2026).
- **Use:** ability, possibility, permission (*tumi*); learned skill (*nim*); obligation (*ɛsɛ sɛ*); need and necessity (*hia*, *ɛhia sɛ*).
- **Pitfalls:** en: uses *tumi* for "must"; es, fr: put the subject before *ɛsɛ*.
- **Teach and prove:** rules-and-ability items; production in advice.
- **Sources:** map source column: FSI63 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *Ɛsɛ sɛ* [V-att WAX], *ɛbɛtumi* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `impersonal-wo-passive`
- **Form:** third plural *wɔ-* + verb with the patient as object.
- **Use:** the standard passive equivalent; news uses it constantly.
- **Pitfalls:** en, es, fr: look for a passive auxiliary; misread *wɔ-* as a real "they".
- **Teach and prove:** news-headline recognition; translation-choice items.
- **Sources:** map source column: BOA05 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *Wɔwoo me Dwoada* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `itive-ventive-prefixes`
- **Form:** *kɔ-* (go and) and *bɛ-* (come and) before the root (*kɔhwɛ*, *akɔto*).
- **Use:** direction of an errand; *bɛ-* overlaps in form with the future [I].
- **Pitfalls:** everyone: reads ventive *bɛ-* as future.
- **Teach and prove:** errand pictures; contextual disambiguation items.
- **Sources:** map source column: OSAM [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *kɔhwɛ* 'go and see' [I]; *akɔto* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `possessive-dea`
- **Form:** possessor + *dea*/*deɛ*.
- **Use:** mine, yours, Kofi's; shares a form with topic *deɛ* (`topic-dee`).
- **Pitfalls:** everyone: confuses with topic *deɛ* later.
- **Teach and prove:** "whose is it" items.
- **Sources:** map source column: FSI63 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *dea*, *deɛ* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `reflexive-ho`
- **Form:** possessive + *ho* (myself); reciprocal with plural possessive + *ho*, often repeated (re-described 9 Dec 2026).
- **Use:** reflexive, emphatic self, and the *ho* of the greeting formula.
- **Pitfalls:** en: drops the possessive; es, fr: look for a clitic *se*.
- **Teach and prove:** washing/dressing pictures; reciprocal picture pairs.
- **Sources:** map source column: CHR [I]; FSI63 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *ne ho* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `quantifiers-tw`
- **Form:** *nyinaa*, *biara*, *pii*, *kakra*, *bi*, after the noun phrase.
- **Use:** re-levelled B1 → A2 (9 Dec 2026): needed for shopping and description; *nyinaa* is top 40 and *bebree* (many) top 20 in WAXAL [V computed].
- **Pitfalls:** en, es, fr: put the quantifier first.
- **Teach and prove:** quantity pictures; order tiles.
- **Sources:** map source column: FSI63 [I]; WAX; re-levelled from B1, 9 Dec 2026 (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *nyinaa* [V-att WAX], *biara* [V-att WAX], *pii* [V-att WAX], *kakra* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `posture-verbs-location`
- **Form:** *gyina* (stand), *si* (be placed, stand of things), *te* (sit, live), *da* (lie), *hyɛ* (be inside, wear) with aspect prefixes, plus a place noun; reduplicated *sisi*, *gyinagyina* for many. Word-form counts: *gyina*, *si*, *te*, *hyɛ* are top-30 word forms in the WAXAL Akan test transcripts [V computed]; senses are not disambiguated (*te* also "hear" and *te sɛ*; *si* also "build"; *hyɛ* also "wear", "order", "start"), and the corpus is picture description, which inflates location talk.
- **Use:** added 9 Dec 2026. *wɔ* is the neutral form; a posture verb is the more specific and often more natural choice for physical position [I].
- **Pitfalls:** everyone: uses *wɔ* only, which is correct but less specific.
- **Teach and prove:** scene descriptions; choose the posture verb for a pictured object.
- **Sources:** map source column: OSAM [I]; WAXAL (counted) (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *gyina*, *si*, *te*, *hyɛ* [V computed: top-30 word forms in the WAXAL `aka_asr` test transcripts; senses not disambiguated, and the picture-description corpus inflates location talk]; *da* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `indefinite-pronouns-tw`
- **Form:** *obi*, *biribi*, *baabi*; *-biara* forms; with negated verb = nobody, nothing, nowhere; *hwee*, *da* with negation (added 9 Dec 2026).
- **Use:** negative concord with the verb: the verb must be negative.
- **Pitfalls:** en: double negative feels wrong and is avoided; es, fr, pt-BR: transfer well (negative concord).
- **Teach and prove:** "nobody came / nothing" items; production with negative verb.
- **Sources:** map source column: FSI63 [I]; CHR [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *obi*, *biara* [V computed: WAXAL]; *biribi*, *baabi*, *hwee* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `from-until-fi-kosi`
- **Form:** *fi*/*firi* + source; *kɔsi* + limit; for place and time (added 9 Dec 2026).
- **Use:** routes, opening hours, origin; *firi* is the Asante spelling the map uses, *fi* Akuapem, both accepted.
- **Pitfalls:** everyone: looks for "from/to" prepositions.
- **Teach and prove:** timetable and route items.
- **Sources:** map source column: OSAM [I]; BOA05 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *firi*, *fi* [V computed: WAXAL]; *kɔsi* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `frequency-and-duration-tw`
- **Form:** *da biara*, *ɛtɔ da*, *mprɛ* + number; number + time unit with *kyɛ*/*di*; *nnɛ*, *ɛnnɛra*, *ɔkyena* (added 9 Dec 2026).
- **Use:** routines and plans.
- **Pitfalls:** en: puts frequency words at the start mechanically (often fine).
- **Teach and prove:** routine diaries; listening for how often.
- **Sources:** map source column: FSI63 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *kyɛ* [V computed: WAXAL]; *mprɛ*, *nnɛ*, *ɔkyena* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `shopping-money-vocab`
- **Form:** cedis, pesewas (*sidi*, *mpɛsewa* [V-att WAX via map]), old-cedi counting in thousands, change, discount. Frequency band: domain pinned; price words from pool transcripts later.
- **Use:** Situations (map row): Cedis and pesewas, market words, and the habit of counting money in old cedis (thousands) that learners must decode.
- **Pitfalls:** everyone: misreading old-cedi amounts (counted in thousands) as new-cedi prices; en: adding the English plural -s to loans such as *pesewa* inside Twi (plural marking on loans varies and is accepted either way) [I].
- **Teach and prove:** decode old-cedi amounts; buying simulations. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: WAX; (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *sidi* [V-att WAX], *mpɛsewa* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `big-numbers-and-years`
- **Form:** tens, *ɔha*, *apem*, years; ordinals with *di kan* and *ɛtɔ so* (re-described). Entry data: Akuapem/Asante number variants; English accepted for long numbers.
- **Use:** Situations (map row): Tens, ɔha (100), apem (1,000) and how years are read; ordinals (the first, the second) with di kan and ɛtɔ so; English is common for long numbers and is accepted.
- **Pitfalls:** everyone: mixing Asante and Akuapem number forms in one number (both accepted alone); en: reading years in English pairs (accepted); ordinal *di kan* (first) confused with *ɛtɔ so* + number for the others [I].
- **Teach and prove:** listening to years and prices. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: WAX; FSI63 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *aduasa* [V-att WAX], *apem* [V-att WAX]; *ɛtɔ so* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `travel-transport-vocab`
- **Form:** trotro, taxi, lorry station, mate, fare, stop here (*car*, *lorry*, *motor* occur as English loans in WAXAL [V computed]).
- **Use:** Situations (map row): Trotro, taxi, lorry station, mate, fare, stop here.
- **Pitfalls:** en: expecting Twi words where natives use the English loans (*car*, *lorry*, *motor*); everyone: not knowing the trotro mate's routines, which are chunks, not vocabulary [I].
- **Teach and prove:** trotro role-play. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *trotro* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `health-vocab`
- **Form:** illness (*yareɛ*), pain, hospital, pharmacy, body-part complaints.
- **Use:** Situations (map row): Common illnesses, pain, hospital and pharmacy words.
- **Pitfalls:** everyone: translating English "I have pain in…" word by word instead of the body part + verb frame; en: missing that *yareɛ* is both illness and being ill [I].
- **Teach and prove:** symptom description with body-part frames. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: frequency list (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *yareɛ* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `daily-routine-vocab`
- **Form:** waking, bathing, eating, work, school, sleep.
- **Use:** Situations (map row): Waking, bathing, eating, work, school, going to bed.
- **Pitfalls:** everyone: using the bare verb as "now" instead of the progressive (`progressive-re`) when describing today; en: adding English time adverbs where Twi uses a serial verb sequence [I].
- **Teach and prove:** routine sequencing with `frequency-and-duration-tw`. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `leisure-sports-vocab`
- **Form:** football (Black Stars, Asante Kotoko), music, church and funeral social life.
- **Use:** Situations (map row): Football (Black Stars, Asante Kotoko), music, church activities, funerals and festivals as social life.
- **Pitfalls:** everyone: translating club and team names (*Asante Kotoko*, Black Stars stay as named); en: expecting a Twi word for every sport (English loans are normal) [I].
- **Teach and prove:** match-commentary listening (slow). Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *Asamoa Gyan* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `describing-people`
- **Form:** tall, short, fat, thin, character words; plural adjective forms recognised (*atenten*).
- **Use:** Situations (map row): Appearance and character words; tenten (tall), tia (short), personality words.
- **Pitfalls:** en, es, fr, pt-BR: putting the adjective before the noun; everyone: forgetting the reduplicated plural forms in listening (*atenten*); heritage: blunt physical descriptions that are rude to elders [I].
- **Teach and prove:** describe a pictured person. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: frequency list (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *tenten* [I]; *atenten* [V-att WAX] (plural); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `feelings-vocab`
- **Form:** body-part feeling expressions as fixed chunks: *ani agye* (spelling attested as *n'ani agye* [V-att WAX via map]); *bo afu* and *werɛ ahow* [I], pending attestation in Okiri's captions or a cited source before they ship.
- **Use:** Situations (map row): Feelings are said with body parts: ani agye (eyes got: be happy), bo afu (chest swelled: be angry), werɛ ahow (be sad).
- **Pitfalls:** en, es, fr, pt-BR: looking for a single feeling adjective where Twi uses a body-part chunk (*ani agye*), and changing the chunk's aspect; everyone: using chunks not yet attested in Okiri's sources (only attested chunks ship) [I].
- **Teach and prove:** emotion pictures → chunk; perfect aspect in the chunk noticed. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: AGY [I]; WAX (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *n'ani agye* [V-att WAX]; *bo* + *a-* + *fu* (chunk label) [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `nature-and-animals-vocab`
- **Form:** folktale and farm animals, trees (*nnua* top 100 [V computed]), river, forest.
- **Use:** Situations (map row): Animals of the folktales and the farm, trees, rivers, forest.
- **Pitfalls:** everyone: confusing *dua* (tree) with the plural *nnua* in listening; en: translating Ananse (the spider of the tales) as a common noun [I].
- **Teach and prove:** picture recognition; Ananse story characters. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: WAX (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *Gyata* [V-att WAX], *aboa* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `clothing-vocab`
- **Form:** *ataade*, *ntoma* (both top 100 [V computed]), kente, wearing with *hyɛ*.
- **Use:** Situations (map row): Clothes, cloth (ntoma), kente, and the verbs for wearing.
- **Pitfalls:** everyone: using *hyɛ* (put on, wear) for every garment where natives also use other verbs; en: reading *ntoma* as "cloth" only (it also means a wrapper) [I].
- **Teach and prove:** describe what people wear (the WAXAL picture task genre). Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *atade* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `weather-vocab`
- **Form:** sun, rain, heat, cold, wind as radio and conversation say them.
- **Use:** Situations (map row): Sun, rain, heat, cold and wind as said on radio and in conversation.
- **Pitfalls:** en, es, fr: expecting a Twi "it is cold/hot" with a weather subject; everyone: using European four-season words where Ghana has rainy and dry seasons [I].
- **Teach and prove:** weather-report listening. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: WAX (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *nsuo bɛtotɔ* [V-att WAX], *ewiem* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `vowel-harmony-atr`
- **Form:** advanced versus retracted tongue-root vowel sets; prefix vowels agree with the root (*o-*/*ɔ-*, *e-*/*ɛ-*).
- **Use:** What the learner must hear and say (map row): Prefix vowels change with the root vowel (o-/ɔ-, e-/ɛ-, ye-/yɛ-); hearing it helps spelling and recognition.
- **Pitfalls:** everyone: picks the prefix vowel by spelling, not by the root's vowel set; hi: ATR is new (old notes §3.5); es: has no open/close mid vowels to lean on.
- **Teach and prove:** pick the prefix vowel for a root by ear. Scoring: recognition and spelling choice; transcript-only. Full entry: `docs/curriculum/phonology/tw.md`, Concept notes.
- **Sources:** map source column: DOL88 [I]; SCHFR68 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *ɔkɔ* vs *odi* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `palatalisation-and-labialisation`
- **Form:** *k*, *g*, *h* before front vowels; rounded *tw*, *dw*, *hw* in Asante.
- **Use:** What the learner must hear and say (map row): k, g, h before front vowels and the rounded tw, dw, hw; Asante pronunciation of them.
- **Pitfalls:** en, es, fr: no lip rounding on *tw*, *dw*, *hw*; everyone: hears *ky* and *tw* as the same sound (old notes §3.1).
- **Teach and prove:** listening drills with names and common words. Scoring: transcript-only. Full entry: `docs/curriculum/phonology/tw.md`, Concept notes.
- **Sources:** map source column: DOL88 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `contractions-in-fast-speech`
- **Form:** *mɛ-* from *me-bɛ-*; *m'*, *w'*, *n'*; vowel loss across word boundaries.
- **Use:** What the learner must hear and say (map row): mɛ- from me-bɛ-, m'/w'/n' before vowels, dropped vowels between words in fast speech.
- **Pitfalls:** everyone: fails to recognise *mɛ-* as *me-bɛ-* and *w'*, *n'* as possessives in fast speech; en: writes full forms where Okiri accepts either.
- **Teach and prove:** full-versus-fast audio pairs. Scoring: listening; written contractions accepted with either apostrophe. Full entry: `docs/curriculum/phonology/tw.md`, Concept notes.
- **Sources:** map source column: DOL88 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *mɛkɔ* [I]; *w'anim* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `grammatical-tone`
- **Form:** forms differing only in tone: some aspect and negative forms, the optative against the negative, the third plural *wɔ-*/*wo-* against second singular *wo-* before advanced-root verbs [I]. Re-levelled B1 → A2 by the resolver (9 Dec 2026): A2 `past-and-perfect-negation` now depends on it.
- **Use:** What the learner must hear and say (map row): Forms that differ only by tone, such as some aspect and negative forms, the optative against the negative, and the 3rd person plural against the 2nd singular prefix; learnt from audio.
- **Pitfalls:** everyone: hears the optative as a negative and *wo-* (they) as *wo-* (you); heritage: perceives the contrasts but may not produce them (old notes §3.3, §3.5).
- **Teach and prove:** minimal-pair families by label (negative versus optative; habitual versus past where length is short; *wo-* you versus *wo-* they). Scoring: listening only. Full entry: `docs/curriculum/phonology/tw.md`, Concept notes.
- **Sources:** map source column: DOL88 [I]; OSAM [I]; re-levelled from B1, 9 Dec 2026 (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `everyday-connectors`
- **Form:** *na*, *afei*, *enti*, *nanso*, *ɛfiri sɛ*.
- **Use:** short narratives and messages.
- **Pitfalls:** neutral.
- **Teach and prove:** join two pictured events.
- **Sources:** map source column: CEFR; WAX (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *afei* [V-att WAX], *ɛfiri sɛ* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `invitations-and-arrangements`
- **Form:** *ma yɛn-* (let's), future *bɛ-*, time and place words.
- **Use:** inviting to a party, church, funeral, football.
- **Pitfalls:** declining an elder's invitation needs indirectness.
- **Teach and prove:** arrange a meeting in role-play.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *ma yɛn-* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `online-transactions`
- **Form:** mixed Twi-English money talk.
- **Use:** mobile money (MoMo), ordering online.
- **Pitfalls:** English terms are normal here.
- **Teach and prove:** read a MoMo-style message; reply.
- **Sources:** map source column: CEFR; (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *MoMo* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `relaying-the-main-point`
- **Form:** *ka sɛ* + clause.
- **Use:** passing on an announcement.
- **Pitfalls:** neutral.
- **Teach and prove:** listen and relay in one line.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *kaa sɛ* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `group-task-language`
- **Form:** suggestions with *ma yɛn-*, *ɛsɛ sɛ*, asking opinions.
- **Use:** planning a family event or a class task.
- **Pitfalls:** elders speak first in family settings.
- **Teach and prove:** group-planning simulation.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `polite-requests`
- **Form:** *mepa wo kyɛw*, *mesrɛ wo*, benefactive *ma*.
- **Use:** asking for help or goods.
- **Pitfalls:** asking through an intermediary for big requests.
- **Teach and prove:** request role-play with elder and peer variants.
- **Sources:** map source column: AGY [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *Mepa wo kyɛw.* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `informal-messages`
- **Form:** chat spellings (*3* for ɛ; plain e/o), English mixing.
- **Use:** WhatsApp and comments.
- **Pitfalls:** read and write either way; Okiri never writes chat spellings itself.
- **Teach and prove:** decode chat-spelled messages (*3*-spellings occur in WAXAL transcripts too: 88 tokens in train [V computed, recount by reviewer B; counts drift by ±2 with the tokeniser]).
- **Sources:** map source column: FW2 (measured); (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *y3* [V-att FW2] for *yɛ* (chat); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `left-hand-etiquette`
- **Form:** the apology formula when the left hand cannot be avoided [I].
- **Use:** giving, receiving, pointing, waving.
- **Pitfalls:** strong rule with elders.
- **Teach and prove:** culture-scenario choice items.
- **Sources:** map source column: AGY [I]; (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *benkum* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `visiting-and-hospitality`
- **Form:** *agoo*/*amee*, *akwaaba*, water offered, stating the mission after greetings.
- **Use:** arriving at a house.
- **Pitfalls:** mission before greetings is rude.
- **Teach and prove:** visit role-play sequence.
- **Sources:** map source column: AGY [I]; (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *Agoo! Amee.* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

## B1

### `relative-clauses-a-no`
- **Form:** head noun + *a* + clause + *no*; a resumptive pronoun where the relativised role is not subject [I] (*asɛm a ɔkaeɛ no* [V-att WAX via map]).
- **Use:** also the source of the clause-final *a* in conditions and "when" clauses; *no* closes the relative.
- **Pitfalls:** en, es, fr: forget the closing *no*; hi: tries a correlative.
- **Teach and prove:** bracket-the-relative reading items; combine two clauses.
- **Sources:** map source column: SAAH [I]; BOA05 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *asɛm a ɔkaeɛ no* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `focus-na`
- **Form:** focused constituent + *na* + clause; question words fronted with *na*.
- **Use:** contrast, correction, answers to wh-questions; very common on radio.
- **Pitfalls:** everyone: reads *na* as "and"; en: uses stress only.
- **Teach and prove:** question-answer pairs where the answer is focused; correction tasks.
- **Sources:** map source column: SAAH [I]; BOA05 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *Nkran na Ɔmampanin te* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `topic-dee`
- **Form:** constituent + *deɛ* at the start.
- **Use:** "as for", contrastive topic; shares form with possessive *deɛ*.
- **Pitfalls:** everyone: over-uses it as a filler.
- **Teach and prove:** contrast two people's preferences.
- **Sources:** map source column: BOA05 [I]; (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *deɛ* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `conditionals-se-a`
- **Form:** *sɛ* + clause + *a*, then the main clause.
- **Use:** real conditions and "whenever".
- **Pitfalls:** everyone: drops the closing *a*.
- **Teach and prove:** if-then picture chains.
- **Sources:** map source column: BOA05 [I]; WAX (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *Sɛ wopɛ sɛ wokɔ* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `counterfactual-anka`
- **Form:** *anka* in the main clause, often with a *sɛ … a* condition.
- **Use:** would, would have; also polite wishes [I].
- **Pitfalls:** en: tries to mark tense alone; es, fr: look for a conditional ending.
- **Teach and prove:** regret and hypothetical scenarios.
- **Sources:** map source column: OSAM [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *anka* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `reported-speech-se`
- **Form:** *ka sɛ*, *bisa sɛ* + clause; pronoun shift; indirect questions inside.
- **Use:** relaying talk, gossip, news.
- **Pitfalls:** everyone: forgets pronoun shift.
- **Teach and prove:** relay an elder's words to a relative.
- **Sources:** map source column: BOA05 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *kaa sɛ* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `consecutive-clauses`
- **Form:** in a series or chain whose first verb is future, progressive or another non-past form, the following verbs take the consecutive prefix *a-* (the *bɛ-* … *a-* and *re-* … *a-* patterns); after a past first verb each verb carries the past [I]; *na* links story clauses (*na ɔyii ne nsa* [V-att WAX via map]). Corrected by the resolver (9 Dec 2026).
- **Use:** narrative chaining and plans ("will go and eat").
- **Pitfalls:** everyone: drops *a-* on the second verb after *bɛ-*/*re-*; puts *bɛ-* on every verb; drops the past on later verbs after a past first verb.
- **Teach and prove:** retell a four-picture story (past chain) and describe a plan (future chain). Mastery: *a-* typed on the second verb of a future chain in recall, and one scene turn.
- **Sources:** map source column: OSAM [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *na ɔyii ne nsa* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `negation-in-serial-verbs`
- **Form:** negation on each verb of the series, or on the first only, by construction [I].
- **Use:** negative serial actions.
- **Pitfalls:** everyone: negates only the first verb.
- **Teach and prove:** audio recognition; production deferred to mastery probes.
- **Sources:** map source column: OSAM [I] (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `adverbial-clauses`
- **Form:** *berɛ a* (when), *ɛfiri sɛ*, *ɛsiane sɛ* (because), *ansa na* (before), … *akyi* (after).
- **Use:** time and cause.
- **Pitfalls:** en, fr: look for a single conjunction for "after".
- **Teach and prove:** connect events on a timeline.
- **Sources:** map source column: BOA05 [I]; WAX (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *ɛsiane sɛ* [V-att WAX], *ɛfiri sɛ* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `optative-subjunctive`
- **Form:** *n-* form of the verb after a subject (third-person command, wish).
- **Use:** blessings, "let him", after *ma* in the causative.
- **Pitfalls:** everyone: hears it as a negative (same nasal) [I]; tone tells them apart.
- **Teach and prove:** blessing formulas recognition; contrast with negative by audio. Productive evidence does not depend on tone: the learner chooses or types the *n-* form in a blessing or "let him" frame where only the optative reading fits (a Text scene or typed context). If the owner rejects that, the concept joins the recognition-only exemption request (map judgement call 19).
- **Sources:** map source column: OSAM [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *ɔ-m-mra* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `causative-ma`
- **Form:** *ma* + causee + optative verb (added 9 Dec 2026).
- **Use:** make, let, cause; told apart from benefactive *ma* after a verb.
- **Pitfalls:** everyone: confuses the two *ma*; en: uses a bare verb after *ma*.
- **Teach and prove:** "make him go / let her eat" pictures; sorting the two *ma*. Productive evidence: *ma* + causee + verb typed in a context where only the causative fits (word order decides, not tone).
- **Sources:** map source column: OSAM [I]; BOA05 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *ma* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `purpose-clauses-tw`
- **Form:** *sɛdeɛ* + future/optative; *ama*; ventive/itive prefixes (added 9 Dec 2026).
- **Use:** in order to, so that; result.
- **Pitfalls:** en: uses *sɛ* alone for purpose.
- **Teach and prove:** reasons for actions; production in plans.
- **Sources:** map source column: BOA05 [I]; (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *sɛdeɛ*, *ama* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `verbal-nouns-tw`
- **Form:** *a-*/*n-* prefix + root, sometimes doubled or suffixed (*adesua* [V-att WAX via map]; *adidi* [I]) (added 9 Dec 2026). *adwuma* is not a transparent derivation in current use and is listed under `work-and-study-vocab` only (resolver).
- **Use:** the act or result; fills the infinitive's role.
- **Pitfalls:** en, es, fr: look for an infinitive.
- **Teach and prove:** match verb to verbal noun; recognition first.
- **Sources:** map source column: CHR [I]; DOL88 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *adesua* [V-att WAX]; *adidi* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `sentence-final-particles-tw`
- **Form:** *o*/*oo*, *ɛ*, tag *anaa*; hearsay *wɔse* (added 9 Dec 2026).
- **Use:** softening, urging, attitude; tone and length carry meaning.
- **Pitfalls:** everyone: omits them (sounds curt) or over-uses *oo*.
- **Teach and prove:** listening to attitude; recognition before production.
- **Sources:** map source column: SAAH [I]; (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *anaa* [V-att WAX]; *o*, *oo*, *wɔse* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `work-and-study-vocab`
- **Form:** trade, farming, school words; English office words accepted.
- **Use:** Situations (map row): Work, trading, farming and school words; much office vocabulary is English.
- **Pitfalls:** everyone: reading *adwuma* as "job" only (it is also work and business); en: avoiding the English office words natives use (accepted) [I].
- **Teach and prove:** job-interview listening. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: frequency list (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *adwuma* [V-att WAX], *adesua* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `technology-internet-vocab`
- **Form:** English loans inside Twi grammar (*phone*, *laptop*, *TV* frequent in WAXAL [V computed]) and the few Twi terms (*intanɛt* [V-att AKN via map]).
- **Use:** Situations (map row): Mostly English words inside Twi grammar (phone, data, WhatsApp), with the few Twi terms in use.
- **Pitfalls:** everyone: inventing Twi coinages where natives use the English word; en: dropping the Twi prefix on an English verb inside a Twi clause [I].
- **Teach and prove:** mixed-caption recognition. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: AKN; (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *intanɛt* [V-att AKN]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `housing-vocab`
- **Form:** rent, compound house, landlord (*fie wura*), land.
- **Use:** Situations (map row): Rent, compound house, landlord, building and land.
- **Pitfalls:** everyone: missing that *fie wura* (landlord) is built as "house owner" with *wura* (owner); en: using "rent" verbs from English without the Twi frame [I].
- **Teach and prove:** landlord complaint scenario. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *fie wura* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `everyday-admin-vocab`
- **Form:** Ghana Card, forms, bank, MoMo, assembly; mostly English.
- **Use:** Situations (map row): Ghana Card, forms, bank and MoMo, the assembly; mostly English terms.
- **Pitfalls:** everyone: expecting Twi words for forms, IDs and banking; natives use the English terms inside Twi, and pure-English answers to Twi prompts are flagged, not failed [I].
- **Teach and prove:** form-filling with Twi instructions. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `ideophones-and-intensifiers`
- **Form:** *paa*, *koraa*, *yie*, *dodo*; ideophones tied to one predicate each (*dennennen* [V-att WAX via map]). Entry data: which predicate each ideophone collocates with; tone and lengthening.
- **Use:** Situations (map row): Paa, koraa, yie, dodo and sound-symbolic words that intensify one adjective or verb each.
- **Pitfalls:** everyone: attaching an ideophone to the wrong predicate (each collocates with one adjective or verb); en, es, fr: inventing new ideophones or over-using *paa* [I].
- **Teach and prove:** match ideophone to verb or adjective; never invent new ideophones. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: DOL88 [I]; WAX (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *koraa* [V-att WAX], *yie* [V-att WAX], *dennennen* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `abusua-and-kinship`
- **Form:** *abusua*, *wofa*, *nua* for siblings and cousins, matrilineal reckoning.
- **Use:** Situations (map row): Abusua (matrilineal clan), wofa (mother's brother), nua for siblings and cousins, and why my sister may be a cousin.
- **Pitfalls:** en, es, fr, pt-BR, hi, zh-Hans: assuming patrilineal descent, so the role of *wofa* (mother's brother) and the abusua is missed; everyone: translating *nua* as sibling when the speaker means a cousin [I].
- **Teach and prove:** family-tree reasoning items. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: AGY [I]; (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *abusua* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `life-events-vocab`
- **Form:** *ayie*, *aware*, naming ceremony; what is said at each.
- **Use:** Situations (map row): Ayie (funeral), aware (marriage), abadinto (naming), and what is said at each.
- **Pitfalls:** everyone: treating *ayie* (funeral) as a sad-only event, missing its social and celebratory side; en: using congratulation formulas at a funeral or the reverse (`condolence-and-congratulation`) [I].
- **Teach and prove:** funeral-announcement listening. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: AGY [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *ayie* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `confusable-verbs`
- **Form:** the pairs and sets *hunu* (see) and *hwɛ* (look, watch); *te* (hear; also live, and understand in *te … ase*) and *tie* (listen); *ka* (say), *kasa* (speak, talk) and *kyerɛ* (tell, show); *sua* (learn) and *kyerɛ* (teach); bring and take as the serials *de* … *ba* and *de* … *kɔ* (`instrumental-de`, `itive-ventive-prefixes`), with *fa* … *bra* and *fa* … *kɔ* in commands (`serial-verbs-basic`) [I]. Size: about 20 verbs, domain-pinned (P); single citation forms only.
- **Use:** the everyday verb choices English, Spanish and French learners get wrong because their languages split or merge the meanings differently: perception, speaking, teaching and learning, and moving things towards or away from the speaker (map row) [I].
- **Pitfalls:** en, es, fr, pt-BR: using *hunu* (see) for "look" and *te* (hear) for "listen"; treating *ka* as "say" only and reaching for *kasa* (speak, talk; used without a language object) to say "speak Twi", where *ka* + language is the usual frame [I]; everyone: using *kyerɛ* only as "show" and missing "teach"; en: looking for single verbs for bring and take instead of the serials *de* … *ba* and *de* … *kɔ* [I].
- **Teach and prove:** contrast pairs with pictures and short audio (who is looking, who only sees); choose-the-verb items; typed recall of the verb on a later day; bring and take by the direction of the serial (*ba* towards, *kɔ* away). Evidence: the D6 convention above (vocabulary: recognition on day 1, recall of the verb on a later day; sentence building belongs to `serial-verbs-basic`). New in the migration (9 Dec 2026), not seen by the two reviewers.
- **Sources:** CHR [I]; *(judgement)*; added in the migration of 9 December 2026 because the universal domain `v-confusable-verbs` (`docs/languages/STANDARD.md` §3.3) had no concept [V-doc]; map row `docs/curriculum/tw.md` [V-doc]; glosses [I], judgement call 17.

### `nasalised-vowels`
- **Form:** oral versus nasal vowels, often unwritten.
- **Use:** What the learner must hear and say (map row): Vowels said through the nose, often not shown in spelling, which can change the word.
- **Pitfalls:** en, zh-Hans: does not hear oral and nasal vowels apart; hi, pt-BR, fr: little trouble (nasal vowels exist) (old notes §3.5).
- **Teach and prove:** same/different audio. Scoring: transcript-only; perception items. Production route: Say-it lines with word-level intelligibility feedback, advisory; `cando.b1.phonology` is evidenced receptively in tw (map "Proving content" 7). Full entry: `docs/curriculum/phonology/tw.md`, Concept notes.
- **Sources:** map source column: DOL88 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `spoken-fillers`
- **Form:** *ɛhɛ*, *saa?*, *na …*, *wate?*.
- **Use:** conversation and radio.
- **Pitfalls:** informal; fewer with elders.
- **Teach and prove:** spot fillers in radio clips.
- **Sources:** map source column: frequency list; (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *wate?* 'do you understand?' [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `idioms`
- **Form:** body-part idioms (*ani*, *bo*, *tirim*, *ano*), attested only.
- **Use:** feelings and character talk.
- **Pitfalls:** neutral.
- **Teach and prove:** idiom-to-meaning matching from captions.
- **Sources:** map source column: AGY [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *n'ani agye* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `sequencing-a-story`
- **Form:** *afei*, *na*, *ɛno akyi*, consecutive clauses.
- **Use:** telling what happened.
- **Pitfalls:** neutral.
- **Teach and prove:** retell a short clip.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *afei* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `expressing-opinion`
- **Form:** *me deɛ*, *misusu sɛ*, *ɛyɛ me sɛ* + reason.
- **Use:** discussion with peers.
- **Pitfalls:** opinions to elders are softened (`indirectness-and-face`).
- **Teach and prove:** opinion with reason.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *susu* + *sɛ* (frame label) [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `cause-and-consequence`
- **Form:** *ɛfiri sɛ*, *ɛsiane sɛ*, *enti*, *ɛno nti*.
- **Use:** explaining reasons.
- **Pitfalls:** neutral.
- **Teach and prove:** cause-effect pairs.
- **Sources:** map source column: CEFR; WAX (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *ɛno nti* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `complaints-and-problems`
- **Form:** greet, state the problem, request.
- **Use:** trotro mate, seller, landlord.
- **Pitfalls:** avoid direct blame with elders.
- **Teach and prove:** complaint role-play.
- **Sources:** map source column: CEFR; (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `hopes-plans-ambitions`
- **Form:** future *bɛ-*, *pɛ sɛ*, formula *Sɛ Nyame pɛ a*.
- **Use:** future plans.
- **Pitfalls:** religious add-on is common, not required.
- **Teach and prove:** talk about plans.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *Sɛ Nyame pɛ a* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `online-comments-and-replies`
- **Form:** praise, banter, mixed spelling.
- **Use:** comments under Ghanaian videos.
- **Pitfalls:** banter is not for elders' posts.
- **Teach and prove:** reply to a comment thread.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `summarising-a-short-text`
- **Form:** reported speech, main points.
- **Use:** short news or radio item.
- **Pitfalls:** neutral.
- **Teach and prove:** three-point summary in Twi or English.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `checking-understanding`
- **Form:** *wate?*, asking what a word means, asking for repetition (re-described 9 Dec 2026).
- **Use:** clarifying.
- **Pitfalls:** neutral.
- **Teach and prove:** clarification role-play.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *Wate?* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `informal-go-between`
- **Form:** reported speech with respect terms.
- **Use:** relaying between a Twi-speaking elder and an English-speaking relative.
- **Pitfalls:** keep the elder's titles in the relay.
- **Teach and prove:** two-party mediation simulation.
- **Sources:** map source column: CEFR; (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `market-bargaining`
- **Form:** ask for reduction, seller routines, closing.
- **Use:** haggling.
- **Pitfalls:** friendly; titles for older sellers.
- **Teach and prove:** bargaining simulation.
- **Sources:** map source column: (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `formal-register`
- **Form:** fuller forms, titles, less English, indirect requests.
- **Use:** elders, chiefs, officials.
- **Pitfalls:** contrast with peer talk.
- **Teach and prove:** register-choice items.
- **Sources:** map source column: AGY [I] (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `code-switching-register`
- **Form:** where English insertion is normal and where plain Twi is expected.
- **Use:** Accra and youth speech versus ceremonies.
- **Pitfalls:** heavy English flagged in formal items, never failed.
- **Teach and prove:** appropriateness judgements.
- **Sources:** map source column: FORSON79 [I]; (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `condolence-and-congratulation`
- **Form:** *ayekoo* and its answer, *damirifa due*, *afenhyia pa*.
- **Use:** funerals, achievements, holidays.
- **Pitfalls:** condolence formulas are obligatory at funerals.
- **Teach and prove:** match formula to occasion.
- **Sources:** map source column: AGY [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *Ayekoo! Yaa yie.* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `religious-expressions-in-speech`
- **Form:** *Nyame adom*, *Nyame nhyira wo*, *Awurade* (*awurade*, *onyankopɔn* [V-att FW2 via map]).
- **Use:** everyday speech.
- **Pitfalls:** taught as culture, not devotion; productive use optional.
- **Teach and prove:** recognition in clips.
- **Sources:** map source column: FW2 (measured); (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *awurade* [V-att FW2], *onyankopɔn* [V-att FW2]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

## B2

### `verb-reduplication`
- **Form:** doubled root (*guguu*, *tiatiaa*, *gyinagyina* [V-att WAX via map]; *sisi*, *gyinagyina* in WAXAL top 100 [V computed]).
- **Use:** repeated, distributed or intense action; plural subjects or objects.
- **Pitfalls:** everyone: doubles any verb freely; only attested doublings are taught.
- **Teach and prove:** single versus many pictures; recognition first.
- **Sources:** map source column: DOL88 [I]; WAX (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *guguu* [V-att WAX], *tiatiaa* [V-att WAX], *gyinagyina* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `adjective-plural-agreement`
- **Form:** plural adjective forms or doubling (*akɛseɛ*, *atenten*, *nketenkete* [V-att WAX via map]).
- **Use:** optional agreement with plural nouns.
- **Pitfalls:** es, fr, pt-BR: over-apply agreement; en: never apply it.
- **Teach and prove:** recognition; production for the commonest five adjectives.
- **Sources:** map source column: CHR [I]; WAX (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *akɛseɛ* [V-att WAX], *atenten* [V-att WAX], *nketenkete* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `complex-serial-constructions`
- **Form:** three or more verbs (*de* … *kɔ* … *ma*) for purpose, direction and result.
- **Use:** natural narration and instructions.
- **Pitfalls:** everyone: breaks the series into separate clauses (understandable).
- **Teach and prove:** describe a process; order-the-verbs tiles.
- **Sources:** map source column: OSAM [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *de rekɔ* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `emphasis-particles`
- **Form:** *ara*, *mpo*, *deɛ*, *koraa*; *saa ara* [V-att WAX via map].
- **Use:** exactly, even, as for, at all.
- **Pitfalls:** everyone: misplaces them.
- **Teach and prove:** meaning-shift listening items.
- **Sources:** map source column: BOA05 [I]; (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *saa ara* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `aspect-choice-in-narrative`
- **Form:** choosing past, perfect, progressive, consecutive.
- **Use:** native narration mixes them where English uses one past.
- **Pitfalls:** en, es, fr: single past everywhere.
- **Teach and prove:** compare learner retelling with native transcript choices.
- **Sources:** map source column: OSAM [I]; (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `akuapem-variant-recognition`
- **Form:** Akuapem spellings and forms (*abien*/*mmienu*, *fi*/*firi*, final -e without -ɛ); *abien* (35) and *fi* (21) occur in the WAXAL Akan test transcripts [V computed].
- **Use:** church, books, some media. **Recognition only.**
- **Pitfalls:** heritage learners with Akuapem families: marked wrong elsewhere; Okiri always accepts.
- **Teach and prove:** match variant pairs; listening and reading only (exemption request, map "Proving content" 1).
- **Sources:** map source column: UAO78 [I]; (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *abien* (Akuapem) vs *mmienu* [V-att WAX] [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `news-and-media-vocab`
- **Form:** report, government, police, court; *kaseɛbɔ* [V-att AKN via map].
- **Use:** Situations (map row): The words of radio and TV news in Twi: report, government, police, court.
- **Pitfalls:** everyone: missing that much news vocabulary is English inside Twi grammar; en: reading *kaseɛbɔ* literally (it is "news") [I].
- **Teach and prove:** radio-news listening. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: AKN; (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *kaseɛbɔ* [V-att AKN]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `society-politics-vocab`
- **Form:** parties, elections, parliament, *Ɔmampanin* [V-att WAX via map].
- **Use:** Situations (map row): Government, parties, elections, parliament, and the Twi words radio uses for them.
- **Pitfalls:** everyone: translating party and office names that stay English or Twi as broadcast; en: missing the respect titles that come with offices (*Ɔmampanin*) [I].
- **Teach and prove:** news summaries. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: WAX; (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *Ɔmampanin* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `business-and-economy-vocab`
- **Form:** trade, inflation, cocoa, the cedi.
- **Use:** Situations (map row): Trade, prices, inflation, cocoa, the cedi.
- **Pitfalls:** everyone: confusing old and new cedi figures in economic reports; en: expecting Twi words where the English economic term is normal [I].
- **Teach and prove:** market-report listening. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `science-environment-vocab`
- **Form:** climate, galamsey, water pollution, health science.
- **Use:** Situations (map row): Weather and climate, galamsey (illegal mining) and water pollution, health science.
- **Pitfalls:** everyone: missing *galamsey* (illegal mining) as the key local term; en: expecting Twi coinages for scientific terms that are English in Twi broadcasts [I].
- **Teach and prove:** explainer clips. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *galamsey* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `arts-culture-vocab`
- **Form:** highlife, hiplife, drill, Kumawood, kente, adinkra, festivals.
- **Use:** Situations (map row): Highlife, hiplife, drill, Kumawood films, kente, adinkra symbols, festivals.
- **Pitfalls:** everyone: translating genre and symbol names (*kente*, *adinkra*, highlife, hiplife, Kumawood) that stay as they are; en: treating adinkra symbols as decoration without their proverb meanings [I].
- **Teach and prove:** culture-clip comprehension. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *kente*, *adinkra* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `word-building`
- **Form:** *-ni*/*-foɔ* agents, abstract nouns, compounds, *-ba* (member of). Entry data: derivation links in the lexicon.
- **Use:** Situations (map row): Agent nouns in -ni/-foɔ, abstract nouns, compounds and -ba (child of, member of).
- **Pitfalls:** everyone: adding *-ni* or *-foɔ* to stems that take other agent forms; es, fr, pt-BR: building noun compounds head first, as in their languages, instead of the Twi order possessor or modifier + head (*fie wura*, house owner); en: transfers well (same order) [I].
- **Teach and prove:** derive and recognise. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: CHR [I]; WAX (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *adwumapɛfoɔ* [V-att WAX], *ɔman ba* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `chieftaincy-and-tradition-vocab`
- **Form:** *ɔhene*, *ɔhemmaa*, Asantehene, stool, *ɔkyeame*, festivals.
- **Use:** Situations (map row): Ɔhene, ɔhemmaa, Asantehene, stool, linguist (ɔkyeame), festivals; part of everyday news.
- **Pitfalls:** everyone: using plain verbs and pronouns about a chief where respect vocabulary is expected; en: translating *ɔhemmaa* as "queen" (she is the queen mother, a separate office) [I].
- **Teach and prove:** news about chiefs; respect framing. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: AGY [I]; YANK95 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *hene* [V-att WAX], *ɔhemmaa* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `downstep-and-sentence-melody`
- **Form:** successive highs step down after a low; sentence-level pitch lowering.
- **Use:** What the learner must hear and say (map row): How high tones step down across a sentence and how this shapes natural rhythm.
- **Pitfalls:** en: resets each high to the same pitch; zh-Hans: hears downstep as a change of tone; everyone: imitates an English sentence melody.
- **Teach and prove:** pitch-line comparison of phrase pairs. Scoring: listening; production advisory (Say-it with an AI-judged prosody note, not evidence); `cando.b2.phonology` evidenced receptively (map "Proving content" 7). Full entry: `docs/curriculum/phonology/tw.md`, Concept notes.
- **Sources:** map source column: DOL88 [I]; SCHFR68 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `argument-connectors`
- **Form:** listing, contrast, conclusion connectors.
- **Use:** debate and opinion pieces.
- **Pitfalls:** broadcast versus conversational connectors.
- **Teach and prove:** structure a short argument.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `structuring-an-argument`
- **Form:** claim, reason, proverb-backed close (recognition at B2).
- **Use:** radio panel style.
- **Pitfalls:** formal.
- **Teach and prove:** outline then speak.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `hedging-and-nuance`
- **Form:** *ebia*, *ɛte sɛ*.
- **Use:** softening claims.
- **Pitfalls:** expected with elders.
- **Teach and prove:** soften a blunt claim.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *ebia* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `polite-disagreement`
- **Form:** acknowledge, soften, indirect contrary view.
- **Use:** disagreeing with an elder or peer.
- **Pitfalls:** direct contradiction of elders is avoided.
- **Teach and prove:** disagreement role-play.
- **Sources:** map source column: CEFR; AGY [I] (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `concession-and-opposition`
- **Form:** *nanso*, *mpo*, *sɛ … mpo a*.
- **Use:** although, even if.
- **Pitfalls:** neutral.
- **Teach and prove:** concessive joins.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `reformulating`
- **Form:** "what I mean is" frame with *kyerɛ*.
- **Use:** clarifying one's own point.
- **Pitfalls:** neutral.
- **Teach and prove:** restate a point.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `relaying-detailed-arguments`
- **Form:** reported speech plus connectors.
- **Use:** radio discussion to English or the reverse.
- **Pitfalls:** keep speakers' titles.
- **Teach and prove:** mediation item with a radio clip.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `facilitating-a-discussion`
- **Form:** inviting views, giving the floor.
- **Use:** family or group meeting.
- **Pitfalls:** seniority order.
- **Teach and prove:** chair a short discussion.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `online-collaboration`
- **Form:** mixed Twi-English coordination.
- **Use:** group chats, shared tasks.
- **Pitfalls:** informal.
- **Teach and prove:** resolve a chat misunderstanding.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `verb-noun-collocations`
- **Form:** verb + noun units stored as phrases.
- **Use:** fixed pairs (*bɔ mmɔden*, *gye din*, *di dwuma*).
- **Pitfalls:** neutral.
- **Teach and prove:** collocation matching; production.
- **Sources:** map source column: WAX; CHR [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *bɔ ne ho mmɔden* [V-att WAX], *agye din* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `proverbs-recognition`
- **Form:** introducing formulas; gist; *ɛbɛ*.
- **Use:** proverbs in speech and radio.
- **Pitfalls:** **recognition only** at B2.
- **Teach and prove:** proverb-to-gist matching; proverbs from Rattray's *Ashanti Proverbs* (1916) in modernised spelling after two independent AI reviewer passes, with unresolved items logged [V-doc: content-sources african-creole §7].
- **Sources:** map source column: YANK95 [I]; AGY [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *ɛbɛ* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `following-radio-call-ins`
- **Form:** caller openings, host turns, fillers.
- **Use:** Twi talk radio.
- **Pitfalls:** fast, mixed speech.
- **Teach and prove:** comprehension of real clips (own ASR captions).
- **Sources:** map source column: (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `professional-writing-register`
- **Form:** narrow genre; much formal writing is English.
- **Use:** notices, letters, announcements in Twi.
- **Pitfalls:** formal.
- **Teach and prove:** write a short notice.
- **Sources:** map source column: CEFR; (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `broadcast-twi-register`
- **Form:** Twi terms where speech uses English.
- **Use:** news on radio, TV, akannews.com.
- **Pitfalls:** formal.
- **Teach and prove:** match broadcast and everyday terms.
- **Sources:** map source column: AKN; (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *Akan kaseɛbɔ* [V-att AKN]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `indirectness-and-face`
- **Form:** intermediaries, proverbs, hedges.
- **Use:** refusals, requests, sensitive topics.
- **Pitfalls:** core Akan politeness (OBENG [I]).
- **Teach and prove:** choose the appropriate indirect response.
- **Sources:** map source column: AGY [I]; OBENG [I] (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

## C1

### `narrative-consecutive-chains`
- **Form:** long consecutive chains; opening and closing formulas of anansesɛm.
- **Use:** storytelling.
- **Pitfalls:** everyone: drops the consecutive *a-* after a future or progressive opener; breaks the chain into separate sentences (understandable).
- **Teach and prove:** retell an Ananse tale from Rattray (1930) in modernised spelling, after two independent AI reviewer passes with unresolved items logged.
- **Sources:** map source column: OSAM [I]; WAX (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *Berɛ bi* [V-att WAX]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `biblical-and-literary-forms-recognition`
- **Form:** Akuapem-based Bible and literary forms (*Onyankopɔn* [V-att FW2 via map]).
- **Use:** most written Twi online is religious [V-doc: map, FineWeb-2 82%]. **Recognition only.**
- **Pitfalls:** learners copy Bible register into speech.
- **Teach and prove:** reading comprehension only.
- **Sources:** map source column: FW2 (measured); CHR [I] (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *Onyankopɔn* [V-att FW2]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `academic-lexicon`
- **Form:** abstract nouns in broadcasting and education; many English.
- **Use:** Situations (map row): Abstract nouns used in Twi broadcasting and education; many borrowed from English.
- **Pitfalls:** everyone: inventing Twi equivalents for abstract terms that broadcasters say in English; en: using the English term with no Twi grammar around it [I].
- **Teach and prove:** explainer clips. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: CEFR; (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `proverbs-and-references`
- **Form:** working stock of common proverbs, adinkra meanings, music and film references.
- **Use:** Situations (map row): A working stock of common proverbs, adinkra meanings, highlife and Kumawood references.
- **Pitfalls:** everyone: quoting a proverb in the wrong situation or completing a proverb that natives deliberately leave half-said; en: translating proverbs literally; only attested proverbs are taught [I].
- **Teach and prove:** reference recognition in clips. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: YANK95 [I]; (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `synonym-precision`
- **Form:** near-synonyms; Twi versus English word choice.
- **Use:** Situations (map row): Near-synonyms and their uses; when the Twi or the English word is the precise one.
- **Pitfalls:** everyone: treating near-synonyms as interchangeable across register; en: choosing the English word where the item asks for Twi precision [I].
- **Teach and prove:** choose the precise word. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `youth-and-street-slang-recognition`
- **Form:** Kumasi/Accra slang, Pidgin words, drill vocabulary. **Recognition only.**
- **Use:** Situations (map row): Kumasi and Accra youth slang, Ghanaian Pidgin words (chale) and drill vocabulary in music. Recognition only.
- **Pitfalls:** everyone: producing slang or Pidgin in formal or elder contexts (recognition only); en: reading Pidgin words as Twi [I].
- **Teach and prove:** lyric and skit comprehension. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *chale* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `expressive-intonation`
- **Form:** pitch range, lengthening, ideophone delivery.
- **Use:** What the learner must hear and say (map row): Pitch, lengthening and ideophones for emphasis, irony and storytelling.
- **Pitfalls:** everyone: flat delivery of ideophones and storytelling; en: uses English emphatic stress instead of Twi pitch range and lengthening.
- **Teach and prove:** imitate storytelling delivery. Scoring: listening items are the evidence; Say-it delivery gets an advisory AI prosody note; `cando.c1.phonology` evidenced receptively (map "Proving content" 7). Full entry: `docs/curriculum/phonology/tw.md`, Concept notes.
- **Sources:** map source column: DOL88 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `debate-and-persuasion`
- **Form:** argument + proverb close.
- **Use:** radio debate.
- **Pitfalls:** proverb use with seniors needs care.
- **Teach and prove:** persuasive turn.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `explaining-cultural-references`
- **Form:** explanation frames.
- **Use:** explaining a proverb, day name, funeral custom.
- **Pitfalls:** respectful.
- **Teach and prove:** explain to an outsider.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `idiomatic-fluency`
- **Form:** attested idioms only.
- **Use:** natural idiom use.
- **Pitfalls:** neutral.
- **Teach and prove:** spontaneous use in conversation tasks.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `irony-and-understatement`
- **Form:** understatement, teasing formulas.
- **Use:** comedy and teasing.
- **Pitfalls:** not with elders.
- **Teach and prove:** interpret ironic clips.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `steering-a-discussion`
- **Form:** summarising, weighing views.
- **Use:** guiding a group.
- **Pitfalls:** seniority.
- **Teach and prove:** steer a discussion.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `storytelling-and-anecdote`
- **Form:** formulas, audience interjections, songs.
- **Use:** anansesɛm and anecdotes.
- **Pitfalls:** performance genre.
- **Teach and prove:** tell a short tale.
- **Sources:** map source column: (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *anansesɛm* [I]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `synthesis-of-sources`
- **Form:** combining accounts.
- **Use:** Twi radio plus English print plus social media.
- **Pitfalls:** neutral.
- **Teach and prove:** synthesis task.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `wordplay-and-humour`
- **Form:** wordplay, tone play.
- **Use:** Kumawood comedy.
- **Pitfalls:** insults as jokes are recognition only.
- **Teach and prove:** explain a joke.
- **Sources:** map source column: (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `written-cohesion`
- **Form:** connectors, reference.
- **Use:** long written text.
- **Pitfalls:** written.
- **Teach and prove:** link a paragraph.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `proverbs-in-use`
- **Form:** introducing formulas + attested proverb.
- **Use:** advising, closing an argument.
- **Pitfalls:** who may use which proverb with whom (YANK95, AGY [I]).
- **Teach and prove:** choose and use an attested proverb.
- **Sources:** map source column: YANK95 [I]; AGY [I] (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `register-switching`
- **Form:** variety and English-insertion choices.
- **Use:** street, everyday, formal, broadcast.
- **Pitfalls:** context-dependent.
- **Teach and prove:** switch-register tasks.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `online-tone-and-register`
- **Form:** banter versus formal posts.
- **Use:** Ghanaian online spaces.
- **Pitfalls:** platform norms.
- **Teach and prove:** tone-matching replies.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `strong-language-awareness`
- **Form:** strength ranking.
- **Use:** insults in films and music. **Recognition only.**
- **Pitfalls:** never produced in items.
- **Teach and prove:** strength rating of heard items.
- **Sources:** map source column: AGY [I] (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `literary-and-journalistic-register`
- **Form:** written Twi conventions.
- **Use:** news and literature.
- **Pitfalls:** formal.
- **Teach and prove:** read news text.
- **Sources:** map source column: AKN; (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map example cell: *Akan kaseɛbɔ* [V-att AKN]; map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `fante-and-bono-recognition`
- **Form:** Fante markers (*dz*-, *ts*- spellings, *nyimpa*), 18 of 101 WAXAL train speakers lean Fante by a marker heuristic [V computed,  `frequency/tw.md` Build].
- **Use:** Fante music and media, Bono speech. **Recognition only.**
- **Pitfalls:** never penalised in learner input.
- **Teach and prove:** identify variety by ear and spelling.
- **Sources:** map source column: DOL88 [I]; (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `verbal-taboos-and-euphemism`
- **Form:** euphemistic formulas (AGY [I]).
- **Use:** death, the body, the chief.
- **Pitfalls:** strong.
- **Teach and prove:** choose the euphemism.
- **Sources:** map source column: AGY [I] (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

## C2

### `stylistic-order-and-ellipsis`
- **Form:** fronting, repetition, omission in long speech.
- **Use:** rhetorical style.
- **Pitfalls:** over-explicit speech.
- **Teach and prove:** compare versions of a speech.
- **Sources:** map source column: BOA05 [I]; (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `connotation-and-nuance`
- **Form:** connotations of near-synonyms, euphemisms, loans.
- **Use:** Situations (map row): Connotations of near-synonyms, euphemisms and loans.
- **Pitfalls:** everyone: using a word with the wrong connotation for an elder or a ceremony; en: missing euphemism where a direct word is taboo (`verbal-taboos-and-euphemism`) [I].
- **Teach and prove:** nuance judgement items. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `rare-and-literary-lexicon`
- **Form:** old, literary, ceremonial words.
- **Use:** Situations (map row): Old, literary and ceremonial words.
- **Pitfalls:** everyone: producing Bible-register or old ceremonial words in everyday speech, where they sound archaic; heritage: may know them from church and over-use them [I].
- **Teach and prove:** recognition in texts. Evidence: the D6 convention above (vocabulary: recognition on day 1, recall on a later day, on either path).
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `prosody-for-precision`
- **Form:** full tone and melody control.
- **Use:** What the learner must hear and say (map row): Full control of tone and melody so that fine meaning is clear.
- **Pitfalls:** everyone: tone and melody slips that change a grammatical reading (optative and negative, you and they); no learner group is exempt.
- **Teach and prove:** precision delivery tasks. Scoring: no attainable production evidence today; evidenced by listening items (choose the reading a melody gives), with advisory Say-it feedback; owner decision (reviews/tw.md, owner rows) (map "Proving content" 7). Full entry: `docs/curriculum/phonology/tw.md`, Concept notes.
- **Sources:** map source column: DOL88 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `regional-accents`
- **Form:** Asante, Akuapem, Akyem, Kwahu, Bono, Fante accents. **Recognition only.**
- **Use:** What the learner must hear and say (map row): Asante, Akuapem, Akyem, Kwahu, Bono and Fante accents, and Twi spoken by non-Akan Ghanaians. Recognition only.
- **Pitfalls:** everyone: takes Fante or Akuapem pronunciation as an error; heritage: may know only the family's accent.
- **Teach and prove:** identify accent. Scoring: listening. Full entry: `docs/curriculum/phonology/tw.md`, Concept notes.
- **Sources:** map source column: DOL88 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `allusion-and-wordplay`
- **Form:** proverb halves.
- **Use:** half-quoted proverbs, song allusions.
- **Pitfalls:** in-group.
- **Teach and prove:** complete or explain an allusion.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `building-consensus`
- **Form:** elder-style consensus moves.
- **Use:** family meeting.
- **Pitfalls:** seniority.
- **Teach and prove:** consensus simulation.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `explaining-how-a-text-works`
- **Form:** register and irony analysis.
- **Use:** news slant, lyrics.
- **Pitfalls:** neutral.
- **Teach and prove:** analysis task.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `fine-modification`
- **Form:** hedges and intensifiers.
- **Use:** precise certainty and degree.
- **Pitfalls:** neutral.
- **Teach and prove:** modify claims finely.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `genre-conventions`
- **Form:** genre structure.
- **Use:** obituary poster, funeral announcement, sermon, editorial.
- **Pitfalls:** formal.
- **Teach and prove:** identify and imitate structure.
- **Sources:** map source column: (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `managing-online-friction`
- **Form:** de-escalation moves.
- **Use:** heated threads.
- **Pitfalls:** tactful.
- **Teach and prove:** calm a thread.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `self-repair-and-restructuring`
- **Form:** repair markers.
- **Use:** mid-sentence restructuring.
- **Pitfalls:** neutral.
- **Teach and prove:** spontaneous speech probes.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `social-meaning-of-variation`
- **Form:** sociolinguistic commentary.
- **Use:** Asante versus Akuapem, Kumasi versus Accra, mixing versus plain Twi.
- **Pitfalls:** sensitive; no ranking of varieties.
- **Teach and prove:** discuss variation.
- **Sources:** map source column: CEFR; (judgement) (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `institutional-and-diplomatic-register`
- **Form:** formal Twi.
- **Use:** public statements.
- **Pitfalls:** formal.
- **Teach and prove:** draft a statement.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `cross-cultural-mediation`
- **Form:** explaining norms.
- **Use:** Ghana, diaspora, outsiders.
- **Pitfalls:** neutral.
- **Teach and prove:** mediation simulation.
- **Sources:** map source column: CEFR (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

### `royal-and-ceremonial-oratory`
- **Form:** appellations, proverb density.
- **Use:** the okyeame's speech, appellations, talking drum. **Recognition only.**
- **Pitfalls:** never produced.
- **Teach and prove:** comprehension of ceremony clips.
- **Sources:** map source column: YANK95 [I] (reference codes in the map's Sources; the reference works were not opened for this file); map row and placement notes, `docs/curriculum/tw.md` [V-doc]

---

## Sources

The sources the interim notes opened or cited (old §6), kept as they were; the frequency and
licence sources are also in `docs/curriculum/frequency/tw.md`, Sources.

**Opened today (9 December 2026):**
- WAXAL dataset card: https://huggingface.co/datasets/google/WaxalNLP (raw README
  https://huggingface.co/datasets/google/WaxalNLP/raw/main/README.md) [V].
- WAXAL Akan ASR data: `data/ASR/aka/aka-test-00000.parquet` and
  `aka-train-00000…00005.parquet` from the same repository, read with `pyarrow` 26.0.1
  (columns `speaker_id`, `transcription`, `language`) [V computed].
- Creative Commons Attribution 4.0 International legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode.en [V].
- UGSpeechData landing page via https://doi.org/10.57760/sciencedb.22298 (Science Data Bank;
  licence metadata CC BY 4.0) [V].
- MasakhaPOS README: https://raw.githubusercontent.com/masakhane-io/masakhane-pos/main/README.md
  [V]; Twi split https://raw.githubusercontent.com/masakhane-io/masakhane-pos/main/data/twi/train.txt
  [V, opened by the resolver].
- Hugging Face API record for WAXAL (revision hash, gated=False):
  https://huggingface.co/api/datasets/google/WaxalNLP [V, opened by the resolver].
- Common Voice 17.0 Hugging Face record:
  https://huggingface.co/api/datasets/mozilla-foundation/common_voice_17_0 [V].

**Repository documents [V-doc]:** `docs/curriculum/tw.md` (the map, including its sources and
attested forms from WAX, AKN and FW2); `docs/curriculum/can-do.md`; `docs/curriculum/README.md`;
`docs/curriculum/notes/README.md`; `docs/languages/tw.md`;
`docs/content-sources/by-language/african-creole.md` §7; `docs/vocabulary-frequency-plan.md`
§1; `ios/Okiri/Models/ConceptTaxonomy.swift` (ids permanent, re-levelling allowed).

**From knowledge, not opened [I]:** Christaller (1875, 1881/1933); Dolphyne (1988);
Schachter and Fromkin (1968); Osam (1994, 2004); Boadi (2005); Saah (1994); Agyekum (2006,
2010) (AGY); Obeng (2003) (OBENG); Yankah (1995) (YANK95); Forson (1979); Kügler on Akan
intonation (cited by reviewer A); Redden, Owusu et al., *Twi Basic Course*
(FSI 1963); the 1978 Unified Akan Orthography; Rattray, *Ashanti Proverbs* (1916) and
*Akan-Ashanti Folk-tales* (1930). Full references are in the map's Sources section.
