# Hausa (ha): grammar and usage notes

```gate
language: ha
concepts: 210
written_by: Claude, session 8 (languages B), interim notes 9 Dec 2026; migrated to docs/languages/STANDARD.md §2.2 on 2026-12-09
```

**Status.** One entry per concept of `docs/curriculum/ha.md`, in map order (the implementation
list), grouped by level, in the five fields of `docs/languages/STANDARD.md` §2.2. Written by
Claude for session 8 on 9 December 2026 in the interim format (`docs/curriculum/notes/README.md`),
reviewed by two independent AI reviewers and a resolver (`docs/curriculum/reviews/ha.md`), and
migrated to the standard the same day. **AI only:** no native speaker or Hausa linguist has
reviewed the map or these notes, and none is assumed.

**Where the interim sections went (migration, 9 Dec 2026).**
- §1 completeness check → the map's `## Completeness checklist` (the ```` ```coverage ```` block).
- §2 per-concept notes → this file. The interim fields were carried over without loss:
  - grammar: Form → **Form**, Meaning and use → **Use**, Typical errors → **Pitfalls**, Teach and
    test → **Teach and prove**;
  - vocabulary: Scope, Size target, Band and Each entry carries → **Form**; the map row's scope →
    **Use**;
  - pronunciation: Contrast → **Form**; Minimal-pair families and Scoring are kept inside **Teach
    and prove**, and the full entry is in `docs/curriculum/phonology/ha.md`;
  - phrasing and register: Frame by label → **Form**, Situation → **Use**, Register boundary →
    **Pitfalls**;
  - the "Recognition only" lines are kept in **Teach and prove**;
  - **Sources** quotes the map row's source column and example forms with their tags.

  New in the migration (not seen by the reviewers, listed in `reviews/ha.md` "Post-review
  changes"): the **Pitfalls** of vocabulary, pronunciation, phrasing and register entries (the
  interim format had no such field). They are drawn from the map's contrast notes where one exists
  and are otherwise the author's [I].
- §3 pronunciation, tone and phoneme notes → `docs/curriculum/phonology/ha.md`.
- §4 frequency vocabulary plan → `docs/curriculum/frequency/ha.md`.
- §5 open questions → the end of this file and the owner rows of `reviews/ha.md`.

**Variety taught (from the map):** Standard Hausa, the Kano-based standard of BBC News Hausa,
northern Nigerian broadcasting and Kannywood, written in Boko (Latin) with the hooked letters
ɓ ɗ ƙ and 'y; tone and vowel length are taught by ear and on a card-level "sound line", never in
running text. Western (Sokoto), Katsina, Zaria and Niger forms are accepted and labelled
[V-doc: `docs/curriculum/ha.md`, "Dialect, orthography, tone"].

**Evidence.** Tags follow `STANDARD.md` ground rules: [V] verified on the date given against a
named source; [V-doc] from a named Okiri document; [V-att] a form attested in a named corpus
(FLEURS `ha_ng` transcripts, BBC News Hausa, DW Hausa, Aminiya); [V computed] counted by script
(FineWeb-2 `hau_Latn` test split, 9 Dec 2026); [I] the author's or a reviewer's knowledge,
unverified. Grammar is [I] from memory of Newman (2000, map key New00), Jaggar (2001, Jag01) and
Cowan and Schuh (1976); "Wiki" is the Wikipedia article "Hausa language", read 8 Dec 2026 and
again 9 Dec 2026 [V, secondary]. *(judgement)* marks a design decision; **(verify)** marks a
claim to check first. Hausa forms here are morphemes, function words and single citation forms
used as labels; there are **no example sentences**, and short strings appear only where the map
quotes them from an attested source.

**Mastery evidence** (resolver revision, 9 Dec 2026, in the terms of
`ios/Okiri/Services/MasteryRule.swift` [V-doc]). Unless an entry says otherwise, a concept is
mastered when its estimate reaches the earn line (`Tuning.masteryEarnThreshold`) with correct
recognition and correct recall on at least two different days; a grammar concept also needs one
productive use, either a typed answer or a SceneJudge-passed Talk/Text use (spoken practice
proves nothing). Recognition-only concepts (map grading note 1, `Concept.productive == false`)
are mastered on recognition alone, on two days. Lessons and the For you feed both book evidence
through `AppStore.recordConceptAnswer`. Default evidence where an entry names none:
- **Grammar.** Lesson: cloze or transformation items (recognition, recall) and one typed
  completion or SceneJudge-passed Text use. Feed: tap-card recall and clip multiple-choice on
  the form.
- **Vocabulary.** Lesson: picture or gloss recognition, then typed recall. Feed: tap-card recall
  on clip words.
- **Phrasing and register.** Lesson: choose the frame for a situation (recognition), then type
  it in a guided reply (recall), with a SceneJudge rubric scoring frame and register. Feed: clip
  comprehension multiple-choice on what the frame does.
- **Pronunciation** (not counted for level-up, D8): listening discrimination; production scored
  only where `phonology/ha.md` says so.

Conversation, fluency or discussion "ratings" are practice and prove nothing. **Vocabulary
default:** every "Each entry carries" list includes the sound line, filled only from a verified
marked source; a topic entry with no size target aims at 40–80 lemmas at A1–A2 and 60–120 from
B1, inside its level's rank band *(judgement)*. **Pronunciation default:** an entry with no
minimal-pair family is taught by word and phrase.

---

## A1

### `noun-gender-ha`
*A1 · grammar*
- **Form:** masculine and feminine in the singular; nearly all feminine singular nouns end in -a,
  but many masculine nouns do too (*ruwa*, *nama*, *wata*); nouns for males are masculine and for
  females feminine whatever the ending (*mace*); plurals genderless; feminine derivation with -iya,
  -uwa, -a [I] (verify).
- **Use:** gender drives every agreement the learner produces: *ya*/*ta*, *ne*/*ce*, *na*/*ta*,
  *wannan* forms.
- **Pitfalls:** en, zh-Hans: ignore agreement; es, pt-BR, fr, hi: transfer their own noun's gender;
  all: treating final -a as proof of feminine. Contrast notes (map): en: English has no grammatical
  gender; *ta*/*ya*, *ce*/*ne* agreement is new. es: gender is familiar, but Hausa noun genders
  rarely match Spanish ones. zh-Hans: Mandarin has no gender or agreement; teach it visually, one
  slot at a time. pt-BR: gender helps the idea of agreement but not the assignments. fr: gender is
  familiar but assignments differ.
- **Teach and prove:** teach through agreement, not a noun-ending rule; every noun card carries
  gender; test by choosing *ya*/*ta* or *ne*/*ce* for a pictured noun, then a typed answer.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Wiki [V, secondary]; New00 [I]; map example
  forms: *mace* 'woman', *namiji* 'man' [I]; interim notes block (9 Dec 2026), reviewed in
  `reviews/ha.md` [V-doc].

### `independent-pronouns-ha`
*A1 · grammar*
- **Form:** *ni, kai, ke, shi, ita, mu, ku, su* [V-doc: map].
- **Use:** alone (who? me), after prepositions, before *ne*/*ce*, and for emphasis; second and third
  singular split by gender.
- **Pitfalls:** using *kai* to a woman (all six); en, fr: dropping the separate person-aspect
  pronoun because the independent one "is the subject".
- **Teach and prove:** chunked with *ne* in introductions; listening item picks addressee gender;
  productive use in a one-word answer.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *shi*, *ita*,
  *su* [V-att: FLEURS]; *kai*, *ke* [I]; interim notes block (9 Dec 2026), reviewed in
  `reviews/ha.md` [V-doc].

### `person-aspect-complex`
*A1 · grammar*
- **Form:** a pronoun slot before every verb fusing person, gender and aspect; with a noun subject
  the slot stays [V-doc: `docs/curriculum/ha.md`, Wikipedia V secondary 8 Dec].
- **Use:** the core of every clause; aspect, not tense, is chosen here.
- **Pitfalls:** en, es, pt-BR, fr: omitting the slot after a noun subject or marking the verb
  instead; zh-Hans: treating the pronoun as optional. Contrast notes (map): en: English puts time on
  the verb; Hausa puts aspect on the pronoun before it, and the verb barely changes. es: Spanish
  speakers expect the verb ending to carry person and time; in Hausa the pronoun before the verb
  does. zh-Hans: Mandarin aspect particles (*le*, *zài*) give a useful parallel for aspect over
  tense.
- **Teach and prove:** a colour-coded slot on every grammar card; drills swap subject and set
  separately; matcher scores person and set independently (map grading note 3).
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Wiki [V, secondary]; Jag01 [I]; map example
  forms: *ya*, *ta*, *sun* [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in
  `reviews/ha.md` [V-doc].

### `completive-aspect`
*A1 · grammar*
- **Form:** *na, ka, kin, ya, ta, mun, kun, sun, an* [V-doc: map]; 3sg forms attested [V-doc: map,
  V-att FLEURS and BBC Hausa].
- **Use:** completed events and reached states (understanding, knowing, tiredness); news and posts
  about what happened.
- **Pitfalls:** en: using it for "I know" type states is correct but feels odd, so learners pick the
  continuous; all: later confusing it with the subjunctive, which is spelled the same for several
  persons (taught at A2).
- **Teach and prove:** contrast with the continuous on timeline visuals; typed completion of a "what
  did you do" post. The completive/subjunctive listening contrast belongs to
  `tone-and-length-in-grammar` (A2), not to A1 mastery.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; New00 [I]; map example forms:
  *sun*, *ya*, *an* [V-att: FLEURS]; *Tinubu ya gana da* [V-att: BBC Hausa]; interim notes block (9
  Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `continuous-aspect`
*A1 · grammar*
- **Form:** *ina, kana, kina, yana, tana, muna, kuna, suna, ana* plus a verbal noun, noun or stative
  [V-doc: map].
- **Use:** ongoing and habitual action; also location (`location-with-continuous-ha`) and possession
  with *da* (`have-da`).
- **Pitfalls:** all: putting the plain verb after it instead of the verbal noun; confusing 1sg *ina*
  with the question word *ina* (where).
- **Teach and prove:** at A1 the verbal noun is learnt **as a word** with each verb on
  `common-verbs` cards (now a prerequisite); the formation patterns are `verbal-nouns-ha` (B1).
  Cloze on the verbal noun of a known verb; describe a picture.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *yana*,
  *tana*, *suna* [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md`
  [V-doc].

### `future-za`
*A1 · grammar*
- **Form:** *zan, za ka, za ki, zai, za ta, za mu, za ku, za su, za a*; written joined or split (*za
  su*/*zasu*) [V computed: FineWeb-2 test split, 2,385 split against 993 joined].
- **Use:** plans and predictions; the default for "will".
- **Pitfalls:** fr, es: reading *za* as a free tense particle and dropping person; spelling
  split/joined either way is accepted.
- **Teach and prove:** plans chunk with day names; accept both spellings; productive use in a plan
  message.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *zai*, *za*
  [V-att: FLEURS]; *zai tafi* [V-att: BBC Hausa]; interim notes block (9 Dec 2026), reviewed in
  `reviews/ha.md` [V-doc].

### `negation-ba-ba`
*A1 · grammar*
- **Form:** discontinuous *ba … ba*; fused completive negatives *ban*, *bai*; the negative
  continuous set *ba na, ba ka, ba kya, ba ya, ba ta, ba ma, ba kwa, ba sa, ba a* (2f, 1pl, 2pl
  spelled differently from the positive set) [I] (verify); *a'a* for no.
- **Use:** the second *ba* closes the negated stretch, usually at clause end, **except after the
  negative continuous and in negative "have", which take no final *ba*** [I].
- **Pitfalls:** en, zh-Hans, hi: omitting the final *ba* where it is needed; all: adding a final
  *ba* after the negative continuous; using the plain continuous pronoun in negation.
- **Teach and prove:** fr contrast as a hook; recognition of where the second *ba* falls; typed
  negative answers. Grader rule: a final *ba* after the negative continuous is an error; its absence
  there is not.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *bai*, *ban*
  [V-att: FLEURS]; *ba ta shirya ... ba* [V-att: DW Hausa]; *ba sa* [V-att: BBC Hausa]; interim
  notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `stabiliser-ne-ce`
*A1 · grammar*
- **Form:** *ne* (masculine, plural), *ce* (feminine), clause-final or after a focused phrase; tone
  polar to the preceding syllable (verify) [V-doc: map].
- **Use:** identification, description, focus; in introductions and answers.
- **Pitfalls:** all: agreeing with the speaker's gender instead of the noun's; es, pt-BR, fr:
  putting it before the predicate like a verb.
- **Teach and prove:** chunk in introductions, then picture items choosing *ne*/*ce*; tone polarity
  heard only, never scored.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: New00 [I]; map example forms: *ne*, *ce*
  [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `existential-akwai-babu`
*A1 · grammar*
- **Form:** *akwai* (there is/are), *babu* (there is not; none) [V-doc: map].
- **Use:** availability in shops, presence, existence; *babu* alone as a short answer.
- **Pitfalls:** en, fr: using *akwai* for location of a known thing (use the continuous); forgetting
  *babu* replaces negation entirely.
- **Teach and prove:** market role-play with stock pictures; recognition then free answer.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *akwai*,
  *babu* [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `have-da`
*A1 · grammar*
- **Form:** continuous pronoun + *da* ("be with"); negative *ba* + short pronoun + *da* (*ba ni da*,
  *ba shi da*) with no final *ba*; a negative-continuous variant also occurs (verify) [I].
- **Use:** possession, family, age-like expressions; no verb "have".
- **Pitfalls:** all six have a "have" verb or a dative construction (hi): learners look for a verb;
  all: adding a final *ba* to the negative.
- **Teach and prove:** chunk first, then substitution; typed family description; both negative
  variants accepted.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *yana da*
  [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `yes-no-questions-ha`
*A1 · grammar*
- **Form:** statement order, question intonation, *ko* as a tag or at the start; answers *i*, *a'a*
  [V-doc: map; I].
- **Use:** everyday checks and offers.
- **Pitfalls:** fr, es, pt-BR: inversion; en: adding a do-like word; zh-Hans: looking for a final
  particle (only *ko* fits, and not always).
- **Teach and prove:** listening item: statement or question; typed question with *ko*; speaking is
  practice only.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Wiki [V, secondary]; [I]; map example
  forms: *ko* [V-att: FLEURS]; *i*, *a'a* [I]; interim notes block (9 Dec 2026), reviewed in
  `reviews/ha.md` [V-doc].

### `question-words-ha`
*A1 · grammar*
- **Form:** *me, wa, ina, yaushe, yaya, nawa, wane/wace/waɗanne*; usually fronted, with *ne*/*ce*
  [V-doc: map]. Questions about the past use the relative aspect, but at A1 they are learnt as whole
  chunks.
- **Use:** information questions; the set-switch rule after question words is A2
  (`relative-completive`).
- **Pitfalls:** zh-Hans, hi: leaving the word in place (in-situ); all: *ina* where versus 1sg *ina*.
- **Teach and prove:** chunked questions; typed question-word choice; no A1 item tests the relative
  set.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *Me ke*,
  *Nawa ne*, *Waɗanne* [V-att: BBC Hausa]; *yaushe* [V-att: FLEURS]; interim notes block (9 Dec
  2026), reviewed in `reviews/ha.md` [V-doc].

### `genitive-linker`
*A1 · grammar*
- **Form:** possessed + *na*/*ta* + possessor, usually shortened to -n (masculine, plural) or -r
  (feminine) on the possessed noun [V-doc: map].
- **Use:** "X of Y" everywhere: names of places, programmes, institutions.
- **Pitfalls:** hi: possessor-first order; en: 's order; all: choosing -n/-r by the possessor's
  gender instead of the possessed noun's. Contrast notes (map): hi: Hindi puts the possessor first
  with *kā/kī*; Hausa puts the possessed thing first with *na/ta*, and the linker agrees with the
  possessed thing as Hindi's does [I].
- **Teach and prove:** reading signs and programme titles; build-a-phrase items.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; New00 [I]; map example forms:
  *jirgin ruwa* [V-att: FLEURS]; *Shirin Safe* [V-att: BBC Hausa]; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `possessive-pronouns-ha`
*A1 · grammar*
- **Form:** two series by the gender of the thing owned [I] (verify): after masculine and plural
  nouns -na, -nka, -nki, -nsa, -nta, -nmu, -nku, -nsu; after feminine nouns -ta, -rka, -rki, -rsa,
  -rta, -rmu, -rku, -rsu. Independent possessives *nawa, naka, tawa* (re-described today).
- **Use:** my name, my family; "mine" answers. 1sg -ta (after a feminine noun) and 3sg feminine -ta
  look alike: a listening and reading contrast. *nawa* is also "how much", separated by context and
  tone [I] (verify).
- **Pitfalls:** the linker agrees with the thing owned (fr, hi transfer helps), the suffix with the
  owner (en his/her helps); the error is mixing the two, or building 1sg on the -r- series.
- **Teach and prove:** introduction chunk, then family-tree items; typed possessive completions; the
  independent forms in "whose is it" games.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *sunana* 'my
  name' [I] (verify); interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `demonstratives-ha`
*A1 · grammar*
- **Form:** *wannan, waɗannan, wancan, waccan*; short *nan*, *can* after a linked noun [V-doc: map].
- **Use:** pointing in shops; *nan*/*can* also mean here/there.
- **Pitfalls:** fr, es: three-way distance expectations; all: forgetting the linked noun before
  short *nan*.
- **Teach and prove:** market pointing items; recognition of both positions.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *wannan*,
  *waɗannan*, *wancan* [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in
  `reviews/ha.md` [V-doc].

### `adjectives-and-agreement-ha`
*A1 · grammar*
- **Form:** gender/number-agreeing adjectives, before the noun with the linker or after it;
  *mai*/*masu* + noun for qualities [V-doc: map].
- **Use:** description; *mai* constructions are as common as adjectives [I].
- **Pitfalls:** zh-Hans, en: no agreement; es, fr: assume after-noun only. Contrast notes (map):
  zh-Hans: Mandarin has no gender or agreement; teach it visually, one slot at a time.
- **Teach and prove:** both orders in recognition, the after-noun order in production first.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: New00 [I]; map example forms: *mai*,
  *masu*, *manya* [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md`
  [V-doc].

### `numbers-with-nouns-ha`
*A1 · grammar*
- **Form:** noun + number; noun often singular; *guda*; ordinals with linker + number, and "first"
  with *farko* (*na farko*, *ta farko*) (re-described today) [I].
- **Use:** counting, prices, dates; English numbers common in prices [V-doc: map].
- **Pitfalls:** all: number-first order; plural noun after the number; building "first" from the
  numeral for one.
- **Teach and prove:** market quantities; dictation of prices in both Hausa and English numbers.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *guda*
  [V-att: FLEURS]; *mutane biyu* [I]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md`
  [V-doc].

### `basic-prepositions-ha`
*A1 · grammar*
- **Form:** *a, cikin, daga, zuwa, kan, wajen, da*; *daga* and *cikin* among the top 20 forms [V
  computed: FineWeb-2].
- **Use:** place, source, goal, accompaniment; many compound prepositions take the linker (verify).
- **Pitfalls:** es, fr, pt-BR: one-to-one mapping to *a*/*à*/*em*.
- **Teach and prove:** picture-placement items; directions role-play.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *a cikin*,
  *daga*, *zuwa*, *wajen* [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in
  `reviews/ha.md` [V-doc].

### `imperative-ha`
*A1 · grammar*
- **Form:** bare verb with the command tone pattern; *kada*/*kar* for don't; the softer subjunctive
  form with *ka*/*ki* recognised as a chunk [V-doc: map].
- **Use:** instructions; bare commands sound abrupt to elders (`polite-requests`).
- **Pitfalls:** all: using bare commands to elders; ignoring addressee gender.
- **Teach and prove:** A1 mastery evidence is the bare imperative and *kada* in typed items; the
  polite subjunctive request is recognised at A1 and produced from A2 (`subjunctive-ha`,
  `polite-requests`); tone of the bare form heard only.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *Saurari*
  'listen' [V-att: BBC Hausa]; *Kada ku* [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed
  in `reviews/ha.md` [V-doc].

### `da-and-kuma`
*A1 · grammar*
- **Form:** *da* (and, with: nouns), *kuma* (and, also: clauses), *amma*, *ko* [V-doc: map]; *da*,
  *kuma*, *amma*, *ko* all in the top 60 forms [V computed].
- **Use:** basic linking.
- **Pitfalls:** en, es, fr: using *da* to join clauses; using *kuma* between nouns.
- **Teach and prove:** sort items (noun list vs clause pair); short writing task.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *da*, *kuma*,
  *amma*, *ko* [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md`
  [V-doc].

### `everyday-vocab`
*A1 · vocabulary*
- **Form:** core people, objects and actions; about 300 of the A1 ~1,000-lemma band *(judgement)*.
  Frequency band: lemma ranks 1–1,000 of the §4 list, plus pinned function words. Each entry
  carries: gender, plural (irregulars listed), the sound line when a verified source has it, origin
  tag (Arabic, English, French loans).
- **Use:** Core high-frequency words for people, objects and daily life, each noun learnt with its
  gender and plural [V-doc: map row].
- **Pitfalls:** Gender and plural are learnt per noun, not guessed from a final -a
  (`noun-gender-ha`); feed spellings often drop the hooks, so a plain spelling may be a different
  word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead where Hausa splits or merges
  a field [I].
- **Teach and prove:** picture recognition, then recall; mastery is recall in a sentence frame.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; frequency list; map example forms:
  *mutane*, *gida*, *ruwa* [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in
  `reviews/ha.md` [V-doc].

### `numbers-time`
*A1 · vocabulary*
- **Form:** *ɗaya* to *goma*, tens, *ɗari*, *dubu*; naira prices; clock times; English numbers as
  used in prices [V-doc: map]. Frequency band: pinned (numbers are frequent but irregular across
  corpora). Each entry carries: sound line where verified; English-number equivalent tagged.
- **Use:** Hausa numbers into the thousands, prices in naira, phone numbers and clock times, and the
  English numbers many speakers use for prices and times [V-doc: map row].
- **Pitfalls:** Prices and times are often said with English numbers; learners who only know the
  Hausa numbers miss them in the feed, and those who only use English numbers never learn the Hausa
  ones [V-doc: map; I]. Gender and plural are learnt per noun, not guessed from a final -a
  (`noun-gender-ha`); feed spellings often drop the hooks, so a plain spelling may be a different
  word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead where Hausa splits or merges
  a field [I].
- **Teach and prove:** dictation and price listening; both number systems accepted.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; [I]; map example forms: *biyu*,
  *uku*, *goma*, *dubu* [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in
  `reviews/ha.md` [V-doc].

### `family-vocab`
*A1 · vocabulary*
- **Form:** parents, children, older/younger siblings (separate words), grandparents, maternal and
  paternal relatives [I]. Frequency band: A1 band, pinned kin terms. Each entry carries: gender,
  plural, address use (`kin-and-address-terms-ha`).
- **Use:** Close and extended family, with separate words for older and younger siblings and for the
  relatives of each parent [V-doc: map row].
- **Pitfalls:** Hausa has separate words for older and younger siblings and for maternal and
  paternal relatives; en, es, fr and pt-BR learners merge them [V-doc: map; I]. Gender and plural
  are learnt per noun, not guessed from a final -a (`noun-gender-ha`); feed spellings often drop the
  hooks, so a plain spelling may be a different word (`implosives-b-d`, `ejectives-k-ts`);
  one-to-one glosses mislead where Hausa splits or merges a field [I].
- **Teach and prove:** family tree; older/younger sibling contrast is the key item for en, es, fr,
  pt-BR.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; [I]; map example forms: *uwa*, *uba*,
  *ƙane*, *ƙanwa*, *yaya* [I]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md`
  [V-doc].

### `food-drink-vocab`
*A1 · vocabulary*
- **Form:** staples of northern Nigeria and Niger, drinks, meals [V-doc: map]. Frequency band:
  A1–A2; culture-bound items pinned. Each entry carries: gender, plural, loan tag.
- **Use:** Everyday foods and drinks and mealtimes, with the staples of northern Nigeria and Niger
  [V-doc: map row].
- **Pitfalls:** Gender and plural are learnt per noun, not guessed from a final -a
  (`noun-gender-ha`); feed spellings often drop the hooks, so a plain spelling may be a different
  word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead where Hausa splits or merges
  a field [I].
- **Teach and prove:** market and meal pictures; ordering role-play.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; [I]; map example forms: *abinci*,
  *shinkafa*, *nama* [V-att: FLEURS]; *tuwo*, *fura* [I]; interim notes block (9 Dec 2026), reviewed
  in `reviews/ha.md` [V-doc].

### `home-vocab`
*A1 · vocabulary*
- **Form:** house, compound, rooms, furniture, objects. Size target: ~60 lemmas *(judgement)*.
  Frequency band: A1. Each entry carries: gender, plural, sound line (verified source only).
- **Use:** House, compound, rooms, furniture and everyday objects [V-doc: map row].
- **Pitfalls:** Gender and plural are learnt per noun, not guessed from a final -a
  (`noun-gender-ha`); feed spellings often drop the hooks, so a plain spelling may be a different
  word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead where Hausa splits or merges
  a field [I].
- **Teach and prove:** room pictures; compound layout as cultural note.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; map example forms: *gida* [V-att:
  FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `colors-vocab`
*A1 · vocabulary*
- **Form:** basic colours with feminine and plural forms [V-doc: map]. Frequency band: A1, pinned.
  Each entry carries: masculine, feminine, plural forms; ideophone partners noted for B1.
- **Use:** The basic colour words, their feminine and plural forms, and how they follow or precede
  the noun [V-doc: map row].
- **Pitfalls:** Colour words agree (masculine, feminine, plural forms); learners use the masculine
  form everywhere [I]. Gender and plural are learnt per noun, not guessed from a final -a
  (`noun-gender-ha`); feed spellings often drop the hooks, so a plain spelling may be a different
  word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead where Hausa splits or merges
  a field [I].
- **Teach and prove:** agreement items with gendered nouns.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; [I]; map example forms: *fari*,
  *baƙi*, *ja* [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md`
  [V-doc].

### `body-vocab`
*A1 · vocabulary*
- **Form:** body parts; many are also prepositions and idioms (e.g. *kai* head, *baki* mouth) [I].
  Frequency band: A1. Each entry carries: gender, plural, the related preposition where one exists.
- **Use:** Body parts with their gender and plural [V-doc: map row].
- **Pitfalls:** Several body words double as prepositions and in idioms (*kai* head, *baki* mouth)
  [I]; learners translate them literally. Gender and plural are learnt per noun, not guessed from a
  final -a (`noun-gender-ha`); feed spellings often drop the hooks, so a plain spelling may be a
  different word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead where Hausa splits
  or merges a field [I].
- **Teach and prove:** picture labelling; feeds `health-vocab`.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; map example forms: *ido*, *hannu*,
  *ƙafa* [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `clothing-vocab`
*A1 · vocabulary*
- **Form:** everyday and regional garments [V-doc: map]. Size target: ~50 lemmas *(judgement)*.
  Frequency band: A1–A2. Each entry carries: gender, plural; who wears it (cultural note), sound
  line (verified source only).
- **Use:** Everyday clothes and the garments of the region (gown, cap, wrapper, headscarf) [V-doc:
  map row].
- **Pitfalls:** Gender and plural are learnt per noun, not guessed from a final -a
  (`noun-gender-ha`); feed spellings often drop the hooks, so a plain spelling may be a different
  word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead where Hausa splits or merges
  a field [I].
- **Teach and prove:** picture items; describing an outfit.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; [I]; map example forms: *riga*,
  *hula* [I]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `weather-vocab`
*A1 · vocabulary*
- **Form:** heat, rain, dust, harmattan cold. Size target: ~40 lemmas *(judgement)*. Frequency band:
  A1. Each entry carries: gender; the season it belongs to, sound line (verified source only).
- **Use:** Heat, rain, dust and the cold harmattan wind, the weather everyone talks about in the
  Sahel [V-doc: map row].
- **Pitfalls:** Gender and plural are learnt per noun, not guessed from a final -a
  (`noun-gender-ha`); feed spellings often drop the hooks, so a plain spelling may be a different
  word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead where Hausa splits or merges
  a field [I].
- **Teach and prove:** weather-forecast listening clip.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; [I]; map example forms: *zafi*,
  *ruwan sama* [I]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `places-town-vocab`
*A1 · vocabulary*
- **Form:** market, mosque, church, school, hospital, bus park, shop; sign reading. Frequency band:
  A1. Each entry carries: gender, plural; *ma-…-a* place pattern noted for B2.
- **Use:** Market, mosque, church, school, hospital, bus park and shop, as on signs [V-doc: map
  row].
- **Pitfalls:** Gender and plural are learnt per noun, not guessed from a final -a
  (`noun-gender-ha`); feed spellings often drop the hooks, so a plain spelling may be a different
  word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead where Hausa splits or merges
  a field [I].
- **Teach and prove:** sign reading; map items.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; map example forms: *kasuwa*,
  *asibiti*, *makaranta*, *masallaci* [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in
  `reviews/ha.md` [V-doc].

### `directions-vocab`
*A1 · vocabulary*
- **Form:** left, right, straight on, near, far, in front, behind, beside [V-doc: map]. Frequency
  band: A1. Each entry carries: whether it takes the linker.
- **Use:** Left, right, straight on, near and far, and the place words for in front of, behind and
  next to [V-doc: map row].
- **Pitfalls:** Gender and plural are learnt per noun, not guessed from a final -a
  (`noun-gender-ha`); feed spellings often drop the hooks, so a plain spelling may be a different
  word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead where Hausa splits or merges
  a field [I].
- **Teach and prove:** route listening; giving directions to a driver.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; map example forms: *dama*, *hagu*
  [I]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `jobs-vocab`
*A1 · vocabulary*
- **Form:** jobs with masculine/feminine forms; agent *ma-* pattern [V-doc: map]. Frequency band:
  A1–A2. Each entry carries: masculine, feminine, plural; loan tag.
- **Use:** Naming jobs, with masculine and feminine forms and the agent pattern ma- [V-doc: map
  row].
- **Pitfalls:** Feminine job forms and the agent pattern *ma-* are often missed; English job words
  are common in urban speech and are accepted [I]. Gender and plural are learnt per noun, not
  guessed from a final -a (`noun-gender-ha`); feed spellings often drop the hooks, so a plain
  spelling may be a different word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead
  where Hausa splits or merges a field [I].
- **Teach and prove:** introductions; pattern recognition for *ma-*.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; map example forms: *malami* [I];
  interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `days-months-seasons`
*A1 · vocabulary*
- **Form:** *Lahadi* to *Asabar*; Gregorian and Islamic months; *damina*, *rani*, cold season [I].
  Frequency band: pinned. Each entry carries: origin tag (Arabic); spelling variants (*Jumma'a*
  apostrophe).
- **Use:** The Arabic-origin day names, Gregorian and Islamic months, and the seasons of the Sahel
  year (rainy, hot dry, cold harmattan) [V-doc: map row].
- **Pitfalls:** Gregorian and Islamic months are both in use; the Sahel seasons (rainy, hot dry,
  cold harmattan) do not match four-season calendars [V-doc: map; I]. Gender and plural are learnt
  per noun, not guessed from a final -a (`noun-gender-ha`); feed spellings often drop the hooks, so
  a plain spelling may be a different word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses
  mislead where Hausa splits or merges a field [I].
- **Teach and prove:** calendar items; arranging a meeting.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; [I] (verify presentation); map
  example forms: *yau*, *gobe*, *jiya* [V-att: FLEURS]; *damina*, *rani*, *hunturu* [I]; interim
  notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `common-adjectives`
*A1 · vocabulary*
- **Form:** big, small, good, new, old, many; with *mai* alternatives; *kyau* is an abstract noun
  (goodness) used with *mai* or *da*, not an adjective [I]. Frequency band: A1; size target ~25
  lemmas *(judgement)*. Each entry carries: masculine, feminine, plural forms (or "noun" for
  *kyau*-type words), sound line (verified source only).
- **Use:** The most frequent qualities (big, small, good, new, old, many), as adjectives or as mai
  plus an abstract noun [V-doc: map row].
- **Pitfalls:** *kyau* and similar words are abstract nouns used with *mai* or *da*, not adjectives;
  treating them as adjectives breaks agreement [I]. Gender and plural are learnt per noun, not
  guessed from a final -a (`noun-gender-ha`); feed spellings often drop the hooks, so a plain
  spelling may be a different word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead
  where Hausa splits or merges a field [I].
- **Teach and prove:** description items with agreement.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; frequency list; map example forms:
  *babba*, *ƙarami* [V-att: FLEURS]; *kyau* (a noun, goodness, used with mai or da) [V-att: FLEURS];
  interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `common-verbs`
*A1 · vocabulary*
- **Form:** the top ~80 verbs; *yi*, *je*, *zo*, *ce* among the most frequent [I; *yi*, *ce* in the
  top 60 forms, V computed]. Frequency band: A1. Each entry carries: verbal noun, grade, pre-object
  form where it differs.
- **Use:** The most frequent verbs, each learnt with its verbal noun (the form used in the
  continuous) [V-doc: map row].
- **Pitfalls:** Learning a verb without its verbal noun leaves the continuous unusable; the
  pre-object form differs from the citation form by grade [I]. Gender and plural are learnt per
  noun, not guessed from a final -a (`noun-gender-ha`); feed spellings often drop the hooks, so a
  plain spelling may be a different word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses
  mislead where Hausa splits or merges a field [I].
- **Teach and prove:** every verb taught with its verbal noun; continuous cloze.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; frequency list; map example forms:
  *yi*, *zama* [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md`
  [V-doc].

### `five-vowels-and-length-ha`
*A1 · pronunciation*
- **Form:** five vowel qualities, short and long; length unwritten [V-doc: map].
- **Use:** Five vowels, each short or long; length changes meaning but is not written, so it is
  learnt from audio and from the sound line on word cards [V-doc: map row].
- **Pitfalls:** en, fr, zh-Hans: ignore vowel length, which is contrastive and unwritten; pt-BR:
  carries over vowel reduction and nasal vowels, which must be suppressed; es: the five qualities
  transfer well but length is new; hi: length is familiar but its distribution (final vowels
  carrying grammar) differs [V-doc: map contrast notes; I].
- **Teach and prove:** listening discrimination; sound line on cards. Minimal pairs: short/long
  final vowels in grammatical pairs; lexical length pairs from the verified lexicon only. Scoring:
  transcript-only today; soft length scoring on authored pairs from alignment duration later (map).
  Full entry in `docs/curriculum/phonology/ha.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Wiki [V, secondary]; map example forms:
  *daga* 'from' and 'battle' [V, secondary]; interim notes block (9 Dec 2026), reviewed in
  `reviews/ha.md` [V-doc].

### `tone-awareness-ha`
*A1 · pronunciation*
- **Form:** high, low, falling; lexical and grammatical; unwritten [V-doc: `docs/curriculum/ha.md`,
  Wikipedia V secondary 8 Dec].
- **Use:** High, low and falling tone are part of every word and are not written; recognised from
  audio and the sound line, modelled by Kiri, never scored at launch [V-doc: map row].
- **Pitfalls:** en, es, pt-BR, fr: ignore pitch entirely; zh-Hans: grasp lexical tone quickly but
  expect it to be written and do not expect grammatical tone or the falling-only contour inventory
  (no rising tone in the standard); Yoruba and Igbo heritage or L2 learners transfer their own tone
  systems [V-doc: map contrast notes; I].
- **Teach and prove:** odd-one-out listening; zh-Hans learners warned tone is also grammatical.
  Minimal pairs: tone-only homographs (the map's *daga* pair); tone of *ne*/*ce*. Scoring: never
  scored at launch; pitch contour shown beside the learner's. Full entry in
  `docs/curriculum/phonology/ha.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Wiki [V, secondary]; map example forms:
  *dàgà* / *dáːgáː* [V, secondary]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md`
  [V-doc].

### `implosives-b-d`
*A1 · pronunciation*
- **Form:** ɓ, ɗ against b, d.
- **Use:** ɓ and ɗ are implosive (made by lowering the larynx) and contrast with b and d; often
  written without the hook online, so learners must hear them; pinned plain/hooked pairs such as
  da/ɗa and dan/ɗan are tested in listening [V-doc: map row].
- **Pitfalls:** All six native languages lack implosives and replace ɓ ɗ with plain b d, which
  changes words; hi: ɗ is not the retroflex ड; Nigerian learners with Yoruba or Igbo as first
  language also lack most of them [V-doc: map contrast notes; I].
- **Teach and prove:** hi learners: ɗ is not retroflex; mirror and audio; listening first. Minimal
  pairs: pinned plain/hooked pair *da*/*ɗa* (and, with / son) [I] (verify at a dictionary page);
  *dan*/*ɗan* is not a confirmed pair (no separate *dan* is glossed; see `phonology/ha.md`);
  further word-initial pairs from the verified lexicon. Scoring: scored (the
  alignment model writes ɓ ɗ as separate letters; map). Full entry in
  `docs/curriculum/phonology/ha.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Wiki [V, secondary]; New00 [I]; map example
  forms: *ɓullo*, *ɗaya* [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in
  `reviews/ha.md` [V-doc].

### `ejectives-k-ts`
*A1 · pronunciation*
- **Form:** ƙ against k; ts against s.
- **Use:** ƙ and ts are ejectives (a popping release with the glottis closed) and contrast with k
  and s; ƙ is the most frequent hooked letter in text; pinned plain/hooked pairs such as kasa/ƙasa
  and kafa/ƙafa are tested in listening [V-doc: map row].
- **Pitfalls:** All six lack ejectives: ƙ becomes k and ts becomes s or [ts], which changes words
  (the pinned pairs); zh-Hans: pinyin c [tsʰ] and z [ts] mislead for Hausa ts (an ejective) and
  c [tʃ]; hi: aspirated stops are not ejectives [V-doc: map contrast notes and old notes §3; I].
- **Teach and prove:** all six lack ejectives; listening, then production with feedback. Minimal
  pairs: pinned plain/hooked pairs *kasa*/*ƙasa* (fail / land) and *kafa*/*ƙafa* (establish / foot)
  [I: AI reviewer A, confirmed by the resolver from memory; verify at a dictionary page]; these
  drive the grading rule in map note 2. Scoring: scored as for implosives. Full entry in
  `docs/curriculum/phonology/ha.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: New00 [I]; map example forms: *ƙasa*,
  *tsaye* [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `glottalised-y`
*A1 · pronunciation*
- **Form:** 'y against y in a small set of frequent words (*'yan*, *'ya*).
- **Use:** The glottalised y, written 'y (Nigeria) or ƴ (Niger), in a small set of frequent words
  such as the plural of children and members [V-doc: map row].
- **Pitfalls:** All six say a plain y; low functional load, but *'yan* and *'ya* are very frequent;
  learners also misread the apostrophe as a pause or as the glottal stop of *a'a* [I].
- **Teach and prove:** spelling items accept 'y, ’y, ƴ (map). Minimal pairs: few; taught by word.
  Scoring: transcript-only; low priority. Full entry in `docs/curriculum/phonology/ha.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Wiki [V, secondary]; map example forms:
  *'yan* [V-att: FLEURS]; *ƴan* [V-att: BBC Hausa]; interim notes block (9 Dec 2026), reviewed in
  `reviews/ha.md` [V-doc].

### `alphabet-and-spelling-aloud`
*A1 · pronunciation*
- **Form:** Boko letters and digraphs (sh, ts, fy, gw, kw, ky); letter names; the apostrophe for the
  glottal stop inside words (*a'a*), unwritten at word start [I].
- **Use:** The Boko alphabet with the hooked letters ɓ ɗ ƙ and 'y, the digraphs sh, ts, fy, gw, kw,
  ky, the apostrophe for the glottal stop inside words (as in a'a, the word for no; unwritten at the
  start of a word), spelling a name aloud, and reading short written text aloud letter by letter
  [V-doc: map row].
- **Pitfalls:** zh-Hans: pinyin values of c and z mislead (Hausa c is [tʃ], z is [z]; q and x are
  not Boko letters); en: reads c as [k]
  and j as English j (close enough); all: treat the apostrophe as punctuation, drop the hooks when
  spelling aloud, and expect the spelling to show tone and length [V-doc: map contrast notes; I].
- **Teach and prove:** spell a name aloud; read short written text aloud letter by letter (P5
  reading aloud; transcript-scored); zh-Hans: pinyin letter values mislead (c, ts). Minimal pairs:
  none as pairs; letter-sound items (hooked against plain letters). Scoring: transcript-only. Full
  entry in `docs/curriculum/phonology/ha.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Wiki [V, secondary]; interim notes block (9
  Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `question-intonation`
*A1 · pronunciation*
- **Form:** statement against yes-no question: downdrift suspended, a final high tone raised, and a
  final low-tone syllable said with a falling contour, so the end sounds high-falling rather than
  rising [I: Newman 2000 from memory] (verify) [V-doc: map].
- **Use:** Yes-no questions are marked by intonation: downdrift is suspended, a final high tone is
  raised, and a final low-tone syllable is said with a falling contour, so the end sounds
  high-falling rather than rising (verify) [V-doc: map row].
- **Pitfalls:** en, es, pt-BR, fr: impose a generic final rise on yes-no questions instead of the
  raised final high or the falling final low; zh-Hans: may keep lexical tones flat at the end [I:
  Newman 2000 from memory] (verify).
- **Teach and prove:** listening: question or statement; imitation with a contour display that
  models the raised high or the falling low, never a generic rise. Minimal pairs: statement/question
  pairs of the same words, by final tone (high or low). Scoring: transcript-only; question mark in
  the transcript is not evidence. Full entry in `docs/curriculum/phonology/ha.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: New00 [I] (verify); interim notes block (9
  Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `introducing-yourself`
*A1 · phrasing*
- **Form:** Frame by label: name with *ne*/*ce* or *suna* (name) plus a possessive suffix (verify),
  origin with *daga*, job, languages.
- **Use:** first meeting after greetings. Map scope: Name, where you are from and live, your work
  and the languages you speak.
- **Pitfalls:** Register boundary: greet first; titles for elders. Building the frame word for word
  from the learner's language instead of the Hausa frame named in Form [I].
- **Teach and prove:** guided introduction. Lesson evidence: typed introduction scored by a
  SceneJudge rubric (name, origin, job; frame and register). Feed evidence: clip multiple-choice on
  who someone is and where they are from.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; map example forms: *sunana ...* [I];
  interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `likes-and-dislikes`
*A1 · phrasing*
- **Form:** Frame by label: continuous + *so* as **fixed chunks** at A1 (positive and negative); the
  *so*/*son* grammar is `want-so` (A2).
- **Use:** food, music, sport preferences. Map scope: Saying what you like, love, want or do not
  like with so and the continuous, taught as fixed chunks at A1 (the so grammar is want-so, A2).
- **Pitfalls:** Register boundary: neutral. Building the frame word for word from the learner's
  language instead of the Hausa frame named in Form [I].
- **Teach and prove:** preference survey items with the chunks; short typed post.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; map example forms: *son* [V-att:
  FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `everyday-transactions`
*A1 · phrasing*
- **Form:** Frame by label: *nawa* questions, demonstratives, bargaining moves, greetings first.
- **Use:** market, shop, keke napep, taxi. Map scope: Buying at the market or a shop, asking the
  price (nawa) and bargaining politely, and taking a keke napep, taxi or bus.
- **Pitfalls:** Register boundary: bargaining is expected and polite; greet before asking price.
  Building the frame word for word from the learner's language instead of the Hausa frame named in
  Form [I].
- **Teach and prove:** role-play with Kiri; mastery is completing a purchase task.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; [I]; map example forms: *Nawa ne*
  [V-att: BBC Hausa]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `simple-online-posts`
*A1 · phrasing*
- **Form:** Frame by label: completive for what you did; *so* for likes.
- **Use:** family group chat, short posts. Map scope: Short posts and reactions about what you did
  and liked, greetings in a family group chat, and a simple form with personal details.
- **Pitfalls:** Register boundary: plain spellings accepted (`informal-messages`). Building the
  frame word for word from the learner's language instead of the Hausa frame named in Form [I].
- **Teach and prove:** write a three-line post.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `relaying-simple-information`
*A1 · phrasing*
- **Form:** Frame by label: numbers, place words; reporting with *ce* (say) deferred to B1.
- **Use:** passing on a price, time, place. Map scope: Passing on a name, price, place or time from
  a sign or another person.
- **Pitfalls:** Register boundary: neutral. Building the frame word for word from the learner's
  language instead of the Hausa frame named in Form [I].
- **Teach and prove:** listen and relay in the learner's language or Hausa.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `greetings-politeness`
*A1 · register*
- **Form:** Frame by label: *sannu* and the morning, afternoon and evening exchanges (chunks taken
  from attested captions only), positive formulaic replies, thanks, leave-taking.
- **Use:** every encounter opens with a long greeting exchange by time of day, asking after health,
  family, work [V-doc: map]. Map scope: The long greeting exchange by time of day, questions after
  health, family and work with their expected positive replies, thanks and leave-taking; a greeting
  comes before any request.
- **Pitfalls:** Register boundary: skipping greetings before a request is rude; replies are positive
  regardless of truth. Choosing the wrong level of formality or the wrong formula for the person and
  occasion [I].
- **Teach and prove:** greeting exchange drills with Kiri; mastery is a full exchange in order.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; [I]; map example forms: *sannu*,
  *lafiya* [V-att: FLEURS]; *ina kwana*, *na gode* [I]; interim notes block (9 Dec 2026), reviewed
  in `reviews/ha.md` [V-doc].

### `islamic-everyday-formulas-ha`
*A1 · register*
- **Form:** Frame by label: Arabic-origin formulas as fixed chunks.
- **Use:** the salaam greeting, God-willing and praise-be formulas in everyday speech. Map scope:
  The salaam greeting and its reply, God willing and praise be to God woven into everyday speech;
  understood by all, used by many, never required; recognition only.
- **Pitfalls:** Register boundary: understood by all, used by many; never required; respectful
  handling; Christian Hausa speakers use other formulas [I]. Choosing the wrong level of formality
  or the wrong formula for the person and occasion [I]. Contrast notes (map): hi: Urdu-influenced
  speakers recognise many Arabic-origin words and formulas; check false friends (`false-friends`).
- **Teach and prove:** **Recognition only** (map grading note 1; added to the map's list by the
  resolver): mastered on recognition on two days; learners may use the formulas, but no item asks
  for them. Feed evidence: clip multiple-choice on what a formula means.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: [I]; map example forms: *In sha Allahu*
  [I]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `kin-and-address-terms-ha`
*A1 · register*
- **Form:** Frame by label: *Malam, Malama, Alhaji, Hajiya, Baba, Inna*; plural *ku* to elders
  (verify).
- **Use:** addressing people by title or kin term. Map scope: Respect is shown with titles and kin
  terms (Malam, Malama, Alhaji, Hajiya, Baba, Inna) and with the plural you to elders (verify how
  common).
- **Pitfalls:** Register boundary: first names alone to elders are rude [I]. Choosing the wrong
  level of formality or the wrong formula for the person and occasion [I]. Contrast notes (map): hi:
  respect through titles and kin terms is familiar.
- **Teach and prove:** choose the address term for a pictured person.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; [I]; map example forms: *Malam*,
  *Hajiya* [I]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `standard-hausa-awareness`
*A1 · register*
- **Form:** Frame by label: Kano standard taught; Niger and western forms labelled; plain spellings.
- **Use:** meeting variation from the first feed clip. Map scope: Okiri teaches Standard
  (Kano-based) Hausa as heard on BBC Hausa and northern radio; Niger and western forms are accepted
  and labelled; hooked letters are often dropped in real writing; recognition only.
- **Pitfalls:** Register boundary: no variety is wrong; the standard is the production model.
  Choosing the wrong level of formality or the wrong formula for the person and occasion [I].
- **Teach and prove:** **Recognition only** (map grading note 1; added to the map's list by the
  resolver): awareness card, then multiple-choice on labelled clips and plain/hooked spellings.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Wiki [V, secondary]; interim notes block (9
  Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `location-with-continuous-ha`
*A1 · grammar*
- **Form:** continuous pronoun + place word or *a* + place; relative *ke* after *ina* (where) [I]
  (verify).
- **Use:** where people and things are; Hausa's "be at" without a copula.
- **Pitfalls:** es, pt-BR, fr: looking for *estar*/*être*; using *akwai* or *ne* instead.
- **Teach and prove:** contrast with `existential-akwai-babu`; picture "where is it" items.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I] (verify); map example forms:
  *yana*, *tana* [V-att: FLEURS]; the place frame itself [I]; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `typing-hooked-letters-ha`
*A1 · grammar*
- **Form:** ɓ ɗ ƙ 'y (ƴ in Niger); b' d' k' fallback; iOS Hausa keyboard and the answer-field strip
  [V-doc: `docs/languages/ha.md` §2.3]. The same apostrophe serves 'y and the glottal stop inside
  words (*a'a*, *jami'a*) [I].
- **Use:** writing names and messages; plain letters are what most web text uses (§3) but Okiri
  models hooks.
- **Pitfalls:** all: typing plain letters by default; using a curly apostrophe that a tokeniser
  splits; dropping the glottal-stop apostrophe.
- **Teach and prove:** one keyboard tutorial; typed items accept plain letters in chat style except
  for the pinned hook pairs, and flag them in formal items from B1 (map grading note 2). Not a
  phonology test.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: `docs/languages/ha.md` §2.3 [V-doc]; map
  example forms: *ɓ*, *ɗ*, *ƙ*, *'y*, *ƴ* [V, secondary]; interim notes block (9 Dec 2026), reviewed
  in `reviews/ha.md` [V-doc].

## A2

### `relative-completive`
*A2 · grammar*
- **Form:** *na, ka, kika, ya, ta, muka, kuka, suka, aka* [V-doc: map]; *suka*, *aka* attested
  [V-doc: map, V-att FLEURS]; *suka* in the top 60 forms [V computed]. 1sg, 2sg m and 3sg are
  spelled like the general completive and differ by vowel length (short here) [I] (verify).
- **Use:** replaces the general completive after question words, focus, relatives and in time
  clauses ("when he came").
- **Pitfalls:** all six: keeping *sun*/*an* after a question word or focus; the error sounds foreign
  even when understood. Contrast notes (map): en: English marks focus with stress; Hausa moves the
  phrase and changes the pronoun set.
- **Teach and prove:** contrast pairs general/relative in the same story; trigger-spotting items;
  mastery is correct set choice in a fresh question-and-answer.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *suka*, *aka*
  [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `relative-continuous-ke`
*A2 · grammar*
- **Form:** *ke* after noun subjects; *nake, kake, kike, yake, take, muke, kuke, suke, ake* [V-doc:
  map; I for the full set]; *ke* in the top 20 forms [V computed].
- **Use:** continuous in the same triggering contexts; *da ke* "which is" is very frequent.
- **Pitfalls:** all: *yana* after a question word; reading *ke* as the pronoun *ke* (you, feminine),
  a real homograph.
- **Teach and prove:** parallel to `relative-completive`; homograph flagged on tap cards.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *da ke*,
  *suke* [V-att: FLEURS]; *Me ke* [V-att: BBC Hausa]; interim notes block (9 Dec 2026), reviewed in
  `reviews/ha.md` [V-doc].

### `subjunctive-ha`
*A2 · grammar*
- **Form:** *in, ka, ki, ya, ta, mu, ku, su, a*; spelled like several completive forms, separated by
  tone and length (verify) [I].
- **Use:** after want, ask, permit; hortative let's; after *ya kamata*; polite commands; purpose;
  the second verb after a motion verb in the future or a command (go and buy) [I].
- **Pitfalls:** es, fr, pt-BR: expect subjunctive only after "that"; en: uses an infinitive frame;
  all: completive on the second verb after a future motion verb.
- **Teach and prove:** trigger lists; listening completive/subjunctive pairs
  (`tone-and-length-in-grammar`, now a prerequisite); written items accept the shared spelling.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *ya kamata a*
  [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `habitual-kan`
*A2 · grammar*
- **Form:** *nakan, kakan, kikan, yakan, takan, mukan, kukan, sukan, akan* [I].
- **Use:** what usually happens; frequency in speech against the continuous is unverified (map:
  verify).
- **Pitfalls:** confusion with the preposition *kan* (on), a homograph (*kan* is in the top 40
  forms, mostly as the preposition, [V computed] count only, analysis [I]).
- **Teach and prove:** recognition first. Productive evidence at A2: one typed habitual form in a
  routine-description completion (the item names the habitual; elsewhere the continuous is also
  accepted for meaning).
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I] (verify); interim notes block (9
  Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `impersonal-an-ake`
*A2 · grammar*
- **Form:** *an, ana, aka, ake, za a, a* [V-doc: map]; *an*, *aka*, *za* in the top 40 forms [V
  computed].
- **Use:** "one / someone" subject; Hausa's passive-like voice on signs and in news.
- **Pitfalls:** en, fr, es: looking for a passive verb form; translating as "they".
- **Teach and prove:** news headline reading; transform a known-agent clause into impersonal.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *an*, *ana*,
  *aka*, *ake*, *ana kiran* [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in
  `reviews/ha.md` [V-doc].

### `object-pronouns-ha`
*A2 · grammar*
- **Form:** *ni, ka, ki, shi, ta, mu, ku, su* after the verb; verb final vowel and tone change by
  grade (verify) [V-doc: map].
- **Use:** direct objects.
- **Pitfalls:** es, fr, pt-BR: placing objects before the verb; all: ignoring the verb's pre-object
  form.
- **Teach and prove:** substitution drills on 10 frequent verbs; grade detail deferred to B1.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *shi*, *su*
  [I]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `indirect-object-ma`
*A2 · grammar*
- **Form:** *mini, maka, miki, masa, mata, mana, muku, musu*; *ma*/*wa* + noun [V-doc: map].
- **Use:** to/for someone: giving, telling, doing favours.
- **Pitfalls:** en, fr: using *zuwa* (to) for recipients.
- **Teach and prove:** request frames (`polite-requests`); recognition of the full set.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *masa*,
  *mana*, *musu*, *mini* [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in
  `reviews/ha.md` [V-doc].

### `noun-plurals-ha`
*A2 · grammar*
- **Form:** about 20 plural classes [V-doc: `docs/curriculum/ha.md`, Wikipedia V secondary 8 Dec]:
  suffixes, reduplication, internal change.
- **Use:** each noun's plural is learnt; high-frequency irregulars first.
- **Pitfalls:** all: adding one suffix to every noun; using the plural after numbers.
- **Teach and prove:** plural on every noun card; recognition of plural in reading; recall for the
  top 200 nouns.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Wiki [V, secondary: about 20 plural
  classes]; New00 [I]; map example forms: *mutane*, *yara*, *sarakuna* [V-att: FLEURS]; interim
  notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `definite-reference-n-r`
*A2 · grammar*
- **Form:** -n/-r marking a noun already mentioned; tone differs from the linker (verify) [V-doc:
  map].
- **Use:** stories and news; "the X (we mentioned)".
- **Pitfalls:** es, fr, pt-BR: over-using it like an article on every noun; en: never using it.
- **Teach and prove:** recognition in short texts. Productive evidence at A2: a typed cloze adding
  -n/-r to a noun that the text has already mentioned (spelling only; tone not tested). Use over
  long texts is `reference-tracking-long-text-ha` (C1).
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I] (verify); interim notes block (9
  Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `focus-fronting-ne-ce`
*A2 · grammar*
- **Form:** focused phrase first, optional *ne*/*ce*, relative aspect in the rest [V-doc: map].
- **Use:** answers to wh-questions, contrast, correction.
- **Pitfalls:** en: stress only; fr: helped by *c'est … qui*; all: keeping the general aspect after
  the fronted phrase. Contrast notes (map): en: English marks focus with stress; Hausa moves the
  phrase and changes the pronoun set. fr: *c'est ... qui* gives a useful parallel for focus with
  *ne*/*ce*.
- **Teach and prove:** question-answer pairs; mastery is correct fronting plus aspect in a fresh
  answer.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; interim notes block (9 Dec
  2026), reviewed in `reviews/ha.md` [V-doc].

### `relative-clauses-wanda`
*A2 · grammar*
- **Form:** *wanda, wadda, waɗanda* or *da*; relative aspect inside [V-doc: map]; *wanda* in the top
  40 forms [V computed].
- **Use:** describing people and things; frequent in news.
- **Pitfalls:** zh-Hans, hi: prenominal relative order; all: general aspect inside.
- **Teach and prove:** combine-two-sentences items with labels; reading.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *wanda ya*,
  *wadda*, *waɗanda* [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md`
  [V-doc].

### `aspect-not-tense-ha`
*A2 · grammar*
- **Form:** no tense morphology; time words and context set the time [V-doc: map].
- **Use:** "was doing", "used to", "had done" come from context.
- **Pitfalls:** es, fr, pt-BR, hi: looking for past continuous or pluperfect forms. Contrast notes
  (map): pt-BR: Portuguese aspect (*estava fazendo* against *fez*) gives a parallel for continuous
  against completive.
- **Teach and prove:** timeline items; translation-recognition from English.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *jiya*,
  *yau*, *gobe*, *tun* [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in
  `reviews/ha.md` [V-doc].

### `comparison-fi`
*A2 · grammar*
- **Form:** verb *fi* (exceed); *mafi* superlative; *kamar* equality [V-doc: map].
- **Use:** comparing prices, people, places.
- **Pitfalls:** all: looking for a comparative adjective form.
- **Teach and prove:** market comparisons; mastery is a free comparison.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *ya fi*,
  *mafi*, *kamar* [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md`
  [V-doc].

### `can-must-modals-ha`
*A2 · grammar*
- **Form:** *iya* (be able), *dole* (must), *ya kamata* (should) with subjunctive or verbal noun
  [V-doc: map]; *iya* in the top 40 forms [V computed].
- **Use:** ability, obligation, advice.
- **Pitfalls:** en, fr: infinitive frame; forgetting the subjunctive after *dole*.
- **Teach and prove:** advice tasks; rule cards.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *zai iya*,
  *dole*, *ya kamata* [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md`
  [V-doc].

### `want-so`
*A2 · grammar*
- **Form:** continuous + *so*; *son* (linked) before a noun or verbal noun [V-doc: map].
- **Use:** want, like, love.
- **Pitfalls:** all: dropping the linker before the verbal noun.
- **Teach and prove:** wishes and preferences.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *son* [V-att:
  FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `negative-subjunctive-kada`
*A2 · grammar*
- **Form:** *kada*/*kar* + subjunctive [V-doc: map].
- **Use:** don't, warnings, negative wishes.
- **Pitfalls:** using *ba … ba* for prohibitions.
- **Teach and prove:** sign reading; advice items.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *Kada ku*,
  *kar* [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `reflexive-kai`
*A2 · grammar*
- **Form:** *kai* (head) + possessive (*kansa, kanta*); *juna* (each other) [V-doc: map].
- **Use:** reflexive and emphatic "himself".
- **Pitfalls:** confusing *kai* (head, reflexive base) with *kai* (you, masculine).
- **Teach and prove:** recognition; short production.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *kansa*,
  *kanta* [V-att: FLEURS]; *ita kanta* [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed
  in `reviews/ha.md` [V-doc].

### `verb-grades-intro`
*A2 · grammar*
- **Form:** verb families by final vowel and tone; pre-object shapes [V-doc: map].
- **Use:** learners need the pre-object shape to produce objects correctly.
- **Pitfalls:** all: one shape for every context.
- **Teach and prove:** meet grades as families on verb cards; full grades at B1.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Wiki [V, secondary: seven grades]; New00
  [I]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `shopping-money-vocab`
*A2 · vocabulary*
- **Form:** quantities, change, bargaining, transfers, POS agents. Frequency band: A2 ranks
  1,001–2,000 plus pinned money words. Each entry carries: gender, plural, loan tag (English banking
  terms).
- **Use:** Market quantities, change, bargaining phrases, bank transfers and POS agents, the normal
  ways to pay [V-doc: map row].
- **Pitfalls:** Gender and plural are learnt per noun, not guessed from a final -a
  (`noun-gender-ha`); feed spellings often drop the hooks, so a plain spelling may be a different
  word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead where Hausa splits or merges
  a field [I].
- **Teach and prove:** shop and transfer role-plays.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; [I]; map example forms: *kasuwa*
  [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `travel-transport-vocab`
*A2 · vocabulary*
- **Form:** buses, motorbikes, keke napep, motor parks, fares. Frequency band: A2. Each entry
  carries: loan tag; gender.
- **Use:** Buses, motorbikes, keke napep, taxis, motor parks, flights, tickets and fares [V-doc: map
  row].
- **Pitfalls:** Gender and plural are learnt per noun, not guessed from a final -a
  (`noun-gender-ha`); feed spellings often drop the hooks, so a plain spelling may be a different
  word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead where Hausa splits or merges
  a field [I].
- **Teach and prove:** booking and directions tasks.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; map example forms: *mota*, *hanya*
  [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `health-vocab`
*A2 · vocabulary*
- **Form:** illness, pain, pharmacy, clinic. Frequency band: A2. Each entry carries: gender; the
  "feel" verb frame.
- **Use:** Illness, pain, the pharmacy, the clinic and common remedies [V-doc: map row].
- **Pitfalls:** Gender and plural are learnt per noun, not guessed from a final -a
  (`noun-gender-ha`); feed spellings often drop the hooks, so a plain spelling may be a different
  word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead where Hausa splits or merges
  a field [I].
- **Teach and prove:** pharmacy role-play.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; map example forms: *asibiti* [V-att:
  FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `daily-routine-vocab`
*A2 · vocabulary*
- **Form:** daily activities, prayer times as time anchors. Frequency band: A2. Each entry carries:
  verbal noun for verbs.
- **Use:** Daily activities, including prayer times many days are organised around [V-doc: map row].
- **Pitfalls:** Gender and plural are learnt per noun, not guessed from a final -a
  (`noun-gender-ha`); feed spellings often drop the hooks, so a plain spelling may be a different
  word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead where Hausa splits or merges
  a field [I].
- **Teach and prove:** describe a day with the continuous and habitual.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; [I]; interim notes block (9 Dec
  2026), reviewed in `reviews/ha.md` [V-doc].

### `leisure-sports-vocab`
*A2 · vocabulary*
- **Form:** football, music, films, visits. Frequency band: A2. Each entry carries: loan tag.
- **Use:** Football (followed closely in BBC Hausa sport), music, films, visits and the weekend
  [V-doc: map row].
- **Pitfalls:** Gender and plural are learnt per noun, not guessed from a final -a
  (`noun-gender-ha`); feed spellings often drop the hooks, so a plain spelling may be a different
  word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead where Hausa splits or merges
  a field [I].
- **Teach and prove:** BBC Hausa sport clip listening.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; map example forms: *ƙwallon ƙafa*
  [V-att: BBC Hausa]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `describing-people`
*A2 · vocabulary*
- **Form:** appearance and character, often *mai* + noun. Frequency band: A2. Each entry carries:
  masculine, feminine, plural forms.
- **Use:** Appearance and character, often with mai plus a noun [V-doc: map row].
- **Pitfalls:** Gender and plural are learnt per noun, not guessed from a final -a
  (`noun-gender-ha`); feed spellings often drop the hooks, so a plain spelling may be a different
  word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead where Hausa splits or merges
  a field [I].
- **Teach and prove:** describe a picture; avoid sensitive body descriptions.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `feelings-vocab`
*A2 · vocabulary*
- **Form:** emotions; *ji* (feel) and statives [V-doc: map]. Frequency band: A2. Each entry carries:
  frame (*ji* + noun, stative, completive state).
- **Use:** Emotions and states, many expressed with ji (feel) or with statives [V-doc: map row].
- **Pitfalls:** Gender and plural are learnt per noun, not guessed from a final -a
  (`noun-gender-ha`); feed spellings often drop the hooks, so a plain spelling may be a different
  word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead where Hausa splits or merges
  a field [I].
- **Teach and prove:** reaction items in chat.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `nature-and-animals-vocab`
*A2 · vocabulary*
- **Form:** savanna animals, crops, trees, farming. Frequency band: A2. Each entry carries: gender,
  plural.
- **Use:** Animals, farming, crops, trees and landscape of the savanna and Sahel [V-doc: map row].
- **Pitfalls:** Gender and plural are learnt per noun, not guessed from a final -a
  (`noun-gender-ha`); feed spellings often drop the hooks, so a plain spelling may be a different
  word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead where Hausa splits or merges
  a field [I].
- **Teach and prove:** picture items; folk-tale characters (Gizo the spider) as a hook [V-doc:
  content sources §9].
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; [I]; interim notes block (9 Dec
  2026), reviewed in `reviews/ha.md` [V-doc].

### `loanword-layers-ha`
*A2 · vocabulary*
- **Form:** Arabic (religion, law, learning), English (Nigeria), French (Niger) loans, and their
  gender assignment. Frequency band: cross-cutting tag. Each entry carries: origin tag, gender.
- **Use:** How loans are adapted and given a gender: the Arabic layer of religion, law and learning,
  the English layer in Nigeria and the French layer in Niger [V-doc: map row].
- **Pitfalls:** Loans take a Hausa gender and plural; learners keep the source-language form; Niger
  French loans differ from Nigerian English loans [I]. Gender and plural are learnt per noun, not
  guessed from a final -a (`noun-gender-ha`); feed spellings often drop the hooks, so a plain
  spelling may be a different word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead
  where Hausa splits or merges a field [I]. Contrast notes (map): fr: Niger Hausa carries French
  loans [I], which French speakers will notice in Niger clips.
- **Teach and prove:** sort-by-origin items; recognition only for French loans.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: New00 [I]; map example forms: *jami'a*
  [V-att: FLEURS]; *gwamnati* [V-att: Aminiya]; interim notes block (9 Dec 2026), reviewed in
  `reviews/ha.md` [V-doc].

### `tone-and-length-in-grammar`
*A2 · pronunciation*
- **Form:** general/relative completive (1sg, 2sg m, 3sg: long against short),
  completive/subjunctive, completive/potential (tone, not length), future/allative, linker versus
  definite -n, and the imperative tone pattern [I] (verify each pair).
- **Use:** Hearing grammatical pairs that spelling hides: general against relative completive (na,
  ka, ya, ta: long against short), completive against subjunctive, completive against potential
  (tone, not length), future against allative, linker against definite -n, and the imperative tone
  pattern; recognition first, not scored [V-doc: map row].
- **Pitfalls:** All six read the pronoun sets as identical because the spelling is (general and
  relative completive, completive and subjunctive or potential, future and allative); learners then
  produce one form for both and cannot hear the difference at normal speed [I] (verify each pair).
- **Teach and prove:** paired audio; mastery per MasteryRule (earn line, recognition on two days);
  the grader's "tests the distinction by listening" (map note 3) uses these families. Minimal pairs:
  one family per contrast above, by person (3sg masculine, 3sg feminine, 1sg …), always from the
  same speaker. Scoring: not scored; listening discrimination only. Full entry in
  `docs/curriculum/phonology/ha.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I] (verify the pairs); interim notes
  block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `two-r-sounds-ha`
*A2 · pronunciation*
- **Form:** retroflex flap (the common r of native words) against apical tap or trill [I: Newman
  2000 from memory].
- **Use:** Hausa has a retroflex flap (the common r of native words) and an apical tap or trill that
  the spelling does not separate; learners recognise both, either is accepted; recognition only
  [V-doc: map row].
- **Pitfalls:** es, pt-BR: produce the apical tap or trill easily but not the retroflex flap; en: an
  approximant r for both; zh-Hans: an approximant or l; hi: the flap ड़ helps with the retroflex
  flap [V-doc: map contrast notes; I].
- **Teach and prove:** es, pt-BR speakers produce the apical r easily, the flap is new; listening
  sort. Minimal pairs: few; taught by word. Scoring: recognition only; either accepted. Full entry
  in `docs/curriculum/phonology/ha.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: New00 [I]; interim notes block (9 Dec
  2026), reviewed in `reviews/ha.md` [V-doc].

### `diphthongs-ai-au`
*A2 · pronunciation*
- **Form:** *ai*, *au* and their monophthong-like Standard realisations (verify).
- **Use:** The diphthongs ai and au and how they are often said closer to ei and ou in Standard
  Hausa (verify) [V-doc: map row].
- **Pitfalls:** fr, es: over-articulate the diphthongs where Standard speech often says them closer
  to [ei] and [ou] (verify); en: diphthongises the long mid vowels e and o in turn [I].
- **Teach and prove:** listening; fr, es speakers over-articulate the diphthong. Minimal pairs: none
  as pairs; taught by word. Scoring: transcript-only. Full entry in
  `docs/curriculum/phonology/ha.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: New00 [I] (verify); interim notes block (9
  Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `f-and-p-variation`
*A2 · pronunciation*
- **Form:** Standard f often [ɸ], sometimes [p] (free or social variation); western dialects keep f
  where Standard has h in some words (the word for four); loans vary between f and p [I] (verify).
- **Use:** Standard f is often [ɸ] and sometimes [p]; western dialects keep f where Standard Hausa
  has h in some words (the word for four); loans vary between f and p (verify the distribution);
  heard in the feed and accepted; recognition only [V-doc: map row].
- **Pitfalls:** All: treating [ɸ] or [p] for f as an error in listening; fr, es: hear the western
  f-for-h words as different words; recognition only, so no production error is scored [I].
- **Teach and prove:** dialect-labelled clips. Minimal pairs: none; dialect pairs by word. Scoring:
  recognition only; all accepted. Full entry in `docs/curriculum/phonology/ha.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: New00 [I] (verify); interim notes block (9
  Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `everyday-connectors`
*A2 · phrasing*
- **Form:** Frame by label: *kuma*, *amma*, *sai*, *bayan haka* type sequence chunks, *saboda*, *don
  haka* (verify chunks against captions).
- **Use:** joining simple sentences in speech and messages. Map scope: and, but, then, after that,
  because and so to join simple sentences.
- **Pitfalls:** Register boundary: neutral. Building the frame word for word from the learner's
  language instead of the Hausa frame named in Form [I].
- **Teach and prove:** short narrative writing.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; map example forms: *sai*, *saboda*,
  *bayan* [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `invitations-and-arrangements`
*A2 · phrasing*
- **Form:** Frame by label: subjunctive hortative, *zo* (come), time words, indirect declines.
- **Use:** inviting, accepting, declining, fixing time and place. Map scope: Inviting, suggesting,
  accepting and declining, and fixing a time and place.
- **Pitfalls:** Register boundary: refusals are softened (`kunya-and-indirectness`). Building the
  frame word for word from the learner's language instead of the Hausa frame named in Form [I].
- **Teach and prove:** chat role-play.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `online-transactions`
*A2 · phrasing*
- **Form:** Frame by label: impersonal completive for confirmations; English banking loans.
- **Use:** transfers, airtime and data, deliveries. Map scope: Paying by transfer, topping up
  airtime and data, ordering and confirming a delivery.
- **Pitfalls:** Register boundary: mixing normal here (`english-mixing-ha`). Building the frame word
  for word from the learner's language instead of the Hausa frame named in Form [I].
- **Teach and prove:** read a transfer notice; confirm a delivery.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; [I]; interim notes block (9 Dec
  2026), reviewed in `reviews/ha.md` [V-doc].

### `relaying-the-main-point`
*A2 · phrasing*
- **Form:** Frame by label: the reporting verb *ce* as a **fixed chunk** after the speaker;
  connectors. The reported-speech system is `reported-speech-ce` (B1).
- **Use:** voice notes, announcements. Map scope: Passing on the main point of a short notice, voice
  note or announcement; the reporting verb ce is used here as a fixed chunk, and taught as a system
  in reported-speech-ce (B1).
- **Pitfalls:** Register boundary: neutral. Building the frame word for word from the learner's
  language instead of the Hausa frame named in Form [I].
- **Teach and prove:** listen and summarise in one line; typed summary scored by a SceneJudge rubric
  (main point present).
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `group-task-language`
*A2 · phrasing*
- **Form:** Frame by label: hortative subjunctive; asking opinions.
- **Use:** dividing a simple task in a group chat. Map scope: Suggesting, asking what others think
  and dividing a simple task.
- **Pitfalls:** Register boundary: deference to elders in mixed-age groups. Building the frame word
  for word from the learner's language instead of the Hausa frame named in Form [I].
- **Teach and prove:** collaborative chat task.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `polite-requests`
*A2 · register*
- **Form:** Frame by label: *don Allah* (please), subjunctive request (`subjunctive-ha`, now a
  prerequisite), titles, greeting first.
- **Use:** asking favours, ordering, asking directions. Map scope: Requests with don Allah (please),
  with the subjunctive instead of the bare command, and softened with titles and greetings first.
- **Pitfalls:** Register boundary: bare imperatives to elders or strangers are rude. Choosing the
  wrong level of formality or the wrong formula for the person and occasion [I].
- **Teach and prove:** rewrite a bare command politely; typed polite request scored by SceneJudge
  for frame and register.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; [I]; map example forms: *don
  Allah* [I]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `informal-messages`
*A2 · register*
- **Form:** Frame by label: plain letters for hooks, joined/split word division, English words.
- **Use:** chat, voice notes. Map scope: Chat and voice-note style: short greetings, hooked letters
  written plain (k for ƙ), words run together or split, English words; recognised, and accepted in
  chat-style answers.
- **Pitfalls:** Register boundary: accepted in chat-style answers; not in formal items from B1.
  Choosing the wrong level of formality or the wrong formula for the person and occasion [I].
- **Teach and prove:** read real-style messages; write one.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: [M]; [I]; map example forms: *koda yake* /
  *ko da yake* [M: FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `occasion-and-condolence-formulas-ha`
*A2 · register*
- **Form:** Frame by label: fixed formulas and their expected replies (attested sources only; the
  map flags the condolence formula for verification).
- **Use:** condolences, Sallah, Ramadan, weddings, births. Map scope: Condolences, wishes for Sallah
  and Ramadan, congratulations on a wedding or a birth, and the replies each expects.
- **Pitfalls:** Register boundary: formulas carry religious content; never parodied. Choosing the
  wrong level of formality or the wrong formula for the person and occasion [I].
- **Teach and prove:** match the formula to the occasion; recognition first.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: [I]; map example forms: *Allah ya jiƙan sa*
  [I] (verify); interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `english-mixing-ha`
*A2 · register*
- **Form:** Frame by label: English words inside the Hausa frame (pronoun slot, linker, *ne*/*ce*).
- **Use:** urban Nigerian speech. Map scope: Urban speakers in Nigeria mix English words into Hausa
  sentences (and Pidgin further south); Okiri accepts the English words natives use and never
  requires them.
- **Pitfalls:** Register boundary: accepted, never required; formal items expect Hausa. Choosing the
  wrong level of formality or the wrong formula for the person and occasion [I]. Contrast notes
  (map): en: Nigerian learners already mix; reassure them that mixed urban Hausa is real Hausa, and
  teach the Hausa word alongside.
- **Teach and prove:** spot the English span; grading per map note 4.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: [I]; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `indefinite-pronouns-ha`
*A2 · grammar*
- **Form:** *wani, wata, waɗansu/wasu, kowa, komai, ko'ina, kowane, kowace, duk*; negatives with *ba
  … ba* or *babu* [I]; *wani*, *wasu*, *duk* in the top 60 forms [V computed].
- **Use:** someone, something, everyone, nobody; *wani* also introduces a new referent ("a
  certain").
- **Pitfalls:** en, fr: double-negative avoidance leads learners to drop *ba*; es, pt-BR: *nadie*
  transfer is helpful.
- **Teach and prove:** "who came? nobody" answer items; recognition of *wani* as a new-referent
  marker in stories.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: New00 [I]; map example forms: *wani*,
  *wasu*, *duk* [V computed: FineWeb-2 top 60]; *kowa*, *komai* [I]; interim notes block (9 Dec
  2026), reviewed in `reviews/ha.md` [V-doc].

### `allative-za-ha`
*A2 · grammar*
- **Form:** *za* + short object-type pronoun (*ni, ka, ki, shi, ta, mu, ku, su*) + place; spelled
  like the future set (*za ka*) and told apart from it by tone [I: Newman 2000, Jaggar 2001 from
  memory, AI reviewer A and resolver] (verify).
- **Use:** where someone is heading; the everyday where-are-you-going exchange.
- **Pitfalls:** all: using the independent pronoun (*kai*) after *za*; using the future set plus
  *je*/*tafi*, which is understood but not idiomatic in the greeting exchange (verify).
- **Teach and prove:** greeting chunk first; recognition beside `future-za`; typed answer naming a
  destination; the future/allative pair is listening-only (`tone-and-length-in-grammar`).
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: New00 [I] (verify); map example forms: *za*
  [V-att: FLEURS]; the za + short pronoun frame [I] (verify); interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `time-frequency-duration-ha`
*A2 · grammar*
- **Form:** *sau* + number, *kullum*, *tun*, *har*, duration nouns *shekara*, *wata*, *kwana*, and
  *ke nan* [I]; *har* in the top 60 forms [V computed].
- **Use:** how often, since when, until when, how long.
- **Pitfalls:** en: "for" duration frame translated with *don*; fr: *depuis* tense transfer.
- **Teach and prove:** routine descriptions; calendar items.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *har* [V
  computed: FineWeb-2 top 60]; *tun*, *sau*, *kullum* [I]; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `person-nouns-dan-ba-ha`
*A2 · grammar*
- **Form:** *ɗan* (m), *'yar* (f), *'yan* (pl) + noun; *Ba-…-e*, *Ba-…-iya*, *…-awa* for people of a
  place [I]; *'yan* very frequent, written *'yan* 3,375, *yan* 5,619 and *ƴan* 385 times [V
  computed: FineWeb-2].
- **Use:** members, natives, small things; many fixed words for occupations and groups.
- **Pitfalls:** reading *ɗan* literally as "son" every time; plural *'yan* written without
  apostrophe (accepted in chat).
- **Teach and prove:** pattern recognition across 20 frequent compounds; ethnonym items.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: New00 [I]; map example forms: *'yan*
  [V-att: FLEURS; V computed: FineWeb-2]; *ɗan*, *'yan sanda* [I]; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `sai-multifunction-ha`
*A2 · grammar*
- **Form:** *sai* [V computed: top 40 forms].
- **Use:** then (stories), only/except, until (leave-taking), must (+ subjunctive).
- **Pitfalls:** all: one gloss for every use.
- **Teach and prove:** taught by frame; multiple-choice meaning-in-context; mastery is correct
  interpretation in four frames plus one productive "then" in a story.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *sai* [V
  computed: FineWeb-2 top 60]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md`
  [V-doc].

### `statives-ha`
*A2 · grammar*
- **Form:** -e stative forms with continuous pronoun (seated, standing, lying) [V-doc: map];
  *zaune*, *tsaye*, *kwance* met as words in A1 location talk.
- **Use:** positions and resulting states.
- **Pitfalls:** es, pt-BR: *estar* + participle transfer helpful; en: progressive "sitting"
  translated with the verbal noun.
- **Teach and prove:** picture description of postures; typed completion with the stative.
  Re-levelled from B1 to A2 by the resolver (review finding A5).
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *zaune*,
  *tsaye*, *kwance* [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md`
  [V-doc].

### `palatalised-labialised-consonants-ha`
*A2 · pronunciation*
- **Form:** fy, gy, ky, ƙy, gw, kw, ƙw against plain consonants; s/sh, t/c, z/j, d/j alternations
  before front vowels; geminates against singletons [I] (verify).
- **Use:** The digraph consonants fy, gy, ky, ƙy, gw, kw, ƙw; the s→sh, t→c, z→j and d→j changes
  before front vowels that learners meet in plurals and verb forms; and double consonants, which are
  pronounced long [V-doc: map row].
- **Pitfalls:** All: drop the w or y of kw, gw, ky, ƙw (k/kw initial pairs); en, es, fr: say
  geminates as single consonants; all: fail to recognise s/sh, t/c, z/j, d/j alternants of the same
  word in plurals and grade forms [I].
- **Teach and prove:** listening first; alternations recognised when meeting plurals and grade
  forms. Minimal pairs: the near-minimal set /kʲʼaːɽa/, /kʼaːɽaː/, /kʷʼaːɽaː/ [V, secondary:
  Wikipedia, citing Schuh and Yalwa 1999] (see `phonology/ha.md`); k/kw and g/gw initial pairs and
  singleton/geminate medial pairs from the verified lexicon. Scoring: transcript-only; the digraphs are spelled, so transcript evidence is
  meaningful. Full entry in `docs/curriculum/phonology/ha.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: New00 [I] (verify); map example forms:
  *fy*, *gw*, *kw*, *ƙw*, *ky* [V-doc: map pronunciation notes]; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

## B1

### `relative-place-time-manner`
*B1 · grammar*
- **Form:** *inda*, *lokacin da*, *yadda* + relative aspect [V-doc: map]; *yadda* and *lokacin* in
  the top 60 forms [V computed].
- **Use:** where, when, how clauses; *yadda* opens many news headlines.
- **Pitfalls:** general aspect inside; *yadda* read only as "how?".
- **Teach and prove:** headline reading; combine-clause items.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *inda*,
  *lokacin da*, *yadda* [V-att: FLEURS]; *Yadda ...* headlines [V-att: BBC Hausa]; interim notes
  block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `complement-cewa`
*B1 · grammar*
- **Form:** *cewa* (that) after say, think, know [V-doc: map]; *cewa* in the top 20 forms [V
  computed].
- **Use:** reported content, opinions.
- **Pitfalls:** es, fr: expecting a subjunctive after *cewa*; omission is also natural in speech
  (verify).
- **Teach and prove:** opinion frames; reading news quotes.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *cewa*
  [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `reported-speech-ce`
*B1 · grammar*
- **Form:** *ce* (say) + quotation; *cewa* for indirect; no backshift [V-doc: map]; *ce* in the top
  30 forms [V computed].
- **Use:** direct quotation is the norm in speech and news.
- **Pitfalls:** es, fr, en: backshifting aspect; changing pronouns unnecessarily.
- **Teach and prove:** relay tasks; mastery is a correct relayed message.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *sun ce*
  [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `conditional-idan-in`
*B1 · grammar*
- **Form:** *idan*/*in* + completive (or other sets), consequence in future or subjunctive [V-doc:
  map].
- **Use:** real conditions, also "when(ever)".
- **Pitfalls:** using the future in the if-clause (en "will" transfer is rare, es/fr present
  transfer common).
- **Teach and prove:** plan and advice items.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *idan*
  [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `time-clauses-ha`
*B1 · grammar*
- **Form:** *bayan, kafin, lokacin da, yayin da, tun* + relative aspect where required [V-doc: map];
  *bayan* in the top 60 forms [V computed].
- **Use:** sequencing events.
- **Pitfalls:** general aspect after *lokacin da*; *kafin* + subjunctive missed (verify).
- **Teach and prove:** story ordering; `sequencing-a-story`.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *yayin da*,
  *kafin*, *tun* [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md`
  [V-doc].

### `purpose-don-domin`
*B1 · grammar*
- **Form:** *don*/*domin* + subjunctive or verbal noun; *saboda* because [V-doc: map]; *don* and
  *domin* in the top 60 forms [V computed].
- **Use:** purpose versus cause; *don* is ambiguous between them by frame.
- **Pitfalls:** all: subjunctive missed after purpose *don*.
- **Teach and prove:** disambiguate *don* by what follows.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *domin*,
  *don*, *saboda* [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md`
  [V-doc].

### `verb-grades-full`
*B1 · grammar*
- **Form:** grades with meanings: causative -ar/-da, ventive -o, totality -e, undergoing -u, plus
  base grades [V-doc: map; Parsons' numbering, I].
- **Use:** derive direction, completeness, causation from one root.
- **Pitfalls:** all: grade endings treated as tense; wrong pre-object form.
- **Teach and prove:** one root, many grades family cards; recognition before production; numbers of
  grades never taught as labels to learners *(judgement)*.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Wiki [V, secondary]; New00 [I]; map example
  forms: *ɓullo*, *sayarwa* [V-att: FLEURS] (verify grade analysis); interim notes block (9 Dec
  2026), reviewed in `reviews/ha.md` [V-doc].

### `verbal-nouns-ha`
*B1 · grammar*
- **Form:** the formation system: -wa, -arwa, irregular verbal nouns; linked forms before objects
  [V-doc: map].
- **Use:** after the continuous, after prepositions, as subjects.
- **Pitfalls:** all: plain verb after the continuous; wrong verbal noun guessed by rule.
- **Teach and prove:** the frequent verbal nouns are learnt word by word from A1 on `common-verbs`
  cards; B1 teaches the patterns and the linked forms; predict-the-pattern items for new verbs.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *yin*,
  *ɗaukar* [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `pluractional-verbs`
*B1 · grammar*
- **Form:** verbs: partial reduplication, the first consonant-vowel-consonant copied, often with a
  doubled consonant [I]; reduplicated nouns for widespread events (the map's *kashe-kashe* shows the
  noun pattern) [V-doc: map].
- **Use:** repeated actions, many objects or participants.
- **Pitfalls:** reading them as unknown verbs.
- **Teach and prove:** recognition first; produce for 10 frequent verbs.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: New00 [I]; map example forms: *kashe-kashe*
  (noun pattern) [V-att: BBC Hausa]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md`
  [V-doc].

### `negation-full-ha`
*B1 · grammar*
- **Form:** negative future, negative focus (*ba … ba ne*, verify), relative-clause negatives,
  impersonal negative, *babu* + verbal noun [V-doc: map].
- **Use:** negating focus and subordinate clauses correctly.
- **Pitfalls:** all: generic *ba … ba* in every context.
- **Teach and prove:** contrast table; transformation items.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *ba za*
  [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `information-structure-ha`
*B1 · grammar*
- **Form:** neutral order + general aspect versus fronting + relative aspect [V-doc: map].
- **Use:** choose by what is new.
- **Pitfalls:** focus used everywhere after learners master it at A2.
- **Teach and prove:** choose the natural answer to a context question.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; interim notes block (9 Dec
  2026), reviewed in `reviews/ha.md` [V-doc].

### `work-and-study-vocab`
*B1 · vocabulary*
- **Form:** workplace, school, Islamic school, university, exams. Frequency band: B1 ranks
  2,001–3,000. Each entry carries: loan tag, gender, plural.
- **Use:** Workplace, school, Islamic school, university and exam words [V-doc: map row].
- **Pitfalls:** Gender and plural are learnt per noun, not guessed from a final -a
  (`noun-gender-ha`); feed spellings often drop the hooks, so a plain spelling may be a different
  word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead where Hausa splits or merges
  a field [I].
- **Teach and prove:** CV and timetable tasks.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; map example forms: *makaranta*,
  *jami'a* [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `technology-internet-vocab`
*B1 · vocabulary*
- **Form:** phones, apps, internet; Hausa coinages and English words. Frequency band: B1; English
  spans counted separately (§4). Each entry carries: coinage and loan side by side.
- **Use:** Phones, apps and the internet: Hausa coinages next to the English words most people use
  [V-doc: map row].
- **Pitfalls:** Urban speech often uses English technology words; both are accepted and the Hausa
  word is taught alongside [V-doc: map code-switching rules]. Gender and plural are learnt per noun,
  not guessed from a final -a (`noun-gender-ha`); feed spellings often drop the hooks, so a plain
  spelling may be a different word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead
  where Hausa splits or merges a field [I].
- **Teach and prove:** both accepted; recognition of BBC-style coinages.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; [I]; map example forms: *manhaja*
  'app' [V-att: BBC Hausa]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `housing-vocab`
*B1 · vocabulary*
- **Form:** renting, compounds, utilities, neighbours. Frequency band: B1. Each entry carries:
  gender, plural.
- **Use:** Renting, compounds and flats, rent, electricity, water and neighbours [V-doc: map row].
- **Pitfalls:** Gender and plural are learnt per noun, not guessed from a final -a
  (`noun-gender-ha`); feed spellings often drop the hooks, so a plain spelling may be a different
  word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead where Hausa splits or merges
  a field [I].
- **Teach and prove:** complaint and enquiry tasks.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `everyday-admin-vocab`
*B1 · vocabulary*
- **Form:** forms, ID, voter cards, offices, fees. Frequency band: B1. Each entry carries: loan tag.
- **Use:** Forms, ID, voter cards, offices, appointments and fees [V-doc: map row].
- **Pitfalls:** Gender and plural are learnt per noun, not guessed from a final -a
  (`noun-gender-ha`); feed spellings often drop the hooks, so a plain spelling may be a different
  word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead where Hausa splits or merges
  a field [I].
- **Teach and prove:** form reading.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; [I]; map example forms: *fom* [V-att:
  BBC Hausa]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `false-friends`
*B1 · vocabulary*
- **Form:** loans whose meaning shifted, keyed by en, fr, Arabic (hi/Urdu speakers). Frequency band:
  by item. Each entry carries: source word, Hausa meaning, warning.
- **Use:** Loans whose Hausa meaning has shifted from the source, keyed by native language (English,
  French, Arabic) [V-doc: map row].
- **Pitfalls:** The core of this concept: Arabic-origin words shared with Urdu and Hindi, and
  English loans whose Hausa meaning has shifted [V-doc: map contrast notes; I]. Gender and plural
  are learnt per noun, not guessed from a final -a (`noun-gender-ha`); feed spellings often drop the
  hooks, so a plain spelling may be a different word (`implosives-b-d`, `ejectives-k-ts`);
  one-to-one glosses mislead where Hausa splits or merges a field [I].
- **Teach and prove:** contrast cards; only verified items.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: [I]; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `ideophones-and-intensifiers`
*B1 · vocabulary*
- **Form:** adjective-specific ideophones and general intensifiers (*sosai*) [V-doc: map]; size
  target ~10 intensifiers and ~30 ideophones *(judgement)*. Frequency band: pinned; many ideophones
  are rare individually. Each entry carries: the word it collocates with; sound line essential (tone
  and length are part of their effect), from a verified source only.
- **Use:** Ideophones that intensify a specific adjective or verb (very white, completely full) and
  the common intensifiers such as sosai; frequent in speech and song [V-doc: map row].
- **Pitfalls:** Each ideophone or intensifier collocates with particular words; learners attach them
  freely [I]. Gender and plural are learnt per noun, not guessed from a final -a (`noun-gender-ha`);
  feed spellings often drop the hooks, so a plain spelling may be a different word
  (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead where Hausa splits or merges a
  field [I].
- **Teach and prove:** recall (typed) required for *sosai* and the commonest intensifiers;
  ideophones are recognised (match ideophone to adjective). Attested items only.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: New00 [I]; map example forms: *sosai*
  [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `titles-and-emirate-vocab`
*B1 · vocabulary*
- **Form:** *Sarki, Waziri, Galadima, Hakimi, Mai Gari*, Islamic titles [V-doc: map]. Frequency
  band: pinned; frequent in news and drama. Each entry carries: role description, neutral gloss.
- **Use:** Traditional titles (Sarki, Waziri, Galadima, Hakimi, Mai Gari), Islamic titles and the
  vocabulary of the emirates that runs through news and drama [V-doc: map row].
- **Pitfalls:** Titles are used with the right person and context only; learners overuse them or
  translate them as ranks in their own system [I]. Gender and plural are learnt per noun, not
  guessed from a final -a (`noun-gender-ha`); feed spellings often drop the hooks, so a plain
  spelling may be a different word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead
  where Hausa splits or merges a field [I].
- **Teach and prove:** news reading; neutral, non-political framing.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: [I]; map example forms: *Sarki*, *sarakuna*
  [V-att: FLEURS]; *Sarkin Musulmi* [V-att: Aminiya]; interim notes block (9 Dec 2026), reviewed in
  `reviews/ha.md` [V-doc].

### `connected-speech-ha`
*B1 · pronunciation*
- **Form:** pronoun + aspect fusion, word run-together, final vowel shortening in fast speech [I].
- **Use:** How pronouns fuse with aspect markers and words run together in fast speech, and why
  spellings like zasu and za su both appear [V-doc: map row].
- **Pitfalls:** All: expect each pronoun-aspect form as a separate word and miss fused forms
  (*zasu*); en, fr: listen for stress-timed reductions that Hausa does not use [I].
- **Teach and prove:** slow/normal speed pairs; dictation with tolerance for joined spellings.
  Minimal pairs: none as word pairs; taught by phrase and clip. Scoring: transcript-only. Full entry
  in `docs/curriculum/phonology/ha.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: [M]; [I]; map example forms: *zasu* [M:
  FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `dialect-accent-recognition-ha`
*B1 · pronunciation*
- **Form:** Kano, Katsina, Sokoto, Zaria, Niger, L2 Hausa.
- **Use:** Recognising Kano, Katsina, Sokoto, Zaria and Niger accents and Hausa spoken as a second
  language in the feed; recognition only [V-doc: map row].
- **Pitfalls:** All: treat western, Zaria or Niger forms as errors or as different words; fr: notice
  French loans in Niger clips but not the sound differences [I].
- **Teach and prove:** labelled clips; "which region?" is not tested, understanding is. Minimal
  pairs: none as word pairs; taught by phrase and clip. Scoring: recognition only. Full entry in
  `docs/curriculum/phonology/ha.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Wiki [V, secondary]; [I]; interim notes
  block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `spoken-fillers`
*B1 · phrasing*
- **Form:** Frame by label: *to, wato, ai, dai* and similar (attested captions only); builds on
  `discourse-particles-ha` (now a prerequisite).
- **Use:** holding the floor, softening, stalling. Map scope: The frequent discourse markers used to
  hold the floor, soften and stall.
- **Pitfalls:** Register boundary: informal speech; sparse in news. Building the frame word for word
  from the learner's language instead of the Hausa frame named in Form [I].
- **Teach and prove:** recognition in clips; recall by choosing and typing the filler in a guided
  chat turn.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: [I]; CEFR; interim notes block (9 Dec
  2026), reviewed in `reviews/ha.md` [V-doc].

### `idioms`
*B1 · phrasing*
- **Form:** Frame by label: attested captions only (map grading note 6).
- **Use:** everyday fixed expressions. Map scope: Frequent fixed expressions taken from attested
  captions only.
- **Pitfalls:** Register boundary: mostly informal. Building the frame word for word from the
  learner's language instead of the Hausa frame named in Form [I].
- **Teach and prove:** meaning-in-context items.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; [I]; interim notes block (9 Dec
  2026), reviewed in `reviews/ha.md` [V-doc].

### `sequencing-a-story`
*B1 · phrasing*
- **Form:** Frame by label: completive, *sai* (then), time clauses, relative aspect.
- **Use:** telling an event or plot. Map scope: Telling a story or film plot with the completive,
  sai (then), time clauses and the relative aspect.
- **Pitfalls:** Register boundary: neutral. Building the frame word for word from the learner's
  language instead of the Hausa frame named in Form [I].
- **Teach and prove:** picture-story retell. Lesson evidence: a typed six-event story scored by a
  SceneJudge rubric (order markers, completive and relative aspect). Feed evidence: clip
  multiple-choice on event order.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `expressing-opinion`
*B1 · phrasing*
- **Form:** Frame by label: think-verbs + *cewa*, "in my view" chunks.
- **Use:** giving and supporting a view. Map scope: I think, in my view, I agree, with brief
  reasons.
- **Pitfalls:** Register boundary: direct disagreement with elders avoided. Building the frame word
  for word from the learner's language instead of the Hausa frame named in Form [I].
- **Teach and prove:** comment on a clip.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `cause-and-consequence`
*B1 · phrasing*
- **Form:** Frame by label: *saboda, don, domin*, result chunks.
- **Use:** explaining why. Map scope: because, since, so and as a result.
- **Pitfalls:** Register boundary: neutral. Building the frame word for word from the learner's
  language instead of the Hausa frame named in Form [I].
- **Teach and prove:** cause-effect writing.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; map example forms: *saboda*, *don
  haka* [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `complaints-and-problems`
*B1 · phrasing*
- **Form:** Frame by label: greeting first, polite subjunctive, indirect framing.
- **Use:** reporting a problem, asking for a fix. Map scope: Explaining a problem, complaining and
  asking for a fix, politely and indirectly.
- **Pitfalls:** Register boundary: blunt complaints lose face. Building the frame word for word from
  the learner's language instead of the Hausa frame named in Form [I].
- **Teach and prove:** role-play with a landlord or shop.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `hopes-plans-ambitions`
*B1 · phrasing*
- **Form:** Frame by label: future, *so*, the God-willing formula (optional).
- **Use:** plans, hopes. Map scope: Plans and hopes with the future, ina so and In sha Allahu.
- **Pitfalls:** Register boundary: formula optional for all learners. Building the frame word for
  word from the learner's language instead of the Hausa frame named in Form [I].
- **Teach and prove:** talk about next year.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `online-comments-and-replies`
*B1 · phrasing*
- **Form:** Frame by label: reactions, questions, clarifications.
- **Use:** comments on posts and videos. Map scope: Commenting on posts and videos and asking and
  answering clarifications.
- **Pitfalls:** Register boundary: plain spellings accepted. Building the frame word for word from
  the learner's language instead of the Hausa frame named in Form [I].
- **Teach and prove:** reply to a real-style comment.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `summarising-a-short-text`
*B1 · phrasing*
- **Form:** Frame by label: reported speech, impersonal.
- **Use:** passing on a news item. Map scope: Passing on the information of a clear short text or
  news item.
- **Pitfalls:** Register boundary: neutral. Building the frame word for word from the learner's
  language instead of the Hausa frame named in Form [I].
- **Teach and prove:** summary in Hausa or the learner's language.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `checking-understanding`
*B1 · phrasing*
- **Form:** Frame by label: yes-no questions, *ko* tag, indirect questions.
- **Use:** confirming details. Map scope: Repeating back, asking do you mean and confirming details.
- **Pitfalls:** Register boundary: neutral. Building the frame word for word from the learner's
  language instead of the Hausa frame named in Form [I].
- **Teach and prove:** clarification role-play.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `informal-go-between`
*B1 · phrasing*
- **Form:** Frame by label: reported speech, titles.
- **Use:** relaying between a Hausa-speaking elder and a visitor. Map scope: Relaying what is said
  between two people, for example a Hausa-speaking elder and an English-speaking visitor.
- **Pitfalls:** Register boundary: respect markers kept when relaying. Building the frame word for
  word from the learner's language instead of the Hausa frame named in Form [I].
- **Teach and prove:** three-turn mediation task.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; [I]; interim notes block (9 Dec
  2026), reviewed in `reviews/ha.md` [V-doc].

### `formal-register`
*B1 · register*
- **Form:** Frame by label: titles, Arabic-origin formal words, full forms.
- **Use:** news, offices, public speech. Map scope: The register of news, offices and public speech:
  titles, Arabic-origin formal words and full forms.
- **Pitfalls:** Register boundary: less English mixing. Choosing the wrong level of formality or the
  wrong formula for the person and occasion [I].
- **Teach and prove:** register-sort items.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: [I]; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `kunya-and-indirectness`
*B1 · register*
- **Form:** Frame by label: name avoidance for some relatives, indirect refusals (verify details).
- **Use:** modesty and restraint in family and public life. Map scope: Kunya (modesty, restraint):
  avoiding names of some relatives, indirect refusals, not saying no bluntly, and reading indirect
  answers (verify the details with reviewers); recognition only.
- **Pitfalls:** Register boundary: learners recognise indirect "no"; not asked to perform avoidance.
  Choosing the wrong level of formality or the wrong formula for the person and occasion [I].
  Contrast notes (map): hi: respect through titles and kin terms is familiar.
- **Teach and prove:** **Recognition only** (map grading note 1; added to the map's list by the
  resolver): mastered by interpreting indirect answers in clips (multiple-choice), on two days.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: [I]; map example forms: *kunya* [I];
  interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `formal-letter-conventions-ha`
*B1 · register*
- **Form:** Frame by label: opening and closing formulas (attested models only).
- **Use:** applications, requests, complaints. Map scope: Opening and closing formulas of formal
  letters and messages (applications, requests, complaints).
- **Pitfalls:** Register boundary: formal; hooks expected. Choosing the wrong level of formality or
  the wrong formula for the person and occasion [I].
- **Teach and prove:** complete a letter template.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: [I]; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `potential-aspect-ha`
*B1 · grammar*
- **Form:** *na, ka, kya, ya, ta, ma, kwa, sa, a*, all long with falling tone [I: Newman 2000 from
  memory] (verify). The singular forms are spelled like the completive and differ by tone, not
  length; *kya*, *ma*, *kwa* and *sa* are distinct in writing (*sa* is also the negative-continuous
  *sa*).
- **Use:** likely or indefinite future, assurances, proverbs [I].
- **Pitfalls:** all: hearing it as the completive; reading *sa* as the negative continuous.
- **Teach and prove:** **Recognition only** (map grading note 1; map list, resolver): mastered on
  recognition on two days, by listening pairs and reading the distinct plural forms. Production
  belongs to `fine-aspect-mood-choice-ha` (C2, which now has this as a prerequisite).
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: New00 [I] (verify); map example forms: —
  (singular forms spelled like the completive; *kya*, *ma*, *kwa*, *sa* distinct in writing) [I]
  (verify); interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `aspectual-auxiliaries-ha`
*B1 · grammar*
- **Form:** *riga, taɓa, fara, gama, ci gaba da, dinga/ringa, kusa* + verbal noun or verb [I].
- **Use:** already, ever, begin, finish, continue, keep on, nearly; the "perfect" meanings that the
  aspect sets do not carry alone.
- **Pitfalls:** en, es, fr, pt-BR: trying to express "have ever" with the completive alone.
- **Teach and prove:** experience questions; frames per auxiliary.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *fara*, *ci
  gaba da* [I]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `indirect-questions-ha`
*B1 · grammar*
- **Form:** *ko* (whether); question word + relative aspect embedded [I]; *ko* in the top 30 forms
  [V computed].
- **Use:** I don't know whether, ask who.
- **Pitfalls:** keeping question intonation; general aspect after the embedded word.
- **Teach and prove:** mediation items (`checking-understanding`); transform direct into indirect.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *ko* [V
  computed: FineWeb-2 top 60]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md`
  [V-doc].

### `discourse-particles-ha`
*B1 · grammar*
- **Form:** *dai, fa, kuwa, ma, kam, ai, ashe, wai, to* [I]; *dai* in the top 60 forms [V computed].
- **Use:** stance, insistence, contrast, surprise; *wai* marks hearsay.
- **Pitfalls:** over-use once learnt; ignoring *wai* and reporting hearsay as fact.
- **Teach and prove:** recognition of all with clip context (feed: clip multiple-choice on the
  particle's force). Productive evidence at B1: *dai*, *fa* or *to* in a typed chat reply passed by
  SceneJudge. The others are produced in `hedging-and-nuance` (B2, *wai*) and
  `irony-and-understatement` (C1, *fa*, *dai*), which now list this concept as a prerequisite.
  Attested-caption examples only.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: New00 [I]; map example forms: *dai* [V
  computed: FineWeb-2 top 60]; *fa*, *kuwa*, *wai* [I]; interim notes block (9 Dec 2026), reviewed
  in `reviews/ha.md` [V-doc].

## B2

### `headline-news-style-ha`
*B2 · grammar*
- **Form:** subject + completive headlines, *Yadda* + clause, question headlines, quoted speaker
  after a dash; impersonal and verbal-noun style [V-doc: map].
- **Use:** reading BBC, VOA, DW, Aminiya headlines; FineWeb-2 Hausa is dominated by such sites [V
  computed: top domains legit, leadership, bbc, voahausa, dw].
- **Pitfalls:** reading a headline completive as past only; missing the impersonal subject.
- **Teach and prove:** headline-to-gist items; headline writing from a summary.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: News sites [V]; [I]; map example forms:
  *Tinubu ya gana da*, *Yadda ...*, *Me ke haddasa* [V-att: BBC Hausa]; interim notes block (9 Dec
  2026), reviewed in `reviews/ha.md` [V-doc].

### `counterfactual-da`
*B2 · grammar*
- **Form:** *da* (had) in both clauses [V-doc: map] (verify).
- **Use:** unreal past, regrets.
- **Pitfalls:** confusing counterfactual *da* with *da* (and, with), the commonest word [V computed:
  rank 1].
- **Teach and prove:** regret frames; recognition in drama clips.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I] (verify); interim notes block (9
  Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `concessive-ko-da-yake`
*B2 · grammar*
- **Form:** *ko da yake*, *duk da cewa*, *ko da* [V-doc: map]; spelled *ko da yake* 95 and *koda
  yake* 27 times [V computed: FineWeb-2].
- **Use:** although, even if.
- **Pitfalls:** stacking with *amma* as in some L1s (acceptable in speech, verify).
- **Teach and prove:** argumentative writing; both spellings accepted.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; map example forms: *ko da yake*,
  *koda yake* [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md`
  [V-doc].

### `relatives-with-resumptives`
*B2 · grammar*
- **Form:** resumptive pronouns for object, possessor and preposition gaps [V-doc: map].
- **Use:** complex relatives in news and formal speech.
- **Pitfalls:** en, fr, es: leaving the gap empty after prepositions.
- **Teach and prove:** sentence-combining with labels; reading.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: New00 [I]; interim notes block (9 Dec
  2026), reviewed in `reviews/ha.md` [V-doc].

### `formal-impersonal-ha`
*B2 · grammar*
- **Form:** impersonal and grade-7 forms [V-doc: map].
- **Use:** reports and announcements.
- **Pitfalls:** translating grade 7 as active.
- **Teach and prove:** report reading; transformation.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: New00 [I]; interim notes block (9 Dec
  2026), reviewed in `reviews/ha.md` [V-doc].

### `topic-and-word-order-ha`
*B2 · grammar*
- **Form:** fronted topic, contrastive *kuwa*, topic + focus combinations [V-doc: map].
- **Use:** long sentences in talk radio and debate.
- **Pitfalls:** treating topic like focus (changing the aspect set).
- **Teach and prove:** contrast topic/focus pairs; listening.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Jag01 [I]; interim notes block (9 Dec
  2026), reviewed in `reviews/ha.md` [V-doc].

### `reduplication-ha`
*B2 · grammar*
- **Form:** full and partial reduplication in nouns, adjectives, adverbs [V-doc: map].
- **Use:** variety, distribution, intensity.
- **Pitfalls:** reduplicating everything; misreading as stutter in transcripts.
- **Teach and prove:** recognition; produce frequent patterns.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: New00 [I]; map example forms:
  *banbance-banbancen* [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in
  `reviews/ha.md` [V-doc].

### `news-and-media-vocab`
*B2 · vocabulary*
- **Form:** broadcast and online news vocabulary. Frequency band: B2 ranks 3,001–5,000; the
  FineWeb-2 list over-ranks these, so they are capped in earlier bands (§4). Each entry carries:
  formal/everyday register tag.
- **Use:** Broadcast and online news vocabulary [V-doc: map row].
- **Pitfalls:** The frequency list is news-heavy, so news words come here, not at A1-A2 (news
  filter, frequency plan) [V-doc: `frequency/ha.md`]. Gender and plural are learnt per noun, not
  guessed from a final -a (`noun-gender-ha`); feed spellings often drop the hooks, so a plain
  spelling may be a different word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead
  where Hausa splits or merges a field [I].
- **Teach and prove:** news listening.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; map example forms: *Labaran Duniya*,
  *KAI TSAYE* [V-att: BBC Hausa]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md`
  [V-doc].

### `society-politics-vocab`
*B2 · vocabulary*
- **Form:** government, states, elections, security, humanitarian terms; neutral wording. Frequency
  band: B2; *jihar*, *kasar*, *shugaban* are top-60 forms [V computed] but taught at B2 for meaning
  depth, recognised earlier *(judgement)*. Each entry carries: neutral gloss; sensitivity flag.
- **Use:** Government, states and local government, elections, security and humanitarian terms, in
  neutral wording [V-doc: map row].
- **Pitfalls:** Gender and plural are learnt per noun, not guessed from a final -a
  (`noun-gender-ha`); feed spellings often drop the hooks, so a plain spelling may be a different
  word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead where Hausa splits or merges
  a field [I].
- **Teach and prove:** news reading; no partisan items.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; [I]; map example forms: *gwamnan*,
  *zaɓe* and *zabe* [V-att: Aminiya]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md`
  [V-doc].

### `business-and-economy-vocab`
*B2 · vocabulary*
- **Form:** trade, prices, fuel, farming, livestock, jobs. Frequency band: B2. Each entry carries:
  loan tag.
- **Use:** Trade, prices, fuel, farming, livestock and jobs [V-doc: map row].
- **Pitfalls:** Gender and plural are learnt per noun, not guessed from a final -a
  (`noun-gender-ha`); feed spellings often drop the hooks, so a plain spelling may be a different
  word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead where Hausa splits or merges
  a field [I].
- **Teach and prove:** market report listening.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; [I]; map example forms: *tattalin
  arziki* [V-att: Aminiya]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `science-environment-vocab`
*B2 · vocabulary*
- **Form:** drought, desertification, floods, health campaigns. Frequency band: B2. Each entry
  carries: coinage versus loan.
- **Use:** Drought, desertification, floods, health campaigns and agriculture [V-doc: map row].
- **Pitfalls:** Gender and plural are learnt per noun, not guessed from a final -a
  (`noun-gender-ha`); feed spellings often drop the hooks, so a plain spelling may be a different
  word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead where Hausa splits or merges
  a field [I].
- **Teach and prove:** report summary.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; [I]; interim notes block (9 Dec
  2026), reviewed in `reviews/ha.md` [V-doc].

### `arts-culture-vocab`
*B2 · vocabulary*
- **Form:** Kannywood, song, praise singing, fiction genres. Frequency band: B2. Each entry carries:
  genre definition.
- **Use:** Film (Kannywood), song, praise singing, written fiction and the words for their genres
  [V-doc: map row].
- **Pitfalls:** Gender and plural are learnt per noun, not guessed from a final -a
  (`noun-gender-ha`); feed spellings often drop the hooks, so a plain spelling may be a different
  word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead where Hausa splits or merges
  a field [I].
- **Teach and prove:** film review reading.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; [I]; map example forms: *Kannywood*
  [V-att: Aminiya]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `word-building`
*B2 · vocabulary*
- **Form:** agent *ma-…-i*, place *ma-…-a*, instrument *ma-…-i*, abstract -ci, -anci, -ntaka [V-doc:
  map]. Frequency band: derivational families across bands. Each entry carries: root link.
- **Use:** Agent, place and instrument nouns (ma- prefixes), abstract nouns (-ci, -anci, -ntaka) and
  verb families [V-doc: map row].
- **Pitfalls:** Gender and plural are learnt per noun, not guessed from a final -a
  (`noun-gender-ha`); feed spellings often drop the hooks, so a plain spelling may be a different
  word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead where Hausa splits or merges
  a field [I].
- **Teach and prove:** derive-the-word items from known roots.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: New00 [I]; interim notes block (9 Dec
  2026), reviewed in `reviews/ha.md` [V-doc].

### `arabic-loan-layer-ha`
*B2 · vocabulary*
- **Form:** Arabic-origin vocabulary of religion, law, learning, administration. Frequency band: B2.
  Each entry carries: origin, native near-synonym, register.
- **Use:** The Arabic-origin vocabulary of religion, law, learning and administration and its
  register against native near-synonyms [V-doc: map row].
- **Pitfalls:** hi learners with Urdu exposure recognise many Arabic-origin words but meanings can
  differ (check `false-friends`) [V-doc: map contrast notes]. Gender and plural are learnt per noun,
  not guessed from a final -a (`noun-gender-ha`); feed spellings often drop the hooks, so a plain
  spelling may be a different word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead
  where Hausa splits or merges a field [I]. Contrast notes (map): hi: Urdu-influenced speakers
  recognise many Arabic-origin words and formulas; check false friends (`false-friends`).
- **Teach and prove:** register choice items; hi/Urdu speakers' transfer checked.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: New00 [I]; map example forms: *jami'a*
  [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `focus-prosody-ha`
*B2 · pronunciation*
- **Form:** pitch on focused phrase; list and continuation melodies [V-doc: map].
- **Use:** Pitch on the focused phrase, the melody of lists and unfinished utterances [V-doc: map
  row].
- **Pitfalls:** en: marks focus with stress on the word in place instead of fronting with a pitch
  change; fr: uses c'est ... qui, a useful parallel [V-doc: map contrast notes; I].
- **Teach and prove:** listening: which word is focused. Minimal pairs: none as word pairs; taught
  by phrase and clip. Scoring: not scored; contour display. Full entry in
  `docs/curriculum/phonology/ha.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: [I]; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `downdrift-and-tone-in-speech`
*B2 · pronunciation*
- **Form:** downdrift across a phrase; grammatical tone/length at normal speed.
- **Use:** Downdrift across a sentence and hearing grammatical tone and length at normal speed where
  spelling gives no clue [V-doc: map row].
- **Pitfalls:** zh-Hans: expects each tone at a fixed pitch and hears downdrifted highs as lows;
  all: lose the grammatical tone and length pairs at normal speed [I].
- **Teach and prove:** normal-speed discrimination of pronoun sets. Minimal pairs: none as word
  pairs; taught by phrase and clip. Scoring: not scored. Full entry in
  `docs/curriculum/phonology/ha.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: New00 [I]; interim notes block (9 Dec
  2026), reviewed in `reviews/ha.md` [V-doc].

### `argument-connectors`
*B2 · phrasing*
- **Form:** Frame by label: moreover, however, in addition, consequently connectors (attested
  chunks).
- **Use:** building arguments. Map scope: Moreover, however, on the other hand, in addition,
  consequently.
- **Pitfalls:** Register boundary: formal speech and writing. Building the frame word for word from
  the learner's language instead of the Hausa frame named in Form [I].
- **Teach and prove:** structured paragraph.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `concession-and-opposition`
*B2 · phrasing*
- **Form:** Frame by label: `concessive-ko-da-yake` forms, *amma*.
- **Use:** conceding and contrasting. Map scope: Although, even if, despite, whereas.
- **Pitfalls:** Register boundary: neutral to formal. Building the frame word for word from the
  learner's language instead of the Hausa frame named in Form [I].
- **Teach and prove:** argument writing.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `facilitating-a-discussion`
*B2 · phrasing*
- **Form:** Frame by label: inviting views, building on them.
- **Use:** group discussions. Map scope: Inviting reactions and building on others' ideas.
- **Pitfalls:** Register boundary: turn order by seniority in mixed-age groups [I]. Building the
  frame word for word from the learner's language instead of the Hausa frame named in Form [I].
- **Teach and prove:** moderated chat task.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `hedging-and-nuance`
*B2 · phrasing*
- **Form:** Frame by label: perhaps, it seems; *wai* hearsay (from `discourse-particles-ha`, now a
  prerequisite); *kila*/*watakila* type adverbs (verify).
- **Use:** softening claims. Map scope: Softening claims with perhaps, it seems, as far as I know.
- **Pitfalls:** Register boundary: hedging is expected with elders. Building the frame word for word
  from the learner's language instead of the Hausa frame named in Form [I].
- **Teach and prove:** rewrite a blunt claim; typed rewrite scored by SceneJudge for hedge and
  register.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `online-collaboration`
*B2 · phrasing*
- **Form:** Frame by label: linking contributions, repairing misunderstandings.
- **Use:** group work online. Map scope: Working with several people online, linking contributions
  and handling misunderstandings.
- **Pitfalls:** Register boundary: mixed spelling accepted. Building the frame word for word from
  the learner's language instead of the Hausa frame named in Form [I].
- **Teach and prove:** shared-task chat.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `polite-disagreement`
*B2 · phrasing*
- **Form:** Frame by label: titles, hedges, indirect framing.
- **Use:** disagreeing with elders and people of rank. Map scope: Disagreeing without loss of face,
  especially with elders and people of rank.
- **Pitfalls:** Register boundary: face protection central (`kunya-and-indirectness`). Building the
  frame word for word from the learner's language instead of the Hausa frame named in Form [I].
- **Teach and prove:** role-play; mastery is disagreement without a bare negative.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; [I]; interim notes block (9 Dec
  2026), reviewed in `reviews/ha.md` [V-doc].

### `reformulating`
*B2 · phrasing*
- **Form:** Frame by label: *wato* (that is), paraphrase.
- **Use:** not understood. Map scope: Saying the same thing another way when not understood.
- **Pitfalls:** Register boundary: neutral. Building the frame word for word from the learner's
  language instead of the Hausa frame named in Form [I].
- **Teach and prove:** explain a word another way.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `relaying-detailed-arguments`
*B2 · phrasing*
- **Form:** Frame by label: reported speech, connectors.
- **Use:** passing on complex arguments. Map scope: Passing on detailed information and arguments
  from complex texts.
- **Pitfalls:** Register boundary: neutral. Building the frame word for word from the learner's
  language instead of the Hausa frame named in Form [I].
- **Teach and prove:** summarise a talk-radio segment.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `structuring-an-argument`
*B2 · phrasing*
- **Form:** Frame by label: introduction, development, conclusion connectors.
- **Use:** extended argument. Map scope: Introducing, developing and concluding a line of argument.
- **Pitfalls:** Register boundary: formal. Building the frame word for word from the learner's
  language instead of the Hausa frame named in Form [I].
- **Teach and prove:** short essay or voice note.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `verb-noun-collocations`
*B2 · phrasing*
- **Form:** Frame by label: *yi* + noun, *sa* + noun.
- **Use:** fixed verb + noun pairs, many with *yi* and *sa* [V-doc: map]; *yi* and *sa* in the top
  60 forms [V computed]. Map scope: Fixed verb plus noun pairings, many with yi (do) and sa (put).
- **Pitfalls:** Register boundary: neutral. Building the frame word for word from the learner's
  language instead of the Hausa frame named in Form [I].
- **Teach and prove:** collocation matching; productive use.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; [I]; map example forms: *sa hannu*
  [V-att: FLEURS]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `professional-writing-register`
*B2 · register*
- **Form:** Frame by label: formal openings, impersonal, hooks expected.
- **Use:** reports, proposals, emails. Map scope: Reports, proposals and formal emails in Hausa.
- **Pitfalls:** Register boundary: little English mixing. Choosing the wrong level of formality or
  the wrong formula for the person and occasion [I].
- **Teach and prove:** formal email task.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `dialect-lexical-differences-ha`
*B2 · register*
- **Form:** Frame by label: labelled pairs; Niger French loans.
- **Use:** words differing by Kano, western, Niger usage. Map scope: Everyday words that differ
  between Kano, western Hausa and Niger (including French loans in Niger), accepted and labelled.
- **Pitfalls:** Register boundary: all accepted. Choosing the wrong level of formality or the wrong
  formula for the person and occasion [I]. Contrast notes (map): fr: Niger Hausa carries French
  loans [I], which French speakers will notice in Niger clips.
- **Teach and prove:** recognition items.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Wiki [V, secondary]; [I]; interim notes
  block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `code-switching-awareness-ha`
*B2 · register*
- **Form:** Frame by label: urban talk and tech versus news and sermons.
- **Use:** where mixing fits. Map scope: Where English mixing is normal (urban talk, tech, some
  radio) and where it is not (news, sermons, formal speech).
- **Pitfalls:** Register boundary: formal items expect Hausa. Choosing the wrong level of formality
  or the wrong formula for the person and occasion [I].
- **Teach and prove:** judge register appropriateness of clips.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: [I]; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `respect-and-court-register-ha`
*B2 · register*
- **Form:** Frame by label: long-life wish formulas, praise epithets (attested only; the map flags
  its example for verification).
- **Use:** addressing emirs, elders, superiors. Map scope: The deferential register used to emirs,
  elders and superiors (formulaic wishes of long life, praise epithets) as heard in drama and news;
  recognition only.
- **Pitfalls:** Register boundary: recognised, not parodied; learners may use the formulas. Choosing
  the wrong level of formality or the wrong formula for the person and occasion [I].
- **Teach and prove:** **Recognition only** (map grading note 1; added to the map's list by the
  resolver): recognition in drama and news clips on two days.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: [I]; map example forms: *ranka ya daɗe* [I]
  (verify); interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `adjectival-participles-ha`
*B2 · grammar*
- **Form:** -aCCe (m), -aCCiya (f), -aCCu (pl) patterns on verb roots [I] (verify).
- **Use:** resulting states: cooked, written, broken; signs, recipes, descriptions.
- **Pitfalls:** confusing with statives; wrong gender form.
- **Teach and prove:** recognition of the pattern; produce for 10 frequent verbs.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: New00 [I] (verify); map example forms:
  -aCCe, -aCCiya, -aCCu patterns [I]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md`
  [V-doc].

## C1

### `reference-tracking-long-text-ha`
*C1 · grammar*
- **Form:** -n/-r, demonstratives, pronouns across sentences; ellipsis of repeated nouns, verbs and
  independent pronouns where context supplies them [V-doc: map; I].
- **Use:** clarity and cohesion in long texts (G28).
- **Pitfalls:** repeating full nouns; ambiguous *shi*/*ta*; leaving out what the reader cannot
  recover.
- **Teach and prove:** edit a paragraph for reference and ellipsis (typed); feed: clip
  multiple-choice on who or what a pronoun refers to.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: [I]; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `literary-word-order-ha`
*C1 · grammar*
- **Form:** fronting, inversion in prose, song, oratory [V-doc: map].
- **Use:** literary and oral art.
- **Pitfalls:** misreading inverted subject and object.
- **Teach and prove:** recognition with PD texts (Rattray 1913, verify spelling).
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: [I]; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `formal-verbal-noun-style`
*C1 · grammar*
- **Form:** verbal nouns and impersonals in official prose [V-doc: map].
- **Use:** statements, reports, academic writing.
- **Pitfalls:** over-nominalising informal speech.
- **Teach and prove:** rewrite informal into formal.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: [I]; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `academic-lexicon`
*C1 · vocabulary*
- **Form:** academic and specialised vocabulary. Frequency band: C1 ranks 5,001–7,000 plus domain
  lists. Each entry carries: coinage versus loan; register.
- **Use:** The vocabulary of academic and specialised writing in Hausa [V-doc: map row].
- **Pitfalls:** Gender and plural are learnt per noun, not guessed from a final -a
  (`noun-gender-ha`); feed spellings often drop the hooks, so a plain spelling may be a different
  word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead where Hausa splits or merges
  a field [I].
- **Teach and prove:** reading academic Hausa (Wikipedia, CC BY-SA, reading only).
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; [I]; interim notes block (9 Dec
  2026), reviewed in `reviews/ha.md` [V-doc].

### `proverbs-and-references`
*C1 · vocabulary*
- **Form:** *karin magana* and allusions; attested sources only (Rattray, Robinson, captions).
  Frequency band: item-based. Each entry carries: source citation; literal and figurative gloss.
- **Use:** Proverbs (karin magana) as used in speech, media and song, and their shortened allusions;
  attested sources only [V-doc: map row].
- **Pitfalls:** Only proverbs attested in a cited source or caption are taught (map grading note 6);
  learners translate them word for word [V-doc: map]. Gender and plural are learnt per noun, not
  guessed from a final -a (`noun-gender-ha`); feed spellings often drop the hooks, so a plain
  spelling may be a different word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead
  where Hausa splits or merges a field [I].
- **Teach and prove:** meaning-in-context; no invented proverbs.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: [I]; map example forms: *karin magana* [I];
  interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `synonym-precision`
*C1 · vocabulary*
- **Form:** native, Arabic-origin, English-origin near-synonyms. Frequency band: C1. Each entry
  carries: register and connotation notes.
- **Use:** Choosing among native, Arabic-origin and English-origin near-synonyms by register and
  meaning [V-doc: map row].
- **Pitfalls:** Gender and plural are learnt per noun, not guessed from a final -a
  (`noun-gender-ha`); feed spellings often drop the hooks, so a plain spelling may be a different
  word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead where Hausa splits or merges
  a field [I].
- **Teach and prove:** choose-the-word items.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: [I]; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `song-and-praise-genres-vocab`
*C1 · vocabulary*
- **Form:** *waƙa*, *kirari*, praise singers, religious song [V-doc: map]. Frequency band:
  item-based. Each entry carries: genre definition.
- **Use:** The names and roles of song and praise forms (waƙa, kirari, praise singers, religious
  song) and the words used to talk about singers and poets [V-doc: map row].
- **Pitfalls:** Gender and plural are learnt per noun, not guessed from a final -a
  (`noun-gender-ha`); feed spellings often drop the hooks, so a plain spelling may be a different
  word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead where Hausa splits or merges
  a field [I].
- **Teach and prove:** genre identification from clips.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: [I]; map example forms: *waƙa*, *kirari*
  [I]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `youth-slang-ha`
*C1 · vocabulary*
- **Form:** youth slang and Hausa-English mixes; recognition only. Frequency band: attested only;
  refreshed from the pool. Each entry carries: date seen, region, offensiveness flag.
- **Use:** Current slang of young speakers in Kano, Kaduna and online, including Hausa-English
  mixes; recognition only [V-doc: map row].
- **Pitfalls:** Recognition only: learners who reproduce slang sound odd; meanings shift quickly
  [I]. Gender and plural are learnt per noun, not guessed from a final -a (`noun-gender-ha`); feed
  spellings often drop the hooks, so a plain spelling may be a different word (`implosives-b-d`,
  `ejectives-k-ts`); one-to-one glosses mislead where Hausa splits or merges a field [I].
- **Teach and prove:** recognition only.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: [I]; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `expressive-intonation`
*C1 · pronunciation*
- **Form:** surprise, irony, doubt, emphasis; expressive lengthening.
- **Use:** Intonation for surprise, irony, doubt and emphasis, and expressive lengthening [V-doc:
  map row].
- **Pitfalls:** All: transfer their own attitude contours (for example an English sarcastic rise)
  and miss expressive vowel lengthening [I].
- **Teach and prove:** identify attitude in clips. Minimal pairs: none as word pairs; taught by
  phrase and clip. Scoring: not scored. Full entry in `docs/curriculum/phonology/ha.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: [I]; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `fast-colloquial-speech-ha`
*C1 · pronunciation*
- **Form:** fast, overlapping speech in drama and talk radio.
- **Use:** Following fast, overlapping speech in dramas, comedy, talk radio and vlogs [V-doc: map
  row].
- **Pitfalls:** All: lose word boundaries in overlapping drama and talk-radio speech, especially
  where English and Hausa mix [I].
- **Teach and prove:** gist and detail questions at full speed. Minimal pairs: none as word pairs;
  taught by phrase and clip. Scoring: comprehension only. Full entry in
  `docs/curriculum/phonology/ha.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: [I]; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `debate-and-persuasion`
*C1 · phrasing*
- **Form:** Frame by label: argument connectors, hedges, rhetorical questions.
- **Use:** persuading and countering. Map scope: Persuading and countering at length.
- **Pitfalls:** Register boundary: respect for seniority. Building the frame word for word from the
  learner's language instead of the Hausa frame named in Form [I].
- **Teach and prove:** typed argument turns in a Talk/Text scene scored by a SceneJudge rubric
  (claim, counter, connector, register); feed: clip multiple-choice on a speaker's position.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `explaining-cultural-references`
*C1 · phrasing*
- **Form:** Frame by label: paraphrase, background.
- **Use:** explaining proverbs, songs, customs to outsiders. Map scope: Explaining proverbs, songs,
  religious and historical references and customs to outsiders.
- **Pitfalls:** Register boundary: respectful handling of religion. Building the frame word for word
  from the learner's language instead of the Hausa frame named in Form [I].
- **Teach and prove:** explain a proverb to a newcomer.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `idiomatic-fluency`
*C1 · phrasing*
- **Form:** Frame by label: attested idioms.
- **Use:** fluent conversation with idioms. Map scope: Fluent use of idioms and fixed expressions in
  conversation.
- **Pitfalls:** Register boundary: informal to neutral. Building the frame word for word from the
  learner's language instead of the Hausa frame named in Form [I].
- **Teach and prove:** SceneJudge criterion "an attested idiom used in a fitting slot" in a Text
  scene; feed: tap-card recall of idioms met in clips.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `irony-and-understatement`
*C1 · phrasing*
- **Form:** Frame by label: understatement, particles (*fa*, *dai*, from `discourse-particles-ha`,
  now a prerequisite).
- **Use:** indirect criticism. Map scope: Recognising and using irony, indirect criticism and
  understatement.
- **Pitfalls:** Register boundary: easily misread; recognition first. Building the frame word for
  word from the learner's language instead of the Hausa frame named in Form [I].
- **Teach and prove:** interpret clips (multiple-choice); recall by typing the softened version of a
  blunt line, scored by SceneJudge.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `steering-a-discussion`
*C1 · phrasing*
- **Form:** Frame by label: open questions, summaries.
- **Use:** guiding a group. Map scope: Guiding a group with open questions, summarising and weighing
  views.
- **Pitfalls:** Register boundary: seniority norms. Building the frame word for word from the
  learner's language instead of the Hausa frame named in Form [I].
- **Teach and prove:** facilitation task.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `storytelling-and-anecdote`
*C1 · phrasing*
- **Form:** Frame by label: opening and closing formulas (from PD collections, quoted not invented),
  completive narrative, *sai*.
- **Use:** *tatsuniya* and anecdotes. Map scope: Oral storytelling (tatsuniya) conventions and
  anecdotes.
- **Pitfalls:** Register boundary: oral art; audience participation. Building the frame word for
  word from the learner's language instead of the Hausa frame named in Form [I].
- **Teach and prove:** retell a PD tale.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; [I]; map example forms: *tatsuniya*
  [I]; interim notes block (9 Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `synthesis-of-sources`
*C1 · phrasing*
- **Form:** Frame by label: reported speech, connectors.
- **Use:** combining sources. Map scope: Combining long, complex sources into one account.
- **Pitfalls:** Register boundary: formal. Building the frame word for word from the learner's
  language instead of the Hausa frame named in Form [I].
- **Teach and prove:** synthesis writing.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `wordplay-and-humour`
*C1 · phrasing*
- **Form:** Frame by label: puns often depend on tone/length homographs
  (`tone-and-length-in-grammar`, now a prerequisite).
- **Use:** Kannywood comedy, conversation. Map scope: Puns, double meanings and comic registers in
  Kannywood comedy and conversation.
- **Pitfalls:** Register boundary: some humour is ethnic or religious; recognition only for those.
  Building the frame word for word from the learner's language instead of the Hausa frame named in
  Form [I].
- **Teach and prove:** explain a joke (multiple-choice on the double meaning); recall by choosing
  the word that makes the pun.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `written-cohesion`
*C1 · phrasing*
- **Form:** Frame by label: connectors, reference, paragraphing.
- **Use:** long written texts. Map scope: Linking long written text with connectors, reference and
  paragraphing.
- **Pitfalls:** Register boundary: formal. Building the frame word for word from the learner's
  language instead of the Hausa frame named in Form [I].
- **Teach and prove:** edit for cohesion.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `register-switching`
*C1 · register*
- **Form:** Frame by label: lexical and mixing choices.
- **Use:** formal, everyday and mixed Hausa. Map scope: Moving between formal, everyday and mixed
  Hausa as the situation changes.
- **Pitfalls:** Register boundary: situation-led. Choosing the wrong level of formality or the wrong
  formula for the person and occasion [I].
- **Teach and prove:** same message in two registers.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; [I]; interim notes block (9 Dec
  2026), reviewed in `reviews/ha.md` [V-doc].

### `online-tone-and-register`
*C1 · register*
- **Form:** Frame by label: spelling choices, formality.
- **Use:** platforms and audiences. Map scope: Adapting tone and register to online audiences and
  platforms.
- **Pitfalls:** Register boundary: platform norms. Choosing the wrong level of formality or the
  wrong formula for the person and occasion [I].
- **Teach and prove:** adapt a post.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `strong-language-awareness`
*C1 · register*
- **Form:** Frame by label: recognition only; strength scale.
- **Use:** insults, curses, taboo. Map scope: Recognising insults, curses and taboo words, how
  strong they are, and why learners should not use them; recognition only.
- **Pitfalls:** Register boundary: learners told not to use. Choosing the wrong level of formality
  or the wrong formula for the person and occasion [I].
- **Teach and prove:** recognition only; no list shown out of context.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; [I]; interim notes block (9 Dec
  2026), reviewed in `reviews/ha.md` [V-doc].

### `literary-and-journalistic-register`
*C1 · register*
- **Form:** Frame by label: genre markers.
- **Use:** novels, market literature (*littattafan soyayya*, verify term), editorials, broadcast
  news. Map scope: The registers of the novel, the market-literature romance, the editorial and
  broadcast news.
- **Pitfalls:** Register boundary: formal written. Choosing the wrong level of formality or the
  wrong formula for the person and occasion [I].
- **Teach and prove:** genre identification.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; [I]; interim notes block (9 Dec
  2026), reviewed in `reviews/ha.md` [V-doc].

### `religious-register-recognition-ha`
*C1 · register*
- **Form:** Frame by label: quoted Arabic, formal Hausa.
- **Use:** sermons, tafsir, religious programmes. Map scope: Recognising the register of sermons,
  tafsir, religious programmes and quoted Arabic, treated with respect; recognition only.
- **Pitfalls:** Register boundary: recognition only; respectful. Choosing the wrong level of
  formality or the wrong formula for the person and occasion [I].
- **Teach and prove:** gist of a religious programme segment.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: [I]; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

## C2

### `praise-epithet-and-verse-recognition`
*C2 · grammar*
- **Form:** praise epithets, verse word order and forms [V-doc: map].
- **Use:** recognition and analysis only.
- **Pitfalls:** literal reading of epithets.
- **Teach and prove:** recognition only (FE-21 exemption requested in the map).
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: [I]; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `ajami-and-older-texts-recognition`
*C2 · grammar*
- **Form:** Ajami as history; older Boko spellings, archaic forms [V-doc: map].
- **Use:** recognition only; Ajami script not taught.
- **Pitfalls:** reading old spellings with modern values.
- **Teach and prove:** recognition only; Rattray 1913 has Ajami and romanised text [V-doc: content
  sources §9].
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: Wiki [V, secondary]; interim notes block (9
  Dec 2026), reviewed in `reviews/ha.md` [V-doc].

### `fine-aspect-mood-choice-ha`
*C2 · grammar*
- **Form:** all TAM sets, focus, the potential (produced here; recognised from B1) and the
  rhetorical aspect (recognition) [I].
- **Use:** exact stance and emphasis.
- **Pitfalls:** near-native slips under pressure.
- **Teach and prove:** contrast sets in nuanced contexts; typed production of the potential in an
  assurance or proverb slot; production under time pressure in Text scenes.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: [I]; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `connotation-and-nuance`
*C2 · vocabulary*
- **Form:** social meaning of near-synonyms and loans. Frequency band: C2. Each entry carries:
  connotation notes.
- **Use:** Connotation and social meaning of near-synonyms and loans [V-doc: map row].
- **Pitfalls:** Gender and plural are learnt per noun, not guessed from a final -a
  (`noun-gender-ha`); feed spellings often drop the hooks, so a plain spelling may be a different
  word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead where Hausa splits or merges
  a field [I].
- **Teach and prove:** connotation judgements.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `rare-and-literary-lexicon`
*C2 · vocabulary*
- **Form:** literary, archaic, courtly, poetic vocabulary. Frequency band: ranks 7,001–10,000+ and
  PD texts. Each entry carries: source, register.
- **Use:** Literary, archaic, courtly and poetic vocabulary [V-doc: map row].
- **Pitfalls:** Gender and plural are learnt per noun, not guessed from a final -a
  (`noun-gender-ha`); feed spellings often drop the hooks, so a plain spelling may be a different
  word (`implosives-b-d`, `ejectives-k-ts`); one-to-one glosses mislead where Hausa splits or merges
  a field [I].
- **Teach and prove:** reading PD texts.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `prosody-for-precision`
*C2 · pronunciation*
- **Form:** pitch, length, timing for fine meaning.
- **Use:** Using pitch, length and timing so finer points of meaning are clear [V-doc: map row].
- **Pitfalls:** All: flatten pitch and timing distinctions under pressure; tone errors become
  meaning errors [I].
- **Teach and prove:** contrastive readings. Minimal pairs: none as word pairs; taught by phrase and
  clip. Scoring: not scored. Full entry in `docs/curriculum/phonology/ha.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `regional-accents`
*C2 · pronunciation*
- **Form:** Kano, Sokoto, Katsina, Zaria, Bauchi, Niger, Ghana zongo, L2.
- **Use:** Following Kano, Sokoto, Katsina, Zaria, Bauchi, Niger and Ghanaian zongo Hausa, and
  second-language Hausa; recognition only [V-doc: map row].
- **Pitfalls:** All: treat Sokoto, Katsina, Zaria, Bauchi, Niger, Ghana zongo or L2 accents as wrong
  rather than as varieties of one language [I].
- **Teach and prove:** comprehension across accents. Minimal pairs: none as word pairs; taught by
  phrase and clip. Scoring: recognition only. Full entry in `docs/curriculum/phonology/ha.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; [I]; interim notes block (9 Dec
  2026), reviewed in `reviews/ha.md` [V-doc].

### `allusion-and-wordplay`
*C2 · phrasing*
- **Form:** Frame by label: attested sources only.
- **Use:** allusions to proverbs and songs. Map scope: Allusions to proverbs, songs and sayings, and
  wordplay.
- **Pitfalls:** Register boundary: cultural depth. Building the frame word for word from the
  learner's language instead of the Hausa frame named in Form [I].
- **Teach and prove:** explain an allusion.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `building-consensus`
*C2 · phrasing*
- **Form:** Frame by label: summarising, proposing, conceding.
- **Use:** complex group decisions. Map scope: Guiding discussion of complex topics towards
  agreement.
- **Pitfalls:** Register boundary: seniority norms. Building the frame word for word from the
  learner's language instead of the Hausa frame named in Form [I].
- **Teach and prove:** multi-party Text scene; SceneJudge rubric scores summary, proposal and
  concession turns; feed: clip multiple-choice on what was agreed.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `explaining-how-a-text-works`
*C2 · phrasing*
- **Form:** Frame by label: analytical vocabulary.
- **Use:** slant, register, irony of a text. Map scope: Explaining a text's slant, register,
  understatement and irony.
- **Pitfalls:** Register boundary: formal. Building the frame word for word from the learner's
  language instead of the Hausa frame named in Form [I].
- **Teach and prove:** analyse a news piece.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `fine-modification`
*C2 · phrasing*
- **Form:** Frame by label: intensifiers, ideophones, hedges.
- **Use:** precise degree and qualification. Map scope: Precise degree and qualification.
- **Pitfalls:** Register boundary: all. Building the frame word for word from the learner's language
  instead of the Hausa frame named in Form [I].
- **Teach and prove:** precision rewrites.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `genre-conventions`
*C2 · phrasing*
- **Form:** Frame by label: genre markers.
- **Use:** reviews, reports, speeches, sermons, lyrics. Map scope: Conventions of reviews, reports,
  speeches, sermons and song lyrics.
- **Pitfalls:** Register boundary: genre-specific. Building the frame word for word from the
  learner's language instead of the Hausa frame named in Form [I].
- **Teach and prove:** typed short text in a named genre scored by a SceneJudge rubric (genre
  markers present); feed: clip multiple-choice on the genre.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; [I]; interim notes block (9 Dec
  2026), reviewed in `reviews/ha.md` [V-doc].

### `managing-online-friction`
*C2 · phrasing*
- **Form:** Frame by label: hedges, apologies, religious formulas where natural.
- **Use:** calming conflict online. Map scope: Anticipating and calming misunderstandings and
  emotional reactions online.
- **Pitfalls:** Register boundary: face-saving. Building the frame word for word from the learner's
  language instead of the Hausa frame named in Form [I].
- **Teach and prove:** de-escalation task.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `self-repair-and-restructuring`
*C2 · phrasing*
- **Form:** Frame by label: *wato*, paraphrase.
- **Use:** restructuring around a difficulty. Map scope: Restructuring around a difficulty so
  smoothly others hardly notice.
- **Pitfalls:** Register boundary: all. Building the frame word for word from the learner's language
  instead of the Hausa frame named in Form [I].
- **Teach and prove:** SceneJudge criterion "a repair or paraphrase that keeps the meaning" in a
  Text scene; feed: clip multiple-choice on what a speaker's repair changed.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `social-meaning-of-variation`
*C2 · register*
- **Form:** Frame by label: variation awareness.
- **Use:** what accents, mixing, Arabic-heavy speech and slang signal. Map scope: What Kano or
  western speech, English mixing, Arabic-heavy speech and youth slang say about a speaker.
- **Pitfalls:** Register boundary: no stereotyping in content. Choosing the wrong level of formality
  or the wrong formula for the person and occasion [I].
- **Teach and prove:** clip multiple-choice on what a variety or mix signals in context; typed
  register choice for a stated audience, scored by SceneJudge.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: [I]; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

### `institutional-and-diplomatic-register`
*C2 · register*
- **Form:** Frame by label: formal impersonal, Arabic and English legal terms.
- **Use:** legislative, legal, diplomatic Hausa. Map scope: Legislative, legal and diplomatic Hausa.
- **Pitfalls:** Register boundary: formal. Choosing the wrong level of formality or the wrong
  formula for the person and occasion [I].
- **Teach and prove:** read official texts.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; [I]; interim notes block (9 Dec
  2026), reviewed in `reviews/ha.md` [V-doc].

### `cross-cultural-mediation`
*C2 · register*
- **Form:** Frame by label: explanation, reframing.
- **Use:** Hausa and non-Hausa Nigerians, Nigeria and Niger, Muslim and Christian speakers. Map
  scope: Mediating between communities: Hausa and non-Hausa Nigerians, Nigeria and Niger, Muslim and
  Christian Hausa speakers, and the learner's own.
- **Pitfalls:** Register boundary: respect and neutrality. Choosing the wrong level of formality or
  the wrong formula for the person and occasion [I].
- **Teach and prove:** mediation task.
- **Sources:** Map row [V-doc: `docs/curriculum/ha.md`]: CEFR; interim notes block (9 Dec 2026),
  reviewed in `reviews/ha.md` [V-doc].

---

## Open questions and owner decisions

Carried from the interim §5; each is an owner row in `reviews/ha.md` and a judgement call in the
map.
1. **Primary frequency source** (`frequency/ha.md`): FLEURS is the standard-clearing primary
   after the migration; FineWeb-2 (ODC-By 1.0) needs the owner's decision before it ranks past
   the FLEURS core; the pool switch-over size (proposed ≥ 1.5M words) and the news filter
   threshold (≥ 20 per million) are *(judgement)*.
2. **Counsel:** ODC-By §4.2a for a bundled rank table and per-clip payloads; the Common Crawl
   terms for counts-only commercial use; the Common Voice licence at Mozilla Data Collective.
3. **Verified marked lexicon for the sound line:** only ~236 of the top 1,000 FLEURS forms have
   Wiktionary tone/length marks [V-doc: map, counted 8 Dec 2026]. No native speaker is available;
   the paid-linguist option is an owner decision. Until then, forms without a verified source get
   audio only.
4. **Unverified grammar claims flagged (verify):** polar tone of *ne*/*ce*; the allative frame
   (*za* + short object-type pronoun); the potential set's forms and falling tone; the habitual's
   frequency; the completive/subjunctive tone-length distinction; the general/relative completive
   length pairs; the negative continuous set and negative "have" (no final *ba*); the two
   possessive suffix series; geminates; participle patterns; question intonation; the f/h
   dialect direction; the hook minimal pairs. Each needs Newman (2000) or Jaggar (2001) read at
   the page before content is written on it.
5. **Sound-line fading (S3):** switch-off from B1 is in the map; automatic fading (hidden by
   default from B2) is open *(judgement)*.
6. **Joking relationships** (*abokin wasa*): a register concept at B2, or a culture note in
   `kunya-and-indirectness`? Not added.
7. **`typing-hooked-letters-ha` category:** grammar, as `el.md` files `script-typing-greek`
   *(judgement)*; neither reviewer objected.
8. **Curriculum index:** `docs/curriculum/README.md` still shows ha at 197 (51/40/35/30/24/17);
   it should read 210 (53/47/38/31/24/17). Out of scope for this session.
9. **FE-21 recognition-only exemption:** three grammar concepts need it
   (`praise-epithet-and-verse-recognition`, `ajami-and-older-texts-recognition`,
   `potential-aspect-ha`), and `ConceptTaxonomy.recognitionOnlyIds` must list all 14 ids of the
   map's grading note 1 when Hausa is wired.

## Sources

**Read 9 December 2026 [V]:** the Wikipedia article "Hausa language" (phonology and morphology
sections, https://en.wikipedia.org/wiki/Hausa_language, [V, secondary]); the FineWeb-2 dataset
card, ODC-By 1.0, Common Crawl terms, FLEURS card, MasakhaPOS README, Common Voice card and the
kaikki.org Hausa index (details in `frequency/ha.md`).

**[V computed] 9 December 2026:** FineWeb-2 `hau_Latn` test-split counts (tokens, types,
coverage, hooks, apostrophes, word division); `python3 docs/curriculum/validate.py
docs/curriculum/ha.md` (OK, 210 concepts).

**Okiri documents [V-doc]:** `docs/curriculum/ha.md` (the map, its contrast notes and grading
notes); `docs/curriculum/can-do.md`; `docs/languages/STANDARD.md`; `docs/curriculum/notes/README.md`
(interim format); `docs/languages/ha.md` (readiness brief); `ios/Okiri/Services/MasteryRule.swift`;
`docs/curriculum/el.md` (`script-typing-greek` precedent).

**From knowledge, not checked today [I]:** Newman, P. (2000) *The Hausa Language: An
Encyclopedic Reference Grammar*, Yale UP; Jaggar, P. J. (2001) *Hausa*, John Benjamins; Cowan,
J. R. and Schuh, R. G. (1976) *Spoken Hausa*; Newman, P. (2007) *A Hausa-English Dictionary*,
Yale UP; Parsons' verb-grade numbering as summarised in those grammars.
