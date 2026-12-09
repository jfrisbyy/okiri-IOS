# Amharic (am): grammar and usage notes

```gate
language: am
concepts: 219
written_by: Claude, session 8 (languages B), interim notes 9 Dec 2026; migrated to docs/languages/STANDARD.md §2.2 on 2026-12-09
```

**Status.** One entry per concept of `docs/curriculum/am.md`, in map order (the implementation
list), grouped by level, in the five fields of `docs/languages/STANDARD.md` §2.2. Written by
Claude for session 8 on 9 December 2026 in the interim format (`docs/curriculum/notes/README.md`),
reviewed by two independent AI reviewers and a resolver (`docs/curriculum/reviews/am.md`), and
migrated to the standard the same day. **AI only:** no native speaker or Amharic linguist has
reviewed the map or these notes, and none is assumed or promised.

**Where the interim sections went (migration, 9 Dec 2026).**
- §1 completeness check → the map's `## Completeness checklist` (the ```` ```coverage ```` block,
  with the interim table kept beneath it).
- §2 per-concept notes → this file. The interim fields were carried over without loss:
  - grammar: Form → **Form**, Meaning and use → **Use**, Typical errors → **Pitfalls**, Teach and
    test → **Teach and prove**;
  - vocabulary: Scope, Each entry carries and Frequency band → **Form** (the level's rank band
    from `frequency/am.md` where the block named none); the map row's description → **Use**;
    Errors → **Pitfalls**;
  - pronunciation: Contrast → **Form**; the map row → **Use**; Scoring and the minimal pairs are
    kept inside **Teach and prove**, and the full entry is in `docs/curriculum/phonology/am.md`;
  - phrasing and register: Frame by label → **Form** (where a block had none, **Form** names the
    prerequisites whose frames it uses), Situation → **Use**, Register boundary and Typical errors
    → **Pitfalls**;
  - the "recognition only" lines are kept in **Teach and prove**;
  - **Sources** quotes the map row's source column and example forms with their tags.

  New in the migration (not seen by the reviewers; listed in `reviews/am.md`, "Post-review
  changes (migration)"): the **Pitfalls** of the vocabulary, pronunciation, phrasing and register
  entries that had no errors line, and of two grammar entries (`reciprocal-stems`,
  `by-doing-be-me`), drawn from the map's contrast notes where one exists and otherwise the
  author's [I]; the **Sources** field of every entry; and the whole entry for the new concept
  `confusable-verbs-am`.
- §3 pronunciation, tone and phoneme notes → `docs/curriculum/phonology/am.md`.
- §4 frequency vocabulary plan → `docs/curriculum/frequency/am.md` (the primary changed: FLEURS
  `am_et`, CC BY 4.0, replaces FineWeb-2, ODC-By 1.0, which is not in the standard's allowed set).
- §5 open questions → the end of this file and the owner rows of `reviews/am.md`.

**Variety taught (from the map):** Standard Amharic as spoken in Addis Ababa, the Amharic of
EBC, Fana, BBC, VOA and DW Amharic and of Addis-made films and YouTube, written in fidel (the
Ge'ez abugida). Homophone letters are accepted silently in both spellings; spoken forms (ይሄ
beside ይህ) are taught as real usage; the Ethiopian clock and calendar are taught at A1 beside
the international ones; English mixing is a recognised register, never required. Gojjam, Gondar,
Wollo and rural northern Shewa speech and Ge'ez liturgical forms are recognition only
[V-doc: `docs/curriculum/am.md`, "Dialect, orthography and the variety decision"].

**What was verified today (9 December 2026):**
- the WAXAL dataset card (`google/WaxalNLP`), its licence front matter and its ASR provider
  table, which gives Amharic (Digital Umuganda) as `CC-BY-SA-4.0` [V];
- the WAXAL `amh` ASR transcripts, all 25 labelled parquet files (train, validation, test),
  read column by column with HTTP range requests (audio not downloaded) and counted: 44,354
  utterances, 618 speakers, 1,186,929 Ethiopic word tokens [V computed];
- the FineWeb-2 dataset card (licence `odc-by`, "subject to CommonCrawl's Terms of Use") [V],
  the ODC-By 1.0 licence text (§4.2 and §4.3 read) [V], and the Common Crawl terms-of-use page
  (opened, introduction read) [V];
- the FineWeb-2 `amh_Ethi` test split (3,973 documents), downloaded and counted again with a spam
  filter (3,754 documents kept, 1,518,621 Ethiopic word tokens) [V computed];
- the wordfreq README (its language table has no Amharic) [V]; the FrequencyWords README
  ("CC-by-sa-4.0 for content", MIT for code) [V], with no `am` file at `content/2018/am/` (HTTP
  404) [V];
- **not verified:** the Leipzig Corpora Collection (the Amharic download page returned an
  anti-bot challenge, not circumvented) and the HornMorpho licence file (GitHub refused the
  request from this session; the GPL-3.0 reading is [V-doc: `docs/languages/am.md` S17]).
- **added in the migration (9 December 2026):** the FLEURS `am_et` transcripts (CC BY 4.0,
  commit `70bb2e84b976b7e960aa89f1c648e09c59f894dd`), downloaded and counted: 1,922 sentences,
  31,914 Ethiopic word tokens [V computed]; the CC BY 4.0 legal code and ODC-By 1.0 §3.1 re-read
  [V]; the Wikipedia *Amharic* "Phonology" section re-read for `phonology/am.md` [V, secondary].

**Evidence tags.** As `STANDARD.md`: [V] verified on the date given against a named source;
[V-doc] from a named Okiri document; [V-att] a form attested in a named corpus; [V computed]
counted by script; [I] the author's or a reviewer's knowledge, unverified. The map's own tags are
quoted as: [M-att] → [V-att: FineWeb-2 `amh_Ethi` sample, via map] (the string occurs in the
FineWeb-2 test split; gloss and analysis still [I]); [M] → [V computed, via map]; "[V computed:
FW2]" means the written form occurs in the spam-filtered FineWeb-2 sample counted on 9 Dec 2026.
Grammar is [I] from memory of Leslau 1995 and 2000 and Appleyard 1995. Amharic forms here are
morphemes, affixes, function words and single citation forms used as labels; there are **no
example sentences** (`can-do.md` §3).

**Order:** level, then category (grammar, vocabulary, pronunciation, phrasing, register), then map
order.

**Default mastery evidence** (resolver pass, following
`ios/Okiri/Services/MasteryRule.swift` [V-doc]), unless a block says otherwise:
- **Every concept:** the engine's estimate at the earn line, correct answers on **at least two
  different days**, and both a **recognition** answer (choose, match, listen-and-choose) and a
  **recall** answer (typed or arranged; dictation counts as recall for sound concepts).
- **Grammar:** also one **productive use**: a typed answer in a fresh context, or a correct use in
  a Talk/Text scene judged by `SceneJudge`. Spoken repeats and "say it" items are practice only;
  they prove nothing.
- **Recognition-only concepts** (the map's list of 11, "Proving content and grading notes" item 1)
  are mastered on recognition alone, on two days.
- **Feed path:** the For You feed books evidence through the same recorder. Recognition comes from
  choose-the-form, listen-and-choose and match cards; recall from typed fill-blank and dictation
  cards; productive use for grammar from a single-turn typed item. Blocks whose productive
  evidence needs several turns (marked **Talk scene**) are routed by the planner to a short Talk
  scene for feed-only learners.
- **"Rated" criteria** at B2–C2 are graded by the frontier model with a second-model cross-check
  against the observable criteria named in the block. Amharic grader quality is unvalidated
  (`docs/languages/am.md` §5; item 13 of "Open questions and owner decisions" below), so these criteria are checklists, not impressions.
- **"Mastery is …"** lines in the blocks below name the content of the evidence; the two-day,
  recognition-plus-recall frame above always applies.
Native-language contrast notes are in the map's "Contrast notes per native language"; only the
errors that change the teaching are repeated here. Fidel forms are labels; all glosses are [I].

---

## A1

### `sov-word-order-am`
*A1 · grammar*
- **Form:** subject, object, verb; modifiers (adjectives, possessors, relatives) before the noun; the verb or copula last; postposed frames (ላይ, ውስጥ).
- **Use:** the verb-final frame every later concept fills; subjects are dropped whenever the verb shows the person.
- **Pitfalls:** en, es, pt-BR, fr, zh-Hans: verb in second position, adjective after the noun (es, pt-BR, fr). hi: transfers well (positive).
- **Teach and prove:** word-tile ordering with known words from the first lesson; test by reordering tiles and by spotting the misplaced verb; mastery is a self-built three-tile clause.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: WP [V, secondary]; Leslau 2000 [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `personal-pronouns-am`
*A1 · grammar*
- **Form:** እኔ, አንተ, አንቺ, እሱ, እሷ, እኛ, እናንተ, እነሱ, polite እርስዎ and እሳቸው [V-doc: map, M-att].
- **Use:** used for emphasis, contrast and short answers; otherwise dropped because the verb carries person. Spoken variants (እሱ/እርሱ, እሷ/እርሷ) are accepted [I].
- **Pitfalls:** en, fr: one "you" for man and woman; zh-Hans, en: over-using pronouns where Amharic drops them.
- **Teach and prove:** picture-addressee cards (man, woman, group, elder); test by choosing the pronoun for a pictured addressee; mastery is choosing አንተ/አንቺ/እርስዎ correctly in a free reply.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: እኔ, አንተ, አንቺ, እሱ, እሷ, እኛ, እናንተ, እነሱ, እርስዎ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `copula-new`
*A1 · grammar*
- **Form:** ነኝ, ነህ, ነሽ, ነው, ናት, ነን, ናችሁ, ናቸው, polite ነዎት; negative አይደለም and its person forms [V-doc: map].
- **Use:** identity and description (X is a teacher, X is big); never location or existence, which take አለ.
- **Pitfalls:** en, es, pt-BR, fr: using ነው for "is in the house" (needs አለ); es and pt-BR map ser/estar wrongly onto ነው/አለ. Gender: ነህ to a woman.
- **Teach and prove:** contrast card ነው against አለ from the first week; test by gap-fill choosing ነው or አለ, then the right person ending; mastery is a correct self-description.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: ነኝ, ነህ, ነሽ, ነው, ናቸው, አይደለም [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `existential-alle`
*A1 · grammar*
- **Form:** አለ (there is, is located) with person forms (አለሁ, አለህ, አለሽ…), negative የለም [V-doc: map].
- **Use:** existence and location; "how are you" answers use it; distinct from the copula.
- **Pitfalls:** confusion with ነው (all native languages); missing the irregular negative የለም (learners build *አይለም-type forms) [I].
- **Teach and prove:** "where is" and "is there" tasks in the shop and the house; test by asking for and answering location; mastery is a correct negative existential in a transaction.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: አለ, የለም [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `possession-alle`
*A1 · grammar*
- **Form:** አለ with an object suffix (አለኝ, አለህ, አለሽ, አለው, አላት…), negative የለኝም [V-doc: map].
- **Use:** "have" is "there is to me"; the possessed thing is the grammatical subject, so agreement follows it (plural things take plural forms) [I].
- **Pitfalls:** en, es, fr, pt-BR: looking for a "have" verb; hi transfers the idea (मेरे पास). Agreement with the possessor instead of the thing.
- **Teach and prove:** chunk first (አለኝ, የለኝም), then the full paradigm; test with family and object cards; mastery is answering "do you have" both ways.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: አለኝ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; የለኝም [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `noun-gender-am`
*A1 · grammar*
- **Form:** masculine and feminine; feminine mostly by natural sex and for some nouns by convention (sun, country may be treated as feminine in speech) [I]; marked in the article, demonstrative and verb, not usually on the noun.
- **Use:** drives the definite suffix (-ኡ/-ዋ), this/that and verb agreement.
- **Pitfalls:** es, pt-BR, fr: transfer of their own noun genders; en, zh-Hans: ignore agreement.
- **Teach and prove:** teach through agreement with people and animals first; test by choosing ልጁ or ልጅቷ for a pictured boy or girl; mastery is consistent agreement in a short description.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: WP [V, secondary]; map example forms: ልጁ/ልጅቷ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `definite-article-suffix`
*A1 · grammar*
- **Form:** -ኡ / -ው (masculine), -ዋ / -ኢቱ / -ኢቷ (feminine), -ኦቹ (plural); no indefinite article, አንድ for "a certain" [V-doc: map].
- **Use:** marks known or mentioned things; on the first word of the noun phrase (often the adjective) [I].
- **Pitfalls:** fr, es, pt-BR, en: a separate article before the noun; zh-Hans, hi: leaving definiteness unmarked.
- **Teach and prove:** contrast cards (house / the house); test by suffix tiles on known nouns; mastery is the right suffix in a definite object phrase.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: WP [V, secondary]; map example forms: ቤቱ, ልጁ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `plural-och`
*A1 · grammar*
- **Form:** -ኦች (-ዎች after a vowel), definite -ኦቹ; plural often omitted after numbers and quantity words [V-doc: map].
- **Use:** regular plural for most nouns; Ge'ez broken plurals (B2) are learnt as words.
- **Pitfalls:** en, es, fr, pt-BR: adding the plural after a number every time (accepted but marked as less natural); spelling the vowel-final allomorph wrongly.
- **Teach and prove:** pictures one/many; test by forming the plural and by choosing whether to pluralise after a number; mastery is correct plural in a shopping list.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: WP [V, secondary]; map example forms: ልጆች, ቤቶች [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `object-marker-n`
*A1 · grammar*
- **Form:** -ን on definite, possessed and named objects; absent on indefinite objects [V-doc: map].
- **Use:** marks who or what is affected; allows freer order of object and subject.
- **Pitfalls:** en, zh-Hans, fr: never marking it; hi: marking indefinite objects by analogy with को [I].
- **Teach and prove:** pairs of definite and indefinite objects; test by adding or withholding -ን; mastery is correct marking in a request for a specific item.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: WP [V, secondary]; map example forms: ቡናውን [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `possessive-suffixes`
*A1 · grammar*
- **Form:** -ኤ (my), -ህ (your m), -ሽ (your f), -ዎ (your, polite), -ኡ (his), -ዋ (her), -አችን (our), -አችሁ (your pl), -አቸው (their, and polite his/her); the emphatic የእኔ [V-doc: map, partly I].
- **Use:** my name, my house, his mother; gendered "your" from the first lesson.
- **Pitfalls:** en, fr, es: a separate possessive word; wrong gender on "your"; -አችሁ for polite "your" instead of -ዎ.
- **Teach and prove:** name and family cards; test by suffixing known nouns for pictured owners; mastery is a correct "my name is" frame and one gendered "your".
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: ቤቴ, ስሙ, ስሟ, የእኔ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `genitive-ye`
*A1 · grammar*
- **Form:** የ- on the possessor, possessor first (የ + possessor + possessed) [V-doc: map].
- **Use:** of-phrases, names of places, organisations and programmes (EBC titles).
- **Pitfalls:** en, es, fr, pt-BR: possessed-first order; dropping የ- when the possessor is a name.
- **Teach and prove:** read real signs and channel names first (recognition), then build of-phrases with tiles; mastery is a produced of-phrase in a description.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: የኢትዮጵያ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `prepositions-and-postpositions-am`
*A1 · grammar*
- **Form:** prefixed በ-, ለ-, ከ-; separate ወደ, ስለ; frames with ላይ, ውስጥ, አጠገብ, ስር around the noun (በ … ላይ, በ … ውስጥ); the comitative ከ- … ጋር (with); also እንደ- (like) as a label [V-doc: map; frames and ጋር I].
- **Use:** location, direction, source, beneficiary, company (with my friend).
- **Pitfalls:** all: leaving out the prefix of a frame; en, fr: preposition only before the noun; hi: positive transfer for postpositions.
- **Teach and prove:** picture-location tasks; test by choosing frame halves; mastery is a typed location with a frame and one ከ- … ጋር.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: በ, ለ, ከ, ወደ, ላይ, ውስጥ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; ጋር [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `demonstratives-am`
*A1 · grammar*
- **Form:** ይህ/ይሄ (this m), ይቺ/ይህች (this f), እነዚህ (these), ያ (that m), ያቺ (that f), እነዚያ (those) [V-doc: map].
- **Use:** pointing in shops and markets; spoken ይሄ is everyday, written ይህ is the norm in text (FW2: ይህ 4,448, ይሄ 290) [V computed: FW2].
- **Pitfalls:** gender mismatch with the noun; learners rejecting ይሄ as a mistake.
- **Teach and prove:** pointing tasks with gendered nouns; accept both written and spoken forms; mastery is the right gender in a request.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: ይህ/ይሄ, ይቺ, እነዚህ, ያ, ያቺ, እነዚያ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `adjectives-before-noun`
*A1 · grammar*
- **Form:** adjective + noun; the definite suffix goes on the adjective in a definite phrase; some adjectives have feminine and reduplicated plural forms (ትልልቅ) [I].
- **Use:** describing people, things and prices.
- **Pitfalls:** es, pt-BR, fr: adjective after the noun; definite suffix put on the noun instead of the adjective.
- **Teach and prove:** describe-the-picture tasks; test by tile order and suffix placement; mastery is a definite adjective phrase.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: ትልቅ ቤት [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `present-future-imperfective`
*A1 · grammar*
- **Form:** person prefixes (እ-, ት-, ይ-, እን-) and suffixes, with the auxiliary ending in affirmative main clauses: -ኣል with he (ይሄዳል), -ኣለሁ with I (እሄዳለሁ), -ኣለ- before the other person endings [V-doc: map; analysis I].
- **Use:** habits, now, and the future; context or time words separate them.
- **Pitfalls:** en, es, fr: looking for a separate future; dropping the -ኣል ending; gender errors in "you".
- **Teach and prove:** chunk the frequent verbs first (go, come, want), then the paradigm by person; test by conjugation tiles and by time-word contexts; mastery is a typed daily-routine reply.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: WP [V, secondary]; Leslau 2000 [I]; map example forms: ይሄዳል, እሄዳለሁ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `simple-past-perfective`
*A1 · grammar*
- **Form:** stem with person suffixes (-ሁ, -ህ, -ሽ, zero, -ች, -ን, -ችሁ, -ኡ) [I].
- **Use:** completed events in stories and replies; news prefers the present perfect (A2).
- **Pitfalls:** confusing the 2sg masculine and 1sg endings by ear; gender in "you".
- **Teach and prove:** yesterday tasks; test by choosing endings for pictured persons; mastery is narrating two past actions.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: ሄደ, መጣ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `gender-in-verbs-and-address`
*A1 · grammar*
- **Form:** masculine against feminine endings for "you" and "he/she" in verbs, pronouns, possessives and imperatives (ነህ/ነሽ, እባክህ/እባክሽ) [V-doc: map].
- **Use:** every address to one person shows gender; Okiri sets the addressee's gender in every item.
- **Pitfalls:** en, zh-Hans, es, fr, pt-BR, hi: masculine for everyone; heritage learners may be strong here.
- **Teach and prove:** paired cards (same task, man and woman addressee); test by switching addressee; mastery is correct gender across three different constructions.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: ነህ/ነሽ, እባክህ/እባክሽ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `negation-al-m`
*A1 · grammar*
- **Form:** circumfix አል- … -ም (past), አይ- … -ም (present-future, with the -ኣል ending dropped), but **አል- … -ም in the present-future 1st singular** (አይ- + እ- → አል-: አልሄድም "I don't go", አላውቅም "I don't know"); አት- … in the negative imperative [V-doc: map; 1sg I].
- **Use:** negating verbs; the copula and existential have their own negatives.
- **Pitfalls:** all: forgetting the final -ም; keeping -ኣል in the negative; using አይ- with I (አይ- + እ-); confusing አልሄድም (I don't go, sixth order) with አልሄደም (he didn't go, first order); confusing the negative -ም with "also" -ም (B1).
- **Teach and prove:** affirmative/negative pairs; the 1sg present against 3sg past as a minimal-pair item (sixth against first order of the last letter); mastery is a correct typed negative in each tense, including the 1sg present.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: WP [V, secondary]; Leslau 2000 [I]; map example forms: አልሄደም, አይሄድም [V-att: FineWeb-2 `amh_Ethi` sample, via map]; አልሄድም (1sg present) [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `imperatives-am`
*A1 · grammar*
- **Form:** to a man, a woman, a group and the polite form (ሂድ, ሂጂ, ሂዱ, ይሂዱ); negative with አት- [V-doc: map].
- **Use:** instructions, directions, invitations (come, sit, eat); polite form to strangers.
- **Pitfalls:** feminine palatalisation missed (ሂድ → ሂጂ); plain imperative to elders.
- **Teach and prove:** four-addressee drill; test by addressee switch; mastery is a polite imperative in a role play.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: ሂድ, ሂጂ, ሂዱ, ይሂዱ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; አትሂድ [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `question-words-am`
*A1 · grammar*
- **Form:** ምን, ማን, የት, መቼ, ለምን, እንዴት, ስንት, የትኛው [V-doc: map].
- **Use:** usually before the verb, not first in the clause; often with the copula (ምንድን ነው) [I].
- **Pitfalls:** en, fr, es, pt-BR: question word fronted; ስንት used for "how much money" is fine, learners may look for another word.
- **Teach and prove:** information-gap tasks; test by placing the question word; mastery is asking price, place and time in one exchange.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: ምን, ማን, የት, መቼ, ለምን, እንዴት, ስንት [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `infinitive-me`
*A1 · grammar*
- **Form:** መ- + stem (መሄድ, መብላት), with -ት in some verb types [I].
- **Use:** after want, can, must; as a noun (going, eating); the dictionary convention is the 3sg past, not the infinitive.
- **Pitfalls:** using a finite verb after "want"; expecting the infinitive as the lemma.
- **Teach and prove:** chunk with want and can first; test by forming infinitives of known verbs; mastery is using one after ፈለገ.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: መሄድ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `want-and-can`
*A1 · grammar*
- **Form:** infinitive + ፈለገ (want), infinitive + ቻለ (can) in their person forms (labels) [V-doc: map].
- **Use:** basic desire and ability; wanting someone else to act uses እንዲ- (A2); wanting to become uses መሆን (`past-copula-neber`).
- **Pitfalls:** es, fr, pt-BR, en: verb order (modal first); finite verb instead of infinitive.
- **Teach and prove:** preference and ability questions; test by order and form; mastery is a typed free answer with each.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: infinitive + ፈለገ, infinitive + ቻለ (labels); እችላለሁ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `and-ena-na`
*A1 · grammar*
- **Form:** እና between words; suffix -ና on the first item; -ም for "also" and in lists [V-doc: map].
- **Use:** joining nouns and short phrases; clauses are usually joined by converbs (A2), not እና [I].
- **Pitfalls:** en, es, fr: እና between every clause; missing -ም "also".
- **Teach and prove:** list-building tasks; test by joining two items both ways; mastery is a two-item list in a shop order.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: እና [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `yes-no-questions-and-tags-am`
*A1 · grammar* *(added 9 Dec 2026)*
- **Form:** statement order with question melody; the sentence-final particle ወይ; the tag አይደል (isn't it); answers አዎ (yes) and አይ / አይደለም (no) [V computed: FW2 ወይ 209, አይደል 44, አይደለም 1,477; አዎ I].
- **Use:** everyday yes/no questions; ወይ adds a checking tone, አይደል seeks agreement [I]. Answers to negative questions follow the truth of the statement [I] (verify).
- **Pitfalls:** en, fr: inverting order or adding a question word; es, pt-BR: transfer melody fine. Over-using ወይ in formal speech [I].
- **Teach and prove:** listen-and-mark question or statement (with `question-intonation`), then produce a tag; mastery is asking and answering one yes/no question each way.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: ወይ, አይደል, አይደለም [V computed: FineWeb-2 sample, 9 Dec 2026]; አዎ [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `everyday-vocab`
*A1 · vocabulary*
- **Form:** Scope: core people, things, places and time nouns and the function-heavy top of the frequency list (ሰው, ነገር, ቤት, ጊዜ [V-doc: map]); about 300 lemmas inside the A1 band. Each entry carries: fidel, learner romanisation with gemination, gender for nouns, the plural if irregular, the homophone variants accepted (ሥ/ስ), audio. Frequency band: ranks 1–1,000 of `frequency/am.md`, function words pinned.
- **Use:** Core high-frequency words for people, things and daily life, from the spoken frequency list [V-doc: map row].
- **Pitfalls:** Function words and clitics (የ-, በ-, -ን, -ም) are attached to words, so learners miss known words inside longer forms [I]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** picture and audio recognition, then recall in fidel tiles; mastery is recall plus one use in a sentence-building task.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Frequency list [V computed: FineWeb-2 sample or Unicode, via map]; map example forms: ሰው, ነገር, ቤት, ጊዜ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `numbers-time`
*A1 · vocabulary*
- **Form:** Scope: 0 to a million, prices in birr and santim, the everyday Ethiopian clock (hour words, morning, evening) [V-doc: map]. Each entry carries: fidel and Western digits, both spellings where homophones apply (ሦስት/ሶስት), audio at normal speed. Frequency band: lemma ranks 1–1,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Numbers to a million, prices in birr and santim, and telling the time in the everyday Ethiopian clock [V-doc: map row].
- **Pitfalls:** en, es, fr: forgetting the six-hour offset of the Ethiopian clock; mixing ሰዓት (hour) with time of day [I]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** listening to prices and times, then typing digits; mastery is a correct price and time chosen from audio (recognition) and a price typed from audio (recall), on two days.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: አንድ, ሁለት, ሦስት/ሶስት, መቶ, ሺህ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `ethiopian-time-and-calendar`
*A1 · vocabulary*
- **Form:** Scope: hours counted from about 6 a.m.: 7 a.m. is 1 o'clock (ከጠዋቱ 1 ሰዓት as a label), 12 noon is 6 o'clock, 6 p.m. is 12 o'clock (add or subtract six hours); 13 months; the Ethiopian year about seven to eight years behind the Gregorian; ዓ.ም in dates [V-doc: map, V-att EBC titles; hour mapping I]. Each entry carries: both systems side by side; Okiri never marks either as wrong. Frequency band: lemma ranks 1–1,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Hours counted from about six in the morning (7 a.m. is 1 o'clock), the thirteen months, the year about seven or eight years behind the Gregorian one; at A1, reading the clock and recognising an Ethiopian date, with full date conversion practised at A2 in `invitations-and-arrangements` [V-doc: map row].
- **Pitfalls:** all native languages: converting the wrong way; reading a 7 o'clock bulletin as 7 a.m. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** at A1, reading an Ethiopian clock time (typed as an international time) and recognising a ዓ.ም date; mastery is those two on two days. Full date conversion (months, Pagume, the September new year) is practised and proved at A2 in `invitations-and-arrangements` (resolver pass, review B9).
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: EBC YouTube titles, 8 Dec 2026 [V]; map example forms: የቀን 7 ሰዓት; ኅዳር 29/2019 ዓ.ም [V-att: EBC titles]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `family-vocab`
*A1 · vocabulary*
- **Form:** Scope: parents, siblings, children, grandparents, uncles and aunts, in-laws; kin terms used for address belong to `titles-and-address-terms`. Each entry carries: gender, possessive forms (my mother), romanisation, audio. Frequency band: lemma ranks 1–1,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Family words and the habit of naming people by their relation [V-doc: map row].
- **Pitfalls:** አጎት (uncle) and አክስት (aunt) cover both sides of the family, as in English; the side is said by a descriptive phrase (mother's brother) when needed; hi and zh-Hans learners look for separate maternal and paternal terms [I] (verify). Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** family-tree cards; mastery is describing one's own family with possessives.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); map example forms: እናት, አባት, ወንድም, እህት, ልጅ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `food-drink-vocab`
*A1 · vocabulary*
- **Form:** Scope: injera and wot dishes, coffee and the coffee ceremony words, fasting food, drinks, ordering words (ቡና, ሻይ, ዳቦ attested in FW2 [V computed]). Each entry carries: fidel, romanisation, a photo; fasting or non-fasting tag for dishes [I]. Frequency band: lemma ranks 1–1,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Injera and stews, coffee, tea, bread, fasting and non-fasting food [V-doc: map row].
- **Pitfalls:** literal translations of Western dish names. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** menu reading and ordering; mastery is ordering two items politely.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); map example forms: እንጀራ, ወጥ, ቡና, ሻይ, ዳቦ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `home-vocab`
*A1 · vocabulary*
- **Form:** Scope: rooms, furniture, the compound (ግቢ), kitchen items, everyday objects. Each entry carries: gender, plural, audio; Addis housing words (condominium) wait for `housing-vocab`. Frequency band: lemma ranks 1–1,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Rooms, furniture and household objects [V-doc: map row].
- **Pitfalls:** ቤት is house, and also the head of compounds for rooms and places (bedroom, toilet, restaurant types: … ቤት), while a room as such is ክፍል [I] (verify); the compound (ግቢ) has no exact English equivalent [I]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** picture labelling and location tasks with `prepositions-and-postpositions-am`; mastery is describing where three things are.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); map example forms: ቤት [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `colors-vocab`
*A1 · vocabulary*
- **Form:** Scope: basic colours (ነጭ, ጥቁር, ቀይ, አረንጓዴ, ቢጫ, ሰማያዊ) [V computed: all frequent in WAXAL picture descriptions]. Each entry carries: feminine and plural forms where they exist [I]. Frequency band: lemma ranks 1–1,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Colour words [V-doc: map row].
- **Pitfalls:** Colours follow the noun-phrase rules of adjectives (definite suffix on the first word); some have feminine forms [I]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** colour-object matching; mastery is a correct colour adjective in a definite phrase. Note: colour words are over-represented in the WAXAL spoken set (`frequency/am.md`); their A1 placement is by need, not by that skew.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); map example forms: ቀይ, ሰማያዊ, አረንጓዴ, ቢጫ, ጥቁር, ነጭ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `body-vocab`
*A1 · vocabulary*
- **Form:** Scope: body parts and the words needed for pain and illness (with `health-vocab` at A2). Each entry carries: gender, plural, audio. Frequency band: lemma ranks 1–1,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Body parts and saying where it hurts [V-doc: map row].
- **Pitfalls:** Pain is often said with an experiencer verb (A2), not a have-construction [I]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** picture labelling, "where does it hurt" frames by label; mastery is naming a body part in a pain report.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); map example forms: ራስ, እጅ, እግር, ሆድ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `clothing-vocab`
*A1 · vocabulary*
- **Form:** Scope: everyday and traditional clothing (ልብስ, the white cotton shawl and dress words) [V computed: ልብስ frequent in WAXAL]. Each entry carries: a photo for traditional items; audio. Frequency band: lemma ranks 1–1,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Everyday and traditional clothes, including the white cotton shawl [V-doc: map row].
- **Pitfalls:** Traditional garments have no one-word English equivalent; glosses are descriptions [I]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** shopping and describing tasks; mastery is asking for an item with colour and size.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); map example forms: ልብስ, ጫማ, ነጠላ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `weather-vocab`
*A1 · vocabulary*
- **Form:** Scope: rain, sun, cold, heat, the rainy season (ክረምት) and the dry season, highland cold. Frequency band: lemma ranks 1–1,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Rain, sun, cold and heat, and the rainy season [V-doc: map row].
- **Pitfalls:** en, fr: mapping ክረምት to winter by temperature, not rain [I]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** weather pictures and forecasts (recognition); mastery is describing today's weather.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); map example forms: ዝናብ, ፀሐይ, ብርድ, ሙቀት [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `places-town-vocab`
*A1 · vocabulary*
- **Form:** Scope: market (መርካቶ as a name), shop (ሱቅ), church, mosque, school, hospital, bank, bus station, neighbourhood names as labels. Each entry carries: a photo; both spellings for homophone words. Frequency band: lemma ranks 1–1,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Shop, market, church, mosque, hospital, school [V-doc: map row].
- **Pitfalls:** Place names such as መርካቶ are labels, not common nouns; church and mosque words carry no ranking of faiths [I]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** map tasks; mastery is asking where a place is.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); map example forms: ሱቅ, ገበያ, መስጊድ, ሆስፒታል [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `directions-vocab`
*A1 · vocabulary*
- **Form:** Scope: left, right, straight, near, far, up, down, the landmark style of Addis directions. Frequency band: lemma ranks 1–1,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Left, right, straight, near, far, next to [V-doc: map row].
- **Pitfalls:** expecting street names and numbers; directions are given by landmarks [I]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** route listening with a map; mastery is giving a two-step route.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); map example forms: ቀኝ, ግራ, ቀጥታ, ቅርብ, ሩቅ, አጠገብ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `jobs-vocab`
*A1 · vocabulary*
- **Form:** Scope: common jobs, many with -ኛ/-ተኛ (worker) or loans (doctor, driver) [I]. Each entry carries: gender forms where used; the suffix is taught later in `derivational-suffixes-am`. Frequency band: lemma ranks 1–1,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Common jobs, several of them English or Italian loans [V-doc: map row].
- **Pitfalls:** Job nouns in -ኛ/-ተኛ and loans (ሾፌር) have gendered agreement but rarely a feminine form [I]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** introductions; mastery is stating one's own job.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); map example forms: ሐኪም, መምህር, ገበሬ, ነጋዴ, ሾፌር [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `days-months-seasons`
*A1 · vocabulary*
- **Form:** Scope: days (ሰኞ … እሁድ/እሑድ), the 13 Ethiopian months (መስከረም … ጳጉሜ), seasons, with Gregorian equivalents [V-doc: map]. Each entry carries: both spellings of homophone forms; the Gregorian span. Frequency band: lemma ranks 1–1,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Days of the week, the Ethiopian months and the main seasons, with the Gregorian equivalents [V-doc: map row].
- **Pitfalls:** Ethiopian months do not line up with Gregorian months (the year starts in September); ጳጉሜ is a 5- or 6-day month [I]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** weekday names need no conversion and come first; calendar matching for the months; mastery is typed recall of the weekdays and recognition of the months (date arithmetic is not asked here; see `ethiopian-time-and-calendar`).
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); FineWeb-2 counts [V computed: FineWeb-2 sample or Unicode, via map]; map example forms: ሰኞ, እሁድ/እሑድ, መስከረም, ጳጉሜ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `common-adjectives`
*A1 · vocabulary*
- **Form:** Scope: big, small, good, beautiful, many, new, old, hot, cold and their opposites (ትልቅ, ትንሽ, ጥሩ, ቆንጆ, ብዙ [V-doc: map]). Each entry carries: feminine and reduplicated plural forms where they exist. Frequency band: lemma ranks 1–1,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Frequent describing words and their opposites [V-doc: map row].
- **Pitfalls:** Reduplicated plurals (ትልልቅ) are optional; learners pluralise every adjective [I]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** opposites pairs; mastery is two correct descriptions.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Frequency list [V computed: FineWeb-2 sample or Unicode, via map]; map example forms: ትልቅ, ትንሽ, ጥሩ, ቆንጆ, ብዙ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `common-verbs`
*A1 · vocabulary*
- **Form:** Scope: the 50 most frequent verbs, in the 3sg masculine past (ሄደ, መጣ, ሆነ) as citation form, with infinitive and imperative listed [V-doc: map]. Each entry carries: verb type (A/B/C) once `verb-types-and-irregular-verbs-am` is met, irregular forms flagged. Frequency band: lemma ranks 1–1,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** The most frequent verbs, learnt in the third-person past form dictionaries use [V-doc: map row].
- **Pitfalls:** looking up the infinitive; treating the citation form as "he went" only. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** verb flashcards with person tiles; mastery is recall plus one conjugated use.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Frequency list [V computed: FineWeb-2 sample or Unicode, via map]; map example forms: ሄደ, መጣ, ሆነ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-fidel-basics`
*A1 · pronunciation*
- **Form:** the abugida idea: each character is consonant + vowel; rows by consonant, seven orders by vowel; left to right, spaces, no capitals [V-doc: map].
- **Use:** Each fidel character is a consonant plus a vowel; a row holds one consonant in seven vowel orders; written left to right with spaces, no capital letters [V-doc: map row].
- **Pitfalls:** en, es, fr, pt-BR, zh-Hans: learning each character as a whole picture without seeing the row × order grid, so new orders cannot be predicted; hi: the abugida idea transfers, but learners expect Devanagari's inherent vowel and its deletion rule, which fidel does not have [V-doc: map contrast notes (hi); I].
- **Teach and prove:** one row shown in all orders with audio; mastery is predicting the vowel of a new order on a known row. Scoring: recognition only (tap the sound); no speech scoring. Minimal pairs: first against sixth order of one row, as labels: ለ/ል, በ/ብ [I]. Full entry in `docs/curriculum/phonology/am.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: WP [V, secondary]; Unicode Ethiopic block [V computed: FineWeb-2 sample or Unicode, via map]; map example forms: ለ ሉ ሊ ላ ሌ ል ሎ [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-core-rows-set1`
*A1 · pronunciation*
- **Form:** the ten most frequent rows (ነ መ የ ተ ለ በ ረ ወ ሰ አ), 69.5% of letters in web text [V-doc: map, M], first and sixth orders first.
- **Use:** Rows ነ መ የ ተ ለ በ ረ ወ ሰ አ, 69.5% of letters in web text, first in their first and sixth orders, each with a real word [V-doc: map row].
- **Pitfalls:** all: confusing the first order (ä) and the sixth order (ɨ or no vowel) of the same row; en, es, fr, pt-BR: reading letters by Latin look-alikes [I].
- **Teach and prove:** real words from card one; mastery is decoding ten unseen words made only of these rows. Scoring: read-aloud transcript match on real words; recognition items. Minimal pairs: first/sixth-order letter pairs: ነ/ን, መ/ም, ተ/ት [I]. Full entry in `docs/curriculum/phonology/am.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Letter count, FineWeb-2 sample [V computed: FineWeb-2 sample or Unicode, via map]; map example forms: ነ መ የ ተ ለ በ ረ ወ ሰ አ [V computed: FineWeb-2 sample or Unicode, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-vowel-orders`
*A1 · pronunciation*
- **Form:** the order marks taught by frequency: sixth and first, then fourth, third, seventh, second, fifth [V-doc: map, M].
- **Use:** The vowel marks that turn a first-order letter into the other six orders (u, i, a, e, sixth, o), taught by frequency: sixth and first, then fourth, third, seventh, second, fifth [V-doc: map row].
- **Pitfalls:** all: confusing the second (u) and fourth (a) marks and the fifth (e) and seventh (o); en: reading the first-order ä as English 'a' [I].
- **Teach and prove:** mark-to-vowel matching across rows; mastery is reading all seven orders of a known row and one unseen row. Scoring: recognition (tap the syllable heard); read-aloud on words. Minimal pairs: order pairs on one row: ቡ/ባ, ቢ/ቤ, ቤ/ቦ [I]. Full entry in `docs/curriculum/phonology/am.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: WP [V, secondary]; order frequency [V computed: FineWeb-2 sample or Unicode, via map]; map example forms: በ ቡ ቢ ባ ቤ ብ ቦ [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-sixth-order`
*A1 · pronunciation*
- **Form:** the sixth order writes a bare consonant or consonant + ɨ, and the script does not say which; 37.8% of letters [V-doc: map, M].
- **Use:** The most frequent order (37.8% of letters) writes a bare consonant or the consonant plus a short central vowel, and the script does not say which; reading rules plus the romanisation aid [V-doc: map row].
- **Pitfalls:** all: adding a vowel to every sixth-order letter (two syllables where speakers say one); hi: applying Devanagari's schwa-deletion habits, which differ [V-doc: map contrast notes (hi); I].
- **Teach and prove:** listen-then-read pairs; mastery is reading frequent suffix letters (ን, ት, ም) without adding vowels. Scoring: read-aloud on words with and without the vowel; the romanisation aid shows ɨ only where it is said. Minimal pairs: sixth-order letters read with and without ɨ, by word from the reviewed lexicon; ብር bərr 'birr' [V, secondary: an unreferenced example in Wikipedia's Amharic phonology section, read 9 Dec 2026]. Full entry in `docs/curriculum/phonology/am.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Order frequency [V computed: FineWeb-2 sample or Unicode, via map]; Leslau 1995 [I]; map example forms: ን ት ብ ል ም [V computed: FineWeb-2 sample or Unicode, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-core-rows-set2`
*A1 · pronunciation*
- **Form:** rows ደ ገ ከ ቸ ቀ ጠ ሀ ፈ ዘ, bringing coverage to about 94% [V-doc: map, M].
- **Use:** Rows ደ ገ ከ ቸ ቀ ጠ ሀ ፈ ዘ, which bring coverage of web text to about 94% of letters [V-doc: map row].
- **Pitfalls:** all: mixing the plain and ejective rows taught in the same set (ከ/ቀ, ተ/ጠ) and the plain and palatal rows (ተ/ቸ) [I].
- **Teach and prove:** mastery is decoding unseen words from sets 1 and 2. Scoring: as set 1. Minimal pairs: ከ/ቀ, ተ/ጠ, ገ/ከ (letter labels) [I]. Full entry in `docs/curriculum/phonology/am.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Letter count [V computed: FineWeb-2 sample or Unicode, via map]; map example forms: ደ ገ ከ ቸ ቀ ጠ ሀ ፈ ዘ [V computed: FineWeb-2 sample or Unicode, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-derived-rows`
*A1 · pronunciation*
- **Form:** rows formed from another by an added stroke (ሰ/ሸ, ተ/ቸ, ነ/ኘ, ዘ/ዠ, ደ/ጀ, በ/ቨ, ከ/ኸ, ጠ/ጨ) [V-doc: map, I, verify against a primer].
- **Use:** Rows whose letter is another row's letter with an added stroke, learnt as pairs: ሰ and ሸ, ተ and ቸ, ነ and ኘ, ዘ and ዠ, ደ and ጀ, በ and ቨ, ከ and ኸ, ጠ and ጨ (pairs to check against a primer) [V-doc: map row].
- **Pitfalls:** all: overlooking the added stroke and reading ሸ as ሰ, ቸ as ተ, ጀ as ደ, ጨ as ጠ; en, es, fr: no letter habits for ny (ኘ) and zh (ዠ) [I].
- **Teach and prove:** pair cards; mastery is telling each pair apart in words. Scoring: recognition of pairs; dictation as recall. Minimal pairs: ሰ/ሸ, ተ/ቸ, ነ/ኘ, ዘ/ዠ, ደ/ጀ, ጠ/ጨ [V-doc: map row] (verify against a primer). Full entry in `docs/curriculum/phonology/am.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Unicode letter names [V computed: FineWeb-2 sample or Unicode, via map]; shapes [I]; map example forms: ሰ/ሸ, ተ/ቸ, ነ/ኘ [I] (verify); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-remaining-rows`
*A1 · pronunciation*
- **Form:** the rows under 1% each (ኘ ጀ ሸ ጨ ቨ ፐ ጰ ዠ and the homophone rows), each with one frequent word or loan [V-doc: map].
- **Use:** The rows under 1% of letters each (ኘ ጀ ሸ ጨ ቨ ፐ ጰ ዠ and the homophone rows), each with one frequent word or a loan [V-doc: map row].
- **Pitfalls:** all: guessing a rare row from its base row; reading plain ፐ and ejective ጰ alike [I].
- **Teach and prove:** mastery is reading one word per row. Scoring: recognition. Minimal pairs: ፐ/ጰ (plain against ejective) [I]. Full entry in `docs/curriculum/phonology/am.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Letter count [V computed: FineWeb-2 sample or Unicode, via map]; map example forms: ጨ ፐ ጰ [V computed: FineWeb-2 sample or Unicode, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-irregular-forms`
*A1 · pronunciation*
- **Form:** orders whose shape breaks the regular mark: the second-order ሩ and ፉ (as in the map), plus irregular fourth- and sixth-order shapes to be listed from a school fidel chart [V-doc: map, I, verify].
- **Use:** Orders whose shape does not follow the regular mark for that row, learnt one by one from the most frequent; the list comes from a school fidel chart and needs a reviewer [V-doc: map row].
- **Pitfalls:** all: regularising irregular order shapes (expecting the row's usual second-order mark on ሩ, ፉ) [I] (verify the list against a school chart).
- **Teach and prove:** learnt one by one from the most frequent; mastery is reading the listed forms in words. Now a prerequisite of the gate (resolver pass). Scoring: recognition; dictation as recall. Minimal pairs: shape pairs such as ሩ/ሮ and ፉ/ፎ [I] (verify). Full entry in `docs/curriculum/phonology/am.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Fidel chart [I]; map example forms: ሩ, ፉ [I] (verify); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-homophone-letters`
*A1 · pronunciation*
- **Form:** ሀ ሐ ኀ ኸ (h), ሰ ሠ (s), አ ዐ (glottal stop), ጸ ፀ (s'): same sound, both spellings in real text (ሥራ/ስራ, ዓመት/አመት) [V-doc: map, M].
- **Use:** ሀ ሐ ኀ ኸ are all h, ሰ ሠ are s, አ ዐ are the glottal stop, ጸ ፀ are the same ejective; words are spelt both ways in real text and both are accepted [V-doc: map row].
- **Pitfalls:** all: believing one of two attested spellings (ሥራ/ስራ, ዓመት/አመት) is wrong; trying to pronounce ሐ, ኀ, ኸ or ዐ differently from ሀ and አ, though Amharic does not distinguish them [V, secondary: WP; V-doc: map counts].
- **Teach and prove:** recognition that both spellings are one word; mastery is reading both. Scoring: never penalised in reading or writing; folded silently by `am-fidel-v1`. Minimal pairs: no sound contrast by definition; spelling pairs ሥራ/ስራ, ዓመት/አመት, ሕዝብ/ህዝብ [V-doc: map, FineWeb-2 counts]. Full entry in `docs/curriculum/phonology/am.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: WP [V, secondary]; variant counts [V computed: FineWeb-2 sample or Unicode, via map]; map example forms: ሥራ/ስራ, ዓመት/አመት, ሕዝብ/ህዝብ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-labialised-forms`
*A1 · pronunciation*
- **Form:** the eighth "wa" form and the labialised k, g, q, h rows; ቋ ኳ ጓ ቷ are frequent [V-doc: map, M].
- **Use:** The eighth form of many rows (consonant plus wa) and the labialised k, g, q and h rows; the -ዋ forms of ቋ ኳ ጓ ኋ ቷ are the frequent ones [V-doc: map row].
- **Pitfalls:** all: reading ቋ as two syllables (ቁ + አ) or as plain ቃ [I].
- **Teach and prove:** mastery is reading frequent words with these letters. Scoring: recognition; the sound itself is `labialised-consonants-am` (A2). Minimal pairs: ቋ/ቃ, ኳ/ካ, ጓ/ጋ (letter labels) [I]. Full entry in `docs/curriculum/phonology/am.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: WP (49 wa letters) [V, secondary]; letter count [V computed: FineWeb-2 sample or Unicode, via map]; map example forms: ቋ ኳ ጓ ቷ [V computed: FineWeb-2 sample or Unicode, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-ejective-letters`
*A1 · pronunciation*
- **Form:** ቀ ጠ ጨ ጰ ጸ/ፀ against ከ ተ ቸ ፐ ሰ [V-doc: map].
- **Use:** The rows ቀ ጠ ጨ ጰ ጸ/ፀ against their plain partners ከ ተ ቸ ፐ ሰ, linked to the ejective sounds of `ejective-consonants` [V-doc: map row].
- **Pitfalls:** en, es, fr, pt-BR: reading ጠ as ተ and ቀ as ከ (no ejectives in these languages); zh-Hans: mapping the pair onto aspirated against unaspirated [V-doc: map contrast notes].
- **Teach and prove:** minimal-pair letter choice; mastery is choosing the right row for heard words. Scoring: recognition of the letter for a heard sound; production is `ejective-consonants`. Minimal pairs: ቀ/ከ, ጠ/ተ, ጨ/ቸ, ጰ/ፐ, ጸ/ሰ [V-doc: map row]. Full entry in `docs/curriculum/phonology/am.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: WP (ejectives) [V, secondary]; map example forms: ቀ/ከ, ጠ/ተ [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-gemination-unwritten`
*A1 · pronunciation*
- **Form:** length is not written (ገና gäna/gänna; አለ alä/allä) [V-doc: map, V card].
- **Use:** Consonant length changes meaning but the script does not show it; the learner reads it from the word, helped by the romanisation aid and audio [V-doc: map row].
- **Pitfalls:** all: reading every consonant single because the script shows no length; en and zh-Hans most (no length contrast within words); hi: positive transfer from its own geminates [V-doc: map contrast notes].
- **Teach and prove:** listen-and-choose meaning for homographs; mastery is using context and audio to pick the reading. Scoring: recognition with audio; the gemination hint stays available on tap. Minimal pairs: ገና gäna 'still' / gänna 'Christmas'; አለ alä 'he said' / allä 'there is' [V: gemination dataset card and WP, via map]. Full entry in `docs/curriculum/phonology/am.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: WP [V, secondary]; gemination dataset [V]; map example forms: ገና gäna 'still' / gänna 'Christmas' [V: gemination dataset card]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-confusable-letters`
*A1 · pronunciation*
- **Form:** look-alike sets (a row and its derived row, similar order marks) and sound-alike sets (ejective/plain) [V-doc: map].
- **Use:** Look-alike pairs (a row and its derived row, similar order marks) and sound-alike sets (ejective against plain, the homophone rows) practised in minimal pairs [V-doc: map row].
- **Pitfalls:** all: look-alike rows (ተ/ቸ, ሰ/ሸ, ነ/ኘ, ጠ/ጨ) and sound-alike sets (ejective against plain) confused under time pressure [V-doc: map; I].
- **Teach and prove:** spaced minimal-pair drills from the learner's own confusions; mastery is 90% on a mixed set *(judgement)*. Scoring: recognition, timed. Minimal pairs: ተ/ቸ/ጠ/ጨ; ሰ/ሸ; ነ/ኘ [V-doc: map row]. Full entry in `docs/curriculum/phonology/am.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Confusability sets (judgement); map example forms: ተ/ቸ/ጠ/ጨ [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-punctuation`
*A1 · pronunciation*
- **Form:** ። ፣ ፤, the old word divider ፡, Latin ? for questions, :: typed for ። in chat [V-doc: map, M]. WAXAL transcripts use ። 88,686 times and ? 8,247 times, ፧ twice [V computed].
- **Use:** The full stop ።, comma ፣, semicolon ፤, the older word divider ፡, the Latin question mark used for questions, and two colons typed for a full stop in chat [V-doc: map row].
- **Pitfalls:** en, es, fr, pt-BR, zh-Hans: reading the word divider ፡ as a colon or a full stop; missing that ። ends a sentence [I].
- **Teach and prove:** recognition; mastery is reading sentence boundaries in a caption. Scoring: all full-stop variants accepted. Minimal pairs: not a sound contrast; mark pairs ።/፡ and ?/፧ (labels) [V-doc: map counts]. Full entry in `docs/curriculum/phonology/am.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Punctuation counts [V computed: FineWeb-2 sample or Unicode, via map]; map example forms: ። ፣ ፤ ፡ ? [V computed: FineWeb-2 sample or Unicode, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-handwriting-strokes`
*A1 · pronunciation*
- **Form:** stroke direction for base letters and regular marks; order checked loosely [V-doc: map].
- **Use:** Stroke direction for the base letters and the regular vowel marks, practised by finger tracing; order is checked loosely because it is not standardised [V-doc: map row].
- **Pitfalls:** all: drawing the vowel mark detached from the base letter, or before it [I].
- **Teach and prove:** tracing for the 19 frequent base letters and the 100 most frequent characters; mastery is a legible traced set. Scoring: tracing tolerance on Okiri's authored medians (no licensed dataset exists [V-doc: brief §E.6]). Minimal pairs: not applicable (a writing skill); the look-alike shapes of `script-confusable-letters` are traced side by side [I]. Full entry in `docs/curriculum/phonology/am.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: School fidel charts [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-keyboard-input`
*A1 · pronunciation*
- **Form:** phonetic input: consonant key then vowel key; romanised typing accepted in chat [V-doc: map, brief §E.4].
- **Use:** Typing fidel with a phonetic keyboard (consonant key then vowel key) on the iOS Amharic keyboard or a third-party one; romanised typing accepted in chat tasks [V-doc: map row].
- **Pitfalls:** all: confusing the key sequence for the sixth order (consonant alone) with the first order; heritage learners fall back on romanised typing [I].
- **Teach and prove:** guided setup of the iOS Amharic keyboard; mastery is typing ten known words. Scoring: typed answers compared after normalisation. Minimal pairs: not applicable (an input skill); key-sequence pairs for first against sixth order [I]. Full entry in `docs/curriculum/phonology/am.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Apple iOS feature list [V]; Keyman [V]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-reading-fluency`
*A1 · pronunciation*
- **Form:** decoding words, signs, menus and captions at speed without romanisation; the gate [V-doc: map].
- **Use:** Decoding words, signs, menus and captions at speed without the romanisation layer; the checkpoint where reading aids switch off by default; proved by two passes of the gate card on different days, each 10 known words with aids off, 9 of 10 right, within the Ethiopic time budget (non-latin-foundation.md §2.4) [V-doc: map row].
- **Pitfalls:** all: relying on the romanisation aid; slow decoding of sixth-order clusters and labialised forms when the aid is off [I].
- **Teach and prove:** prerequisites now cover every A1 reading concept, including `script-ejective-letters`, `script-remaining-rows`, `script-irregular-forms` and `script-punctuation` (resolver pass), so ejective against plain (ጠ/ተ) is proved before the gate; the gate's word sample includes ejective and labialised letters. Scoring: the `gate` card of `non-latin-foundation.md` §2.4 [V-doc]: 10 **known** words read with the aids off, 9 of 10 right, within a time budget per script; two passes on different days. Only the Ethiopic time budget is a judgement here: proposed 3 seconds per word, tuned on learners *(judgement)*. Minimal pairs: not applicable as such; the gate draws on the pairs of the concepts it gates [V-doc: map row]. Full entry in `docs/curriculum/phonology/am.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Okiri script gate (judgement); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `alphabet-and-spelling-aloud`
*A1 · pronunciation*
- **Form:** the traditional order (ሀ ሁ ሂ …), chanting a row, spelling a name, naming the homophone letters by their customary names, writing foreign names in fidel [V-doc: map].
- **Use:** The traditional fidel order and chanting a row, spelling a name letter by letter, telling the homophone letters apart by their customary names, and writing foreign names in fidel [V-doc: map row].
- **Pitfalls:** all: naming letters by Latin names; not knowing the customary names that tell homophone letters apart, so a name cannot be spelt aloud unambiguously [I].
- **Teach and prove:** spell-your-name task; mastery is spelling one foreign name in fidel. Scoring: transcript match on spelled names. Minimal pairs: the homophone letters ሀ/ሐ/ኀ and ሰ/ሠ by their customary names [I] (names to verify). Full entry in `docs/curriculum/phonology/am.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Fidel chart [I]; map example forms: ሀ ሁ ሂ ሃ ሄ ህ ሆ [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `seven-vowels-am`
*A1 · pronunciation*
- **Form:** i, ɨ, u, e, ä, o, a; ä and ɨ are the hard ones (central vowels) [V-doc: map].
- **Use:** The seven vowel sounds of the orders, including the central vowels of the first and sixth orders that English speakers merge [V-doc: map row].
- **Pitfalls:** en: ä and ɨ merged into schwa [V-doc: map contrast notes]; es, pt-BR, fr: ä heard as a or e and ɨ dropped or heard as i [I]; zh-Hans: not yet described [I].
- **Teach and prove:** minimal pairs by order (first against fourth, sixth against third); mastery is recognition-based until phoneme scoring exists: heard-pair discrimination (choose) and dictation of the vowel order (recall), on two days. Spoken repeats are practice only. Scoring: transcript-only today (weak); vowel scoring needs Okiri's phoneme model. Minimal pairs: first against fourth order (ለ/ላ), sixth against third (ል/ሊ), as letter labels [V-doc: interim notes]; word pairs from a cited dictionary (Kane 1990) to be added [I]. Full entry in `docs/curriculum/phonology/am.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: WP [V, secondary]; map example forms: ä, ɨ [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `ejective-consonants`
*A1 · pronunciation*
- **Form:** t', ch', k', p', s' against t, ch, k, p, s [V-doc: map].
- **Use:** The ejectives t', ch', k', p', s' made with a closed throat, against plain t, ch, k, p, s; they change meaning and are scored at the pronunciation card [V-doc: map row].
- **Pitfalls:** en, es, pt-BR, fr: ejective said as plain (ጠ as ተ); zh-Hans: substitutes its aspiration contrast; hi: ejectives are new [V-doc: map contrast notes].
- **Teach and prove:** minimal-pair families by row label (ተ/ጠ, ከ/ቀ, ቸ/ጨ); mastery is heard-pair discrimination and dictation of the right row, on two days; a transcribed spoken pair is practice until phoneme scoring exists. Scoring: transcript catches only pairs that yield another word (ጠ/ተ pairs); full scoring later. Minimal pairs: row-label families ተ/ጠ, ከ/ቀ, ቸ/ጨ [V-doc: interim notes]; word pairs from Kane 1990 to be added before content [I]. Full entry in `docs/curriculum/phonology/am.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: WP [V, secondary]; Leslau 1995 [I]; map example forms: ጠ/ተ [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `gemination-contrast`
*A1 · pronunciation*
- **Form:** single against double consonant changes the word (አለ alä/allä) [V-doc: map].
- **Use:** Holding a consonant longer changes the word (said against there is); taught with frequent pairs and scored where it yields another word [V-doc: map row].
- **Pitfalls:** en, zh-Hans: no contrastive length within words; es: r/rr is the only length-like contrast; hi: positive transfer [V-doc: map contrast notes].
- **Teach and prove:** pairs from the gemination lexicons; mastery is recognition-based until phoneme scoring exists: heard-pair discrimination on three pairs and choosing the meaning from audio, on two days. Repeats are practice only. Scoring: no recogniser outputs gemination (`phonology/am.md`), so a spoken repeat cannot be scored today. Minimal pairs: አለ alä 'he said' / allä 'there is'; ገና gäna/gänna [V: WP and the gemination dataset card, via map]; further pairs from the CC BY gemination lexicons [V-doc: map Sources]. Full entry in `docs/curriculum/phonology/am.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: WP [V, secondary]; gemination dataset [V]; map example forms: አለ alä 'he said' / allä 'there is' [V: WP and gemination card]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `question-intonation`
*A1 · pronunciation*
- **Form:** statement against yes/no question by final melody [V-doc: map, contour (verify)].
- **Use:** A yes/no question can keep statement order and change only the melody at the end; the exact contour needs checking with a reviewer [V-doc: map row].
- **Pitfalls:** en, es, pt-BR, fr: imposing their own question contour; adding ወይ to every question [I] (contour unverified).
- **Teach and prove:** paired with `yes-no-questions-and-tags-am`; mastery is recognising question melody in four of five clips. Scoring: not scored by transcript; recognition items only until prosody scoring exists. Minimal pairs: statement against question on the same words, by final melody (no sentence authored here) [I]. Full entry in `docs/curriculum/phonology/am.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 1995 [I] (verify); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `introducing-yourself`
*A1 · phrasing*
- **Form:** possessive suffix + name + copula; origin with ከ- … ነኝ; job with the copula. Prerequisites now include `possessive-suffixes` and `prepositions-and-postpositions-am` (resolver pass), so the ስሜ and ከ- frames are taught, not only chunked.
- **Use:** first meetings: name (ስሜ frame), origin, job, family, and the questions asked back.
- **Pitfalls:** Register boundary: polite you to elders and officials; familiar to peers. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** role play with gendered addressees; mastery is a four-part typed introduction (feed) or the same in a Talk scene.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); map example forms: ስሜ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `likes-and-dislikes`
*A1 · phrasing*
- **Form:** the verb for liking (ወደደ) in the present, its negative; ደስ አለ with an object suffix for "please, enjoy" [I] (verify which is more natural for likes).
- **Use:** food, music, sport preferences.
- **Pitfalls:** ወደደ against ደስ አለ for liking is unverified; en and fr learners look for one like verb [I] (verify). Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** preference surveys; mastery is two likes and one dislike.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `everyday-transactions`
*A1 · phrasing*
- **Form:** ስንት / ዋጋ question frames, the polite imperative, numbers in birr.
- **Use:** prices, bargaining politely, paying cash or by phone.
- **Pitfalls:** Register boundary: bargaining is expected in markets, not in supermarkets [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** market role play with audio prices; mastery is completing a purchase.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); map example forms: ዋጋ, ስንት [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `simple-online-posts`
*A1 · phrasing*
- **Form:** past verb + object; fidel or romanised Amharic.
- **Use:** a short post or comment on what you did or liked.
- **Pitfalls:** Romanised and fidel spellings are both accepted; homophone variants are never marked wrong [V-doc: map grading notes]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** comment-writing task on a feed clip; mastery is one accepted post.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `relaying-simple-information`
*A1 · phrasing*
- **Form:** the fact + the clock time read where needed.
- **Use:** passing on a time, price, place or name from a sign or a person (mediation).
- **Pitfalls:** Times relayed without saying whether they are Ethiopian or international (A7: 7 a.m. is 1 o'clock) [V-doc: review A7]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** read a sign, tell a friend in English or Amharic; mastery is a correct typed relay with an Ethiopian clock time read correctly (no date conversion at A1).
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `greetings-politeness`
*A1 · register*
- **Form:** No fixed form of its own in this situation [V-doc: map row]; forms named in the map: ሰላም, ጤና ይስጥልኝ, እንደምን, ደህና (+ copula 1sg, label), አመሰግናለሁ [V-att: FineWeb-2 `amh_Ethi` sample, via map].
- **Use:** hello, time-of-day greetings by gender and number of the person greeted, how are you and its answers, thanks, goodbye (ሰላም, ጤና ይስጥልኝ, እንደምን, ደህና + copula 1sg, አመሰግናለሁ [V-doc: map]). The "and you?" reply uses the -ስ clitic, taught here as a chunk before `topic-and-discourse-clitics-am` (B1).
- **Pitfalls:** Register boundary: ሰላም everywhere; ጤና ይስጥልኝ more formal [I]; greetings are long and repeated with elders. gendered greeting forms misapplied; cutting the exchange short. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** greeting sequences by addressee; recall by typed reply to a recorded greeting; mastery is a full exchange with an elder (**Talk scene**), after typed recall on two days.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; FineWeb-2 counts [V computed: FineWeb-2 sample or Unicode, via map]; map example forms: ሰላም, ጤና ይስጥልኝ, እንደምን, ደህና (+ copula 1sg, label), አመሰግናለሁ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `polite-you-ersso`
*A1 · register*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`personal-pronouns-am`, `greetings-politeness`) in this situation [V-doc: map row]; forms named in the map: እርስዎ, ነዎት, እባክዎ [V-att: FineWeb-2 `amh_Ethi` sample, via map].
- **Use:** strangers, elders, officials: እርስዎ with **3rd-person-plural verb agreement** (the ይሄዳሉ and ሄዱ types; polite command ይሂዱ), the polite copula ነዎት and the possessive -ዎ (እባክዎ) [V-doc: map; agreement I, Leslau 2000].
- **Pitfalls:** Register boundary: default with strangers; familiar forms with peers and children. fr, hi (and en learners taught "you plural = polite"): 2nd-person-plural forms (-ኣችሁ, ናችሁ) with እርስዎ, because vous and आप are 2pl in form; en learners forget it. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** addressee-switch drills; recognition and typed recall of the polite verb and copula; mastery evidence is typed polite forms in two items on two days, then polite forms throughout a short role play (**Talk scene**).
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: እርስዎ, ነዎት, እባክዎ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `titles-and-address-terms`
*A1 · register*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`polite-you-ersso`) in this situation [V-doc: map row]; forms named in the map: አቶ, ወይዘሮ, ወይዘሪት [V-att: FineWeb-2 `amh_Ethi` sample, via map]; ጋሼ, እትዬ [I].
- **Use:** አቶ, ወይዘሮ, ወይዘሪት before the first name; kin-style terms for older strangers (ጋሼ, እትዬ) [V-doc: map, I].
- **Pitfalls:** Register boundary: titles with the first name, never the father's name alone [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** name-card tasks; mastery is addressing three people correctly.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; naming practice [I]; map example forms: አቶ, ወይዘሮ, ወይዘሪት [V-att: FineWeb-2 `amh_Ethi` sample, via map]; ጋሼ, እትዬ [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `religious-everyday-formulas`
*A1 · register*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`greetings-politeness`) in this situation [V-doc: map row]; forms named in the map: እግዚአብሔር ይመስገን [V-att: FineWeb-2 `amh_Ethi` sample, via map]; ተመስገን [I].
- **Use:** thanks-to-God answers in greetings: the Christian እግዚአብሔር ይመስገን, the short faith-neutral ተመስገን, and the Muslim Arabic-origin formula (al-hamdu lillah type, written in fidel; spelling to verify) [V-doc: map; I].
- **Pitfalls:** Register boundary: recognised and used naturally, never required; Okiri never asks the learner's faith. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** **recognition only** (on the map's list since the resolver pass): recognition in greeting audio on two days; no recall or production is asked.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: [I]; map example forms: እግዚአብሔር ይመስገን [V-att: FineWeb-2 `amh_Ethi` sample, via map]; ተመስገን [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].


## A2

### `present-perfect-al`
*A2 · grammar*
- **Form:** converb + -ኣል / person endings (ሄዷል) [V-doc: map, M-att].
- **Use:** what has happened and still matters; the default past of news (ገልጿል, አስታውቋል, ተናግረዋል) and common in speech.
- **Pitfalls:** en, fr, es: using it only for "have done", missing its narrative use in news; building it from the past stem instead of the converb.
- **Teach and prove:** after `converb-chains`; news-headline recognition first, then production in "what has happened" tasks; mastery is a produced perfect for 1sg and 3sg.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: ሄዷል [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `converb-chains`
*A2 · grammar*
- **Form:** the converb (gerund) with person endings (ሄዶ, ሄዳ, ሄጄ…), chained before one finite verb [V-doc: map].
- **Use:** "did X and then Y", manner and sequence; the main way clauses are linked in narrative [I].
- **Pitfalls:** all: putting a finite verb in every clause with እና; wrong person on the converb.
- **Teach and prove:** story-sequence pictures; test by turning two clauses into a chain; mastery is a three-step chain.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 1995 [I]; map example forms: ሄዶ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `present-progressive-eye`
*A2 · grammar*
- **Form:** እየ- + imperfective + ነው (and person forms of the copula), as a label [V-doc: map].
- **Use:** happening now; with ነበር for past progressive.
- **Pitfalls:** using it for habits; dropping the copula.
- **Teach and prove:** "what is X doing" picture tasks; mastery is contrasting habit and now in typed answers.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: እየ- + imperfective + ነው (label); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `past-copula-neber`
*A2 · grammar* *(re-described 9 Dec 2026, twice)*
- **Form:** ነበር / ነበረ as past of ነው and አለ; after the imperfective for past habit and past progressive; after the converb for the past perfect (converb + ነበር); **ሆነ** for the copula's missing forms: the future ይሆናል (will be), the infinitive መሆን, become (ሆነ, ሆኗል) [V-doc: map; perfect and ሆነ I].
- **Use:** "was", "used to", "was doing", "had done", "will be", "to be", "became"; ነበር is frequent (FW2 4,123) [V computed].
- **Pitfalls:** as copula or existential ነበር inflects for person (ነበርኩ, ነበረች…); as an auxiliary after the imperfective or converb it is normally invariant 3sg ነበር [I]: learners mix the two uses. Learners also try to put ነው in the future or the infinitive.
- **Teach and prove:** then-and-now tasks; "will be" and "want to be" cards with ይሆናል and መሆን; mastery is one typed past habit, one past perfect and one ይሆናል "will be".
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: ነበር, ነበረ, ይሆናል [V-att: FineWeb-2 `amh_Ethi` sample, via map]; መሆን, ሆኗል [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `object-suffixes-on-verbs`
*A2 · grammar*
- **Form:** object pronouns as verb suffixes (-ኝ, -ህ, -ሽ, -ው, -(ኣ)ት (her, -at), -ን…), gender-marked for you, him, her [I].
- **Use:** "he saw me", "I told her"; definite objects are often doubled by the suffix [I].
- **Pitfalls:** separate object pronouns (en, fr partly); gender of "you"; suffix order with subject endings.
- **Teach and prove:** who-did-what-to-whom pictures; mastery is two correct typed object suffixes.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `prepositional-suffixes-l-b`
*A2 · grammar*
- **Form:** -ል- (for, to the benefit of) and -ብ- (against, to the loss of) + person on the verb [V-doc: map].
- **Use:** requests (do it for me), complaints (it broke on me), obligation (አለብኝ).
- **Pitfalls:** using ለ- + pronoun instead; confusing benefit and loss.
- **Teach and prove:** request and complaint frames by label; mastery is one of each.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 1995 [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `relative-clauses-ye-yemi`
*A2 · grammar*
- **Form:** የ- + perfective (past relative), የሚ- + imperfective (non-past relative), before the noun, often with the definite suffix; negatives ያል- / የማይ- [V-doc: map; negatives I].
- **Use:** Amharic's way to say "the one who…" and many English adjectives and participles; very frequent (የሚል, የተለያዩ in the top lists) [V computed].
- **Pitfalls:** en, es, fr, pt-BR: relative after the noun; zh-Hans: positive transfer.
- **Teach and prove:** "the person who…" picture choices; mastery is a produced relative of each tense.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: የሄደ, የሚሄድ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `when-clauses-si-s`
*A2 · grammar*
- **Form:** ሲ- / ስ- (by person) on the imperfective [V-doc: map].
- **Use:** when or while; also in the news linker ሲሆን (B2).
- **Pitfalls:** using a separate "when" word; wrong person prefix.
- **Teach and prove:** routine descriptions; mastery is one when-clause per person tested.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: ሲሄድ, ስሄድ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `conditional-ke`
*A2 · grammar* *(re-described 9 Dec 2026)*
- **Form:** ከ- on the perfective (ከሄደ) [V-doc: map].
- **Use:** "if/once", for a condition seen as realised or about to be; the narrower pattern. The ordinary "if" for real and unreal conditions is ቢ- + imperfective (`hypothetical-conditional-bi`, now also A2) [I, Leslau 1995/2000; verify].
- **Pitfalls:** using the imperfective after ከ- (en, es, fr); treating ከ- as the only "if" and then mis-parsing ቢ- conditionals.
- **Teach and prove:** if-then plan cards, contrasted with ቢ-; mastery is a typed ከ- condition.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: ከሄደ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `hypothetical-conditional-bi`
*A2 · grammar* *(re-levelled B1 → A2 and re-described, 9 Dec 2026)*
- **Form:** ቢ- (with he), ብ- (with I), ብት-, ብን- … on the imperfective (ቢሄድ, ብሄድ types) [V-doc: map; ብሄድ zero in both samples; analysis I, verify]; with -ም for "even if".
- **Use:** the general conditional, for real and hypothetical "if"; the most frequent "if" in speech [I]. The past counterfactual (ቢ- … ኖሮ, main clause ነበር) is B2 (`counterfactual-past-am`).
- **Pitfalls:** avoiding ቢ- in everyday real conditions because it was taught as "unreal"; using ከ- everywhere; es, fr, pt-BR look for a separate mood.
- **Teach and prove:** recognise ቢ- in plans and offers, then produce it; mastery is one typed real and one typed hypothetical ቢ- condition.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 1995 and 2000 [I]; map example forms: ብሄድ, ቢሄድ [I] (verify); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `purpose-endi`
*A2 · grammar*
- **Form:** እንዲ- + imperfective (እንዲሄድ) [V-doc: map].
- **Use:** purpose, and wanting someone else to do something (want + እንዲ- clause).
- **Pitfalls:** es, fr, pt-BR: positive transfer of the subjunctive idea; en: infinitive with a different subject.
- **Teach and prove:** "I want you to…" tasks; mastery is a correct different-subject want.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: እንዲሄድ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `obligation-allebet`
*A2 · grammar* *(re-described 9 Dec 2026)*
- **Form:** infinitive + አለ + -ብ- + person (አለብኝ); need: ያስፈልጋል with an object suffix (ያስፈልገኛል type) [V-doc: map; V computed: FW2 ያስፈልጋል 342]. `prepositional-suffixes-l-b` is now a prerequisite (resolver pass), so the -ብ- suffix is taught first.
- **Use:** must, have to; need (a thing or an action).
- **Pitfalls:** a separate "must" verb; agreement with the subject instead of the suffix.
- **Teach and prove:** duty lists and shopping needs; mastery is one typed must and one need.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: አለብኝ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; ያስፈልጋል [V computed: FineWeb-2 sample, 9 Dec 2026]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `intention-li-new`
*A2 · grammar*
- **Form:** ሊ- + imperfective + ነው (and person forms) [V-doc: map].
- **Use:** about to, intend to; with ነበር for "was about to".
- **Pitfalls:** using it as a plain future.
- **Teach and prove:** plans tasks; mastery is a produced intention.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: ሊሆን [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `jussive-lets`
*A2 · grammar*
- **Form:** jussive forms: ል- (let me), እን- (let's), ይ- (let him, may he) [V-doc: map].
- **Use:** suggestions, permission requests, wishes and blessings.
- **Pitfalls:** using the imperfective for "let's"; missing the 1sg ል- prefix.
- **Teach and prove:** suggestion and permission frames; mastery is one let's and one let me.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: እንሂድ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; ልሂድ [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `comparison-am`
*A2 · grammar* *(re-described 9 Dec 2026)*
- **Form:** ከ- (than) + adjective, or ይበልጣል (exceeds); superlative from ከሁሉ; equality with እንደ … and እኩል [V-doc: map; V computed: FW2 እኩል 197, እንደ 4,329].
- **Use:** comparing prices, places, people.
- **Pitfalls:** looking for "more"; misplacing ከ- on the wrong noun.
- **Teach and prove:** compare-two-items tasks; mastery is one comparative, one superlative and one equality.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: ይበልጣል [V-att: FineWeb-2 `amh_Ethi` sample, via map]; እኩል, እንደ [V computed: FineWeb-2 sample, 9 Dec 2026]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `experiencer-verbs`
*A2 · grammar*
- **Form:** state verb + object suffix for the experiencer (hunger, thirst, tiredness) [V-doc: map; the example forms are (verify), zero in both samples today].
- **Use:** "I am hungry" as "hunger has taken me"; feelings vocabulary builds on it.
- **Pitfalls:** en, fr, es: adjective + copula; hi: positive transfer (मुझे).
- **Teach and prove:** chunk the three most frequent states first; mastery is stating two states.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 1995 [I]; map example forms: ርቦኛል, ደክሞኛል [I] (verify); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `compound-verbs-ale`
*A2 · grammar*
- **Form:** a fixed word + አለ (say) or አደረገ (do) as one verb (ዝም + አለ, be quiet) [V-doc: map; ዝም 122 in FW2, V computed].
- **Use:** very frequent in speech; ideophones (C1) use the same frame.
- **Pitfalls:** reading አለ as "said" or "there is".
- **Teach and prove:** learn as lexical chunks; mastery is three compounds used in typed answers.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 1995 [I]; map example forms: ዝም + አለ (label) [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `reflexive-ras`
*A2 · grammar*
- **Form:** ራስ + possessive suffix (ራሴ, ራሱ, ራሷ…) [V-doc: map].
- **Use:** reflexive, emphatic "myself", "by myself".
- **Pitfalls:** using the passive ተ- stem for every reflexive (both exist).
- **Teach and prove:** mastery is one reflexive and one emphatic use.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: ራሴ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `because-sile`
*A2 · grammar*
- **Form:** ስለ- + verb (because), ስለዚህ (so), ምክንያቱም (because, clause-initial) [V-doc: map; ምክንያቱም 657 in FW2, V computed].
- **Use:** reasons and results.
- **Pitfalls:** only using ምክንያቱም (accepted, less native in some frames [I]).
- **Teach and prove:** reason-giving tasks; mastery is both patterns.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: ስለዚህ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `indefinite-and-negative-pronouns-am`
*A2 · grammar* *(added 9 Dec 2026)*
- **Form:** ማንም, ምንም, የትም + negative verb (nobody, nothing, nowhere); ሁሉ, ሁሉም (all, everyone), አንዳንድ (some), ሌላ (other), somebody/something with አንድ [V computed: FW2 ማንም 210, ምንም 1,597, ሁሉም 1,120, አንዳንድ 1,040, ሌላ 893; የትም I].
- **Use:** the negative verb is required with ማንም/ምንም; ምንም also means "any" and appears in ምንም እንኳን (B1) [I].
- **Pitfalls:** en: a positive verb with "nothing"; es, fr, pt-BR: positive transfer of double negation.
- **Teach and prove:** contrast cards with and without negation; mastery is one negative-pronoun answer and one quantifier.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: ማንም, ምንም, ሁሉም, አንዳንድ, ሌላ [V computed: FineWeb-2 sample, 9 Dec 2026]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `time-duration-frequency-am`
*A2 · grammar* *(added 9 Dec 2026)*
- **Form:** ለ- + duration, ያህል (about, for), ከ- … ጀምሮ (since), ከ- … በፊት (ago, before), በየ- distributive (በየቀኑ, በየዓመቱ), ሁልጊዜ (always), አንዳንድ ጊዜ (sometimes) [V computed: FW2 ጀምሮ 1,086, ያህል 960, በየቀኑ 179, ሁልጊዜ 199].
- **Use:** how long, how often, since when; with Ethiopian dates and years.
- **Pitfalls:** en, fr: a preposition for "for" instead of ለ-; "since" built with ከ- alone.
- **Teach and prove:** routine and biography tasks; mastery is one duration, one since and one frequency.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: ጀምሮ, ያህል, በየቀኑ, ሁልጊዜ [V computed: FineWeb-2 sample, 9 Dec 2026]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `verb-types-and-irregular-verbs-am`
*A2 · grammar* *(added 9 Dec 2026)*
- **Form:** type A, B (middle consonant doubled in all forms) and C (long a) triradicals; verbs with guttural or weak consonants; four-consonant verbs; irregulars (አለ, መጣ, ሄደ in the imperative, ሰጠ) [I; type labels after Leslau, verify].
- **Use:** makes the paradigms predictable; dictionaries list the 3sg past.
- **Pitfalls:** applying type A patterns to every verb; regularising መጣ.
- **Teach and prove:** principal-parts cards (past, imperfective, jussive, converb, infinitive) for the 30 most frequent verbs; mastery is predicting one form of an unseen type-A verb.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 1995 [I] (verify type labels); map example forms: መጣ, ሰጠ, ሄደ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `shopping-money-vocab`
*A2 · vocabulary*
- **Form:** Scope: birr, change, discount, mobile money and cards (ብር, ዋጋ, ቅናሽ, ካርድ [V-doc: map]). Each entry carries: audio of prices at speed; loan spelling variants. Frequency band: lemma ranks 1,001–2,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Birr, change, discounts, mobile money and cards [V-doc: map row].
- **Pitfalls:** Prices may be said in birr and santim or in rounded phone-money amounts [I]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** market and phone-payment tasks; mastery is a purchase with change.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); map example forms: ብር, ዋጋ, ቅናሽ, ካርድ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `travel-transport-vocab`
*A2 · vocabulary*
- **Form:** Scope: minibus, bus, bajaj, ride-hailing, long-distance bus, airport (አውቶቡስ, ታክሲ, ባጃጅ [V-doc: map]). Each entry carries: photos; the conductor's calls are recognition only. Frequency band: lemma ranks 1,001–2,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Minibus, bus, three-wheeler taxi, ride-hailing, the airport and long-distance buses [V-doc: map row].
- **Pitfalls:** ታክሲ is a shared minibus in Addis, not a private taxi; ባጃጅ is a three-wheeler [I]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** route and fare tasks; mastery is asking for a route and fare.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); map example forms: አውቶቡስ, ታክሲ, ባጃጅ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `health-vocab`
*A2 · vocabulary*
- **Form:** Scope: illness, clinic, pharmacy, medicine (ጤና, ሐኪም [V-doc: map]). Each entry carries: homophone spellings (ሐኪም/ሀኪም). Frequency band: lemma ranks 1,001–2,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Illness, the clinic, medicine and saying how you feel [V-doc: map row].
- **Pitfalls:** Feeling ill is said with experiencer verbs; ሐኪም and ዶክተር both mean doctor [I]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** symptom reports with `experiencer-verbs`; mastery is describing a symptom.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); map example forms: ጤና, ሐኪም [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `daily-routine-vocab`
*A2 · vocabulary*
- **Form:** Scope: getting up, work, meals, coffee time, evening (ጠዋት, ማታ, ምሽት [V-doc: map]). Frequency band: lemma ranks 1,001–2,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Getting up, work, meals, coffee time, evening [V-doc: map row].
- **Pitfalls:** Times of day follow the Ethiopian clock (`ethiopian-time-and-calendar`); ማታ and ምሽት overlap [I]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** routine narration with converbs; mastery is a five-step day.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); map example forms: ጠዋት, ማታ, ምሽት [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `leisure-sports-vocab`
*A2 · vocabulary*
- **Form:** Scope: running, football (ኳስ 729 in FW2 [V computed]), music, films, social media. Frequency band: lemma ranks 1,001–2,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Running, football, music, films, social media [V-doc: map row].
- **Pitfalls:** Most media words are English loans whose fidel spelling varies [V-doc: map; I]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** preference and weekend tasks; mastery is describing a hobby.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); map example forms: ፊልም [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `describing-people`
*A2 · vocabulary*
- **Form:** Scope: appearance and character (ቆንጆ, ጎበዝ [V-doc: map]). Each entry carries: gender forms. Frequency band: lemma ranks 1,001–2,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Appearance and character [V-doc: map row].
- **Pitfalls:** Some character words are gendered; compliments on appearance carry social limits [I]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** describe-a-person tasks; mastery is three traits, correctly agreed.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); map example forms: ቆንጆ, ጎበዝ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `feelings-vocab`
*A2 · vocabulary*
- **Form:** Scope: happy, sad, tired, worried, angry; many said with `experiencer-verbs` or ደስ አለ. Frequency band: lemma ranks 1,001–2,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Happy, sad, tired, worried, and how feelings are said with experiencer verbs [V-doc: map row].
- **Pitfalls:** Many feelings are experiencer verbs or ደስ አለ, not adjectives; en, es, fr learners look for an adjective + be [V-doc: map contrast notes]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** emoji-to-word tasks; mastery is two feelings in context.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `nature-and-animals-vocab`
*A2 · vocabulary*
- **Form:** Scope: highlands, rivers, livestock, wildlife (ዶሮ [V-doc: map]). Frequency band: lemma ranks 1,001–2,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Highlands, rivers, livestock and wildlife [V-doc: map row].
- **Pitfalls:** Animal nouns follow natural gender for some animals only [I]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** picture recognition; mastery is recall of ten items.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); map example forms: ዶሮ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `ordinal-numbers-am`
*A2 · vocabulary*
- **Form:** Scope: -ኛ ordinals (አንደኛ, ሁለተኛ [V-doc: map]) for floors, grades, dates. Frequency band: lemma ranks 1,001–2,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** First, second and so on with -ኛ, used for floors, grades and dates [V-doc: map row].
- **Pitfalls:** -ኛ is also the suffix for languages and some nouns (`derivational-suffixes-am`); dates use Ethiopian months [I]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** ranking tasks; mastery is two ordinals in context.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: አንደኛ, ሁለተኛ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `loanword-layers-am`
*A2 · vocabulary*
- **Form:** Scope: English and Italian loans and their fidel spellings (ቪዲዮ, ሆቴል, ኢንተርኔት, ሞባይል [V-doc: map]). Each entry carries: the source language; variant spellings accepted. Frequency band: lemma ranks 1,001–2,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** English and Italian loans in everyday Amharic, and how they are spelt in fidel [V-doc: map row].
- **Pitfalls:** Loans keep English or Italian meaning only partly; spellings vary (ኢንተርኔት and others); see `false-friends` [I]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** read-the-loan tasks; mastery is reading and typing five loans.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: FineWeb-2 counts [V computed: FineWeb-2 sample or Unicode, via map]; Italian layer [I]; map example forms: ቪዲዮ, ሆቴል, ኢንተርኔት, ሞባይል [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-ethiopic-numerals`
*A2 · pronunciation*
- **Form:** Ethiopic number signs (፩ ፪ ፲ ፻ ፼), multiplicative-additive: ፻ (100) and ፼ (10,000) are multiplied by the sign before them, so a year reads as 20 × 100 + 19; no zero [V-doc: map; system I].
- **Use:** The Ethiopic number signs for 1 to 9, the tens, 100 and 10,000, with no zero; read in dates, church texts and chapter numbers; Western digits are used day to day; recognition only [V-doc: map row].
- **Pitfalls:** all: expecting a zero and place value; reading ፻ and ፼ as plain additions though they multiply the sign before them [V-doc: map, review A8; I].
- **Teach and prove:** dates and chapter numbers; mastery is reading a year in Ethiopic numerals (choose the Western year) on two days. Scoring: recognition only. Minimal pairs: sign pairs ፲/፻ and ፻/፼ [V-doc: map row]. Full entry in `docs/curriculum/phonology/am.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Unicode [V computed: FineWeb-2 sample or Unicode, via map]; numeral counts [V computed: FineWeb-2 sample or Unicode, via map]; map example forms: ፩ ፪ ፲ ፻ ፼ [V computed: FineWeb-2 sample or Unicode, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `script-rare-letters`
*A2 · pronunciation*
- **Form:** rows below 0.1% and letters for other Ethiopian languages [V-doc: map].
- **Use:** Rows and forms below 0.1% of letters and the extended letters used for other Ethiopian languages, recognised when met; recognition only [V-doc: map row].
- **Pitfalls:** all: treating the extended letters used for other Ethiopian languages as typos [I].
- **Teach and prove:** met when they occur; mastery is not required for progress. Scoring: recognition only. Minimal pairs: ቐ/ቀ, ዸ/ደ (extended against base letter) [V-doc: map row; I]. Full entry in `docs/curriculum/phonology/am.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Letter count [V computed: FineWeb-2 sample or Unicode, via map]; map example forms: ቐ ዸ [V computed: FineWeb-2 sample or Unicode, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `palatalisation-alternations`
*A2 · pronunciation*
- **Form:** dental to palatal in feminine and other forms (ሂድ/ሂጂ) [V-doc: map].
- **Use:** Dental and alveolar consonants turning palatal in feminine and other forms (sit down to a man and to a woman), heard and spelt [V-doc: map row].
- **Pitfalls:** en, es, fr: missing the feminine palatal (ሂድ → ሂጂ); pt-BR: a positive bridge from its own t/d before i [V-doc: map contrast notes].
- **Teach and prove:** masculine/feminine imperative pairs; mastery is correct feminine forms of three verbs. Scoring: the transcript catches the wrong form as a grammar error. Minimal pairs: ሂድ/ሂጂ (to a man / to a woman) [V-doc: map row, attested]. Full entry in `docs/curriculum/phonology/am.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 1995 [I]; map example forms: ሂድ/ሂጂ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `word-stress-and-rhythm-am`
*A2 · pronunciation*
- **Form:** weak stress, gemination-driven rhythm, phrase-final melody [V-doc: map, verify].
- **Use:** Weak word stress, the rhythm that gemination gives, and the phrase-final melody [V-doc: map row].
- **Pitfalls:** en: strong English stress with vowel reduction; es, fr: an even syllable rhythm that hides geminates [I].
- **Teach and prove:** shadowing; no mastery gate *(judgement)*. Scoring: not scored today. Minimal pairs: single/geminate pairs of `gemination-contrast` heard in rhythm [V-doc]. Full entry in `docs/curriculum/phonology/am.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 1995 [I] (verify); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `connected-speech-am`
*A2 · pronunciation*
- **Form:** dropped central vowels, merged suffixes, reduced frequent words [V-doc: map].
- **Use:** Dropped central vowels, merged suffixes and the reduced forms of frequent words in normal-speed speech [V-doc: map row].
- **Pitfalls:** all: not recognising the reduced forms of frequent verbs; saying full central vowels where speakers drop them [I].
- **Teach and prove:** slow-then-normal clip pairs; mastery is transcribing a short normal-speed phrase. Scoring: listening recognition. Minimal pairs: careful against reduced forms of the same frequent words (labels, from clips) [I]. Full entry in `docs/curriculum/phonology/am.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `labialised-consonants-am`
*A2 · pronunciation* *(added 9 Dec 2026)*
- **Form:** kʷ, gʷ, k'ʷ, hʷ and consonant + wa against consonant + o/u (ቋንቋ, ጓደኛ, ኳስ, ኋላ) [V computed: FW2 276, 93, 729, 174].
- **Use:** Saying and hearing the rounded consonants kʷ, gʷ, k'ʷ and hʷ and the consonant-plus-wa forms in frequent words (language, friend, ball, after), against the plain consonant followed by o or u [V-doc: map row].
- **Pitfalls:** all: saying kʷa as two syllables (ku-a) or as plain ka [I].
- **Teach and prove:** listen-and-choose between rounded and plain; mastery is heard-pair discrimination and dictation on two days; spoken repeats are practice until phoneme scoring exists. Scoring: transcript only where a different word results; otherwise later. Minimal pairs: ቋ in ቋንቋ against ቃ; ኳ in ኳስ against ካ [V-doc: map row, words attested in FineWeb-2]. Full entry in `docs/curriculum/phonology/am.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: WP [V, secondary]; [I]; map example forms: ቋንቋ, ጓደኛ, ኳስ, ኋላ [V computed: FineWeb-2 sample, 9 Dec 2026]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `everyday-connectors`
*A2 · phrasing*
- **Form:** clause + connector; ደግሞ is very frequent in both samples (FW2 2,576) [V computed].
- **Use:** linking ideas: ግን, ወይም, ደግሞ [V-doc: map], then, also.
- **Pitfalls:** እና between clauses where Amharic uses a converb; ደግሞ over-used [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** joining tasks; mastery is three connectors in a short text.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); map example forms: ግን, ወይም, ደግሞ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `invitations-and-arrangements`
*A2 · phrasing*
- **Form:** jussive let's; polite decline with a reason.
- **Use:** inviting, accepting, declining politely, fixing a time saying which clock.
- **Pitfalls:** Register boundary: insisting and refusing several times is polite in hospitality [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** message exchange; mastery is fixing a time with the clock named and one full date converted between the Ethiopian and Gregorian calendars (moved here from `ethiopian-time-and-calendar`, resolver pass).
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `online-transactions`
*A2 · phrasing*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`shopping-money-vocab`) in this situation [V-doc: map row].
- **Use:** ordering, paying by phone, messaging a seller.
- **Pitfalls:** Mixing chat spellings into formal order messages [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** chat role play; mastery is completing an order.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `relaying-the-main-point`
*A2 · phrasing*
- **Form:** converb chain + reporting verb.
- **Use:** passing on the main point of a short message or announcement.
- **Pitfalls:** Relaying word for word instead of with a converb chain and a reporting verb [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** listen-and-relay; mastery is a correct main point.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `group-task-language`
*A2 · phrasing*
- **Form:** jussive, question words, polite you.
- **Use:** suggesting, asking opinions, assigning roles.
- **Pitfalls:** Bare imperatives to peers where the jussive (let's) is expected [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** group-chat tasks; mastery is one suggestion and one assignment.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `polite-requests`
*A2 · register*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`polite-you-ersso`, `prepositional-suffixes-l-b`) in this situation [V-doc: map row]; forms named in the map: እባክህ, እባክሽ, እባክዎ [V-att: FineWeb-2 `amh_Ethi` sample, via map].
- **Use:** please by addressee (እባክህ, እባክሽ, እባክዎ) and requests with the for-me suffix [V-doc: map].
- **Pitfalls:** Register boundary: polite form to strangers; softeners with the jussive. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** request role plays; mastery is a polite request with -ል-.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: እባክህ, እባክሽ, እባክዎ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `informal-messages`
*A2 · register*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`simple-online-posts`) in this situation [V-doc: map row].
- **Use:** chat in fidel or romanised Amharic, casual punctuation (::) and spellings.
- **Pitfalls:** Register boundary: never graded down for casual spelling in chat tasks. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** reply-to-a-friend tasks; mastery is an accepted chat reply.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `honorific-third-person`
*A2 · register*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`polite-you-ersso`) in this situation [V-doc: map row]; forms named in the map: እሳቸው, ተናግረዋል [V-att: FineWeb-2 `amh_Ethi` sample, via map].
- **Use:** እሳቸው and plural agreement for respected people, heard in news (ተናግረዋል) [V-doc: map].
- **Pitfalls:** Register boundary: for elders, officials, and polite reference to parents [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** news recognition, then talking about a teacher; mastery is consistent honorific agreement.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: እሳቸው, ተናግረዋል [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `amharic-english-mixing`
*A2 · register*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`loanword-layers-am`) in this situation [V-doc: map row]; forms named in the map: ኦኬ [V-att: FineWeb-2 `amh_Ethi` sample, via map].
- **Use:** urban and diaspora mixing (ኦኬ [V-doc: map]).
- **Pitfalls:** Register boundary: accepted in speaking and chat, never required; flagged in formal items from B1. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** recognition in vlogs (which English insertions natives use); recall is typing the Amharic frame around a given English word (the English is never required); mastery is both on two days.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: [I]; map example forms: ኦኬ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `occasion-formulas-am`
*A2 · register* *(added 9 Dec 2026)*
- **Form:** fixed formula + gender and number ending for the addressee.
- **Use:** holiday and new-year wishes (እንኳን አደረሳችሁ / አደረሰን), congratulations (እንኳን ደስ አለህ / አለሽ / አላችሁ), get well, condolence [V computed: FW2 እንኳን 1,066, አደረሳችሁ 21, ደስ 222; condolence formulas I, verify].
- **Pitfalls:** Register boundary: used across faiths for national and religious holidays; Okiri offers the wish for every faith's holidays evenly. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** holiday-card and comment tasks; mastery is the right formula with the right ending.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: [I]; map example forms: እንኳን, አደረሳችሁ, ደስ [V computed: FineWeb-2 sample, 9 Dec 2026]; condolence formulas [I] (verify); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].


## B1

### `concessive-bihonim`
*B1 · grammar*
- **Form:** ቢሆንም (however, although), ምንም እንኳን + ቢ- verb (even though) [V-doc: map, M-att].
- **Use:** concession in speech and writing.
- **Pitfalls:** omitting ቢ- on the verb after ምንም እንኳን.
- **Teach and prove:** contrast tasks; mastery is both patterns.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 1995 [I]; map example forms: ቢሆንም, ምንም [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `passive-te`
*B1 · grammar*
- **Form:** ተ- stem (ተሰበረ), with passive, reflexive and middle readings [V-doc: map].
- **Use:** frequent in news (ተብሏል 301 in FW2 [V computed]); agentless reports.
- **Pitfalls:** adding an agent phrase where Amharic avoids it; confusing ተ- with the reciprocal.
- **Teach and prove:** news-headline recognition, then active-to-passive with known verbs; mastery is one produced passive.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 1995 [I]; map example forms: ተብሏል [V-att: FineWeb-2 `amh_Ethi` sample, via map]; ተሰበረ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `causative-a-as`
*B1 · grammar*
- **Form:** አ- and አስ- stems (አሳየ, show) [V-doc: map].
- **Use:** make someone do, cause, let; many causatives are lexicalised.
- **Pitfalls:** a separate "make" verb.
- **Teach and prove:** pairs (see / show, eat / feed); mastery is two causatives used.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 1995 [I]; map example forms: አሳየ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `reported-speech-ale`
*B1 · grammar*
- **Form:** direct quote + አለ (said) with person; ብሎ, ብለዋል, ሲል as reporting forms [V-doc: map; V computed: FW2 ብለዋል 1,169, ሲል 787].
- **Use:** the normal way to report speech; the quote keeps its own persons.
- **Pitfalls:** en, fr, es: shifting persons and tenses as in indirect speech.
- **Teach and prove:** relay tasks; mastery is reporting two utterances with the right persons.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 1995 [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `verbal-nouns-am`
*B1 · grammar*
- **Form:** patterns for the act, doer, place, instrument from a verb root [V-doc: map, I].
- **Use:** reading news and forms; recognition first.
- **Pitfalls:** guessing patterns from English suffixes.
- **Teach and prove:** root-family cards; mastery is recognising five and producing two.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 1995 [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `relative-as-noun-and-cleft`
*B1 · grammar*
- **Form:** relative + definite suffix as a noun (the one who went); cleft with ነው [V-doc: map].
- **Use:** focus on one part (it was X who…), very frequent in speech [I].
- **Pitfalls:** stress-only focus (en).
- **Teach and prove:** question-answer pairs with focus; mastery is one cleft produced.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 1995 [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `temporal-clauses-after-before`
*B1 · grammar*
- **Form:** ከ- … በኋላ, ከ- … በፊት, እስከ- … ድረስ around a verb [V-doc: map].
- **Use:** after, before, until.
- **Pitfalls:** missing the prefix half of the frame.
- **Teach and prove:** sequencing tasks; mastery is all three frames.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 2000 [I]; map example forms: በኋላ, በፊት, ድረስ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `without-sa-m`
*B1 · grammar* *(re-described 9 Dec 2026)*
- **Form:** ሳ- + the negative imperfective stem (sa- + ይ-/ት-/ል-…: ሳይሄድ, ሳይበላ, ሳይመጣ types), **with no final -ም** [V-doc: map, verify; ሳይሄድ 1 in FW2; analysis I, Leslau 1995]. The id keeps "-m" for permanence only.
- **Use:** without doing; before doing (before it gets dark).
- **Pitfalls:** adding -ም by analogy with `negation-al-m`; a separate "without" word plus infinitive.
- **Teach and prove:** contrast with the plain negative; mastery is one typed ሳ- form in each meaning.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 1995 [I]; map example forms: ሳይሄድ [I] (verify); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `complement-clauses-ende`
*B1 · grammar* *(re-described 9 Dec 2026)*
- **Form:** እንደ- + verb after know, hear, say, think; question word + እንደ- verb for indirect questions; እንደሆነ for "that it is" and "whether" [V-doc: map; V computed: FW2 እንደሆነ 1,198].
- **Use:** reported facts, beliefs, indirect questions (I don't know where…).
- **Pitfalls:** en, fr: a separate "that" word in the clause-initial slot; keeping a direct question form.
- **Teach and prove:** know/think tasks and "ask where" tasks; mastery is one complement and one indirect question.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 1995 [I]; map example forms: እንደሆነ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `reciprocal-stems`
*B1 · grammar*
- **Form:** ተ- + long a stem (ተ-C-a-C-C pattern) [V-doc: map, I]; also a reduplicated type (ተረዳዳ type, from ረዳ "help") [I] (verify; added by reviewer C, 9 Dec 2026).
- **Use:** each other (meet, help each other); also እርስ በርስ (FW2 እርስ 214) [V computed].
- **Pitfalls:** Confusing the reciprocal ተ- + long a stem with the passive ተ- stem; en learners rely on a separate word for each other and leave the verb unmarked (Amharic may add እርስ በርስ, but the verb still takes the reciprocal stem); fr learners map it onto their reflexive se [I].
- **Teach and prove:** recognition first; mastery is two reciprocals.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 1995 [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `possibility-yichalal`
*B1 · grammar*
- **Form:** ሊ- + ሆነ + ቻለ (may, might), ይሆናል (probably), ይመስለኛል (I think), as labels and single words [V-doc: map; ይመስለኛል FW2 126].
- **Use:** may, might, probably, I think. ይሆናል also has the plain future reading "will be" (`past-copula-neber`); context separates them.
- **Pitfalls:** using ይችላል only as "can"; reading every ይሆናል as "probably".
- **Teach and prove:** guessing tasks; mastery is two degrees of certainty in typed answers.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 1995 [I]; map example forms: ሊሆን, ይችላል, ይሆናል, ይመስለኛል [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `aspectual-auxiliaries-am`
*B1 · grammar* *(added and corrected 9 Dec 2026)*
- **Form:** experiential converb + ዐወቀ (the ያውቃል type: has ever done); inferential/mirative converb + ኖረ (ኖሯል: it turns out, apparently), recognition first; inceptive infinitive + ጀመረ; completive converb + ጨረሰ; durative እየ- + imperfective + ቆየ (also converb + ቆየ, did X for a while); ገና + negative (not yet) [V computed: FW2 ቆይቷል 151, ኖሯል 30, ጀመረ 124, ገና 336; analysis I, verify].
- **Use:** duration, experience, inference, phase. The converb + ኖረ inferential is an evidential strategy (§1 G23).
- **Pitfalls:** reading converb + ኖረ as "have ever"; en: "have been doing" built with the progressive; ገና read as "Christmas" (gemination homograph).
- **Teach and prove:** experience and progress questions; inferential ኖሯል in listening first; mastery is one typed experiential (ያውቃል type), one "not yet" and recognition of the inferential.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 1995 [I] (verify); map example forms: ቆይቷል, ኖሯል, ጀመረ, ገና [V computed: FineWeb-2 sample, 9 Dec 2026]; ያውቃል [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `topic-and-discourse-clitics-am`
*B1 · grammar* *(added 9 Dec 2026)*
- **Form:** -ም (also, even), -ስ (as for, what about), -ማ (contrastive emphasis), እኮ (but really), እንጂ (not X but Y), reportative አሉ [V computed: FW2 እንጂ 987, እኮ 137, አሉ 840 (also the plural existential); -ስ, -ማ I].
- **Use:** topic shift and emphasis without changing word order; አሉ marks hearsay. The -ስ "and you?" of the A1 greetings was learnt there as a chunk.
- **Pitfalls:** confusing "also" -ም with the negative -ም; reading አሉ only as "there are".
- **Teach and prove:** listen for the clitic and choose the nuance (recognition); typed recall of the clitic in a gap; mastery adds one typed -ስ question *(judgement)*.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 1995 [I]; map example forms: እንጂ, አሉ, እኮ [V computed: FineWeb-2 sample, 9 Dec 2026]; -ስ, -ማ [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `derivational-suffixes-am`
*B1 · grammar* *(added 9 Dec 2026)*
- **Form:** -ነት (abstract noun), -ኛ / -ተኛ (person, job, language), -ዊ / -ዊት (adjective of kind and origin) [V computed: FW2 ነፃነት 355, ሰራተኛ 142, ባህላዊ 201, ኢትዮጵያዊ 229].
- **Use:** reading news and forms; recognising families of known stems.
- **Pitfalls:** applying -ዊ to every noun; gender of -ዊ/-ዊት.
- **Teach and prove:** recognition first, then production on known stems; mastery is three new words formed correctly.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 1995 [I]; map example forms: ነፃነት, ሰራተኛ, ባህላዊ, ኢትዮጵያዊ/ኢትዮጵያዊት [V computed: FineWeb-2 sample, 9 Dec 2026]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `work-and-study-vocab`
*B1 · vocabulary*
- **Form:** Scope: jobs, school, university, exams, salary (ሥራ/ስራ, ትምህርት [V-doc: map]). Each entry carries: homophone variants; the Ethiopian school-year months. Frequency band: lemma ranks 2,001–3,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Jobs, school, university, exams, salary [V-doc: map row].
- **Pitfalls:** ሥራ/ስራ both correct; school levels and grades follow the Ethiopian system [V-doc: map counts; I]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** CV and timetable tasks; mastery is describing one's work or study.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); map example forms: ሥራ/ስራ, ትምህርት [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `technology-internet-vocab`
*B1 · vocabulary*
- **Form:** Scope: phones, apps, Telegram, TikTok, mostly English loans (ስልክ, ቴሌግራም, ፌስቡክ [V-doc: map]). Frequency band: lemma ranks 2,001–3,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Phones, apps, Telegram and TikTok, mostly English loans [V-doc: map row].
- **Pitfalls:** English loans are spelt in fidel in several ways; Latin-script brand names are not counted as Amharic [I]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** settings and messaging tasks; mastery is explaining a phone problem.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); map example forms: ስልክ, ቴሌግራም, ፌስቡክ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `housing-vocab`
*B1 · vocabulary*
- **Form:** Scope: renting, condominium, neighbours, utilities, water and power cuts. Frequency band: lemma ranks 2,001–3,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Renting, the condominium, neighbours, utilities [V-doc: map row].
- **Pitfalls:** The condominium (ኮንዶሚኒየም type) is a specific housing scheme, not any flat [I]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** rental listing reading; mastery is asking three questions about a flat.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `everyday-admin-vocab`
*B1 · vocabulary*
- **Form:** Scope: forms, ID (kebele), banks, offices, appointments. Frequency band: lemma ranks 2,001–3,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Forms, ID, banks, offices and appointments [V-doc: map row].
- **Pitfalls:** The kebele is an administrative unit with no direct equivalent; formal Ge'ez-layer words appear on forms [I]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** form-filling tasks; mastery is completing a form.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `false-friends`
*B1 · vocabulary*
- **Form:** Scope: loans whose meaning shifted, keyed by native language; built from Okiri's own glosses. Frequency band: lemma ranks 2,001–3,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Loans whose meaning shifted in Amharic, keyed by native language [V-doc: map row].
- **Pitfalls:** Built from Okiri's own glosses only; no pair is claimed until it is attested [V-doc: map row]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** recognition with explanation; mastery is avoiding two traps in production.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `holidays-and-religious-life-vocab`
*B1 · vocabulary*
- **Form:** Scope: Meskel, Timket, Genna, Fasika, Eid, Ramadan, fasting seasons, the coffee ceremony (መስቀል, ጥምቀት, ገና, ፋሲካ, ረመዳን [V-doc: map]); Orthodox, Muslim and Protestant life described evenly. Frequency band: lemma ranks 2,001–3,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Meskel, Timket, Christmas, Easter, Eid, Ramadan, fasting seasons and the coffee ceremony, described evenly for every faith [V-doc: map row].
- **Pitfalls:** Holidays follow the Ethiopian calendar (ገና on 29 ታኅሣሥ type dates); every faith is described evenly and the learner's faith is never assumed [I]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** calendar and culture cards; mastery is describing one holiday.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: [I]; map example forms: መስቀል, ጥምቀት, ገና, ፋሲካ, ረመዳን [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `confusable-verbs-am`
*B1 · vocabulary* *(added 9 Dec 2026, migration)*
- **Form:** Verb pairs and sets, as citation forms (3sg masculine past): ወሰደ (take) against አመጣ (bring); ዐወቀ (know) against ተዋወቀ (get to know, become acquainted); ሄደ (go), ወጣ (go out, go up) and ገባ (go in, enter); and frequent verbs whose written forms differ only by unwritten gemination (checked against the gemination lexicons). Frequency band: lemma ranks 2,001–3,000 of `frequency/am.md`, with the core verbs already learnt in `common-verbs` [V-doc: map row; forms I except where tagged in Sources].
- **Use:** Choosing the verb that fits the direction (towards or away from the speaker), the kind of knowing, and the path of motion, in directions, errands and stories [I].
- **Pitfalls:** all: choosing take or bring by the learner's own language's rule for direction, which may not match Amharic usage; es, fr, pt-BR: expecting a fact/person split like saber/conocer or savoir/connaître, while ዐወቀ is used for both and ተዋወቀ means becoming acquainted; all: ሄደ for every kind of leaving; reading a geminated verb as its single-consonant partner [I] (verify each pair).
- **Teach and prove:** choose-the-verb items with pictured direction (towards or away from the speaker), then typed fill-blank with the right verb and person ending; mastery is recognition and typed recall on two days plus one typed productive use of each pair in a fresh context (feed: choose-the-form cards, then a single-turn typed item).
- **Sources:** Added in the migration to the standard (9 Dec 2026), not seen by the reviewers (`reviews/am.md`, Post-review changes); map row [V-doc: `docs/curriculum/am.md`]: ሄደ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; ወጣ, ገባ [V-att: FLEURS `am_et` transcripts, counted 9 Dec 2026]; ወሰደ, አመጣ, ዐወቀ, ተዋወቀ and the glosses: Leslau 2000 from memory [I] (verify).

### `focus-and-sentence-stress-am`
*B1 · pronunciation*
- **Form:** emphasis, list intonation, unfinished sentences [V-doc: map, verify].
- **Use:** How emphasis, lists and unfinished sentences are said [V-doc: map row].
- **Pitfalls:** en, es, fr, pt-BR: transferring contrastive word stress where Amharic uses clefts and the clitics -ም, -ስ [I].
- **Teach and prove:** shadowing and listening; no gate. Scoring: not scored today. Minimal pairs: the same words with and without a focus clitic (-ም, -ስ) or a cleft (labels) [I]. Full entry in `docs/curriculum/phonology/am.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: [I] (verify); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `ejectives-in-connected-speech`
*B1 · pronunciation*
- **Form:** keeping ejectives and geminates distinct at speed [V-doc: map].
- **Use:** Keeping ejectives and geminates distinct in normal-speed speech, and hearing them in songs and talk shows [V-doc: map row].
- **Pitfalls:** all: ejectives turn plain and geminates shorten at normal speed [I].
- **Teach and prove:** song and talk-show clips; mastery is picking the right word in four of five clips and dictating two, on two days. Scoring: recognition and dictation; spoken output is practice until phoneme scoring exists. Minimal pairs: the pairs of `ejective-consonants` and `gemination-contrast` at normal speed in clips [V-doc]. Full entry in `docs/curriculum/phonology/am.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `spoken-fillers`
*B1 · phrasing*
- **Form:** sentence-initial or final filler.
- **Use:** small words of talk (እኮ, ታዲያ, ማለት, እንዴ, ኧረ [V-doc: map]).
- **Pitfalls:** Over-using one filler (እኮ); fillers in formal writing [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** filler-spotting in clips; mastery is natural use of two.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); FineWeb-2 counts [V computed: FineWeb-2 sample or Unicode, via map]; map example forms: እኮ, ታዲያ, ማለት, እንዴ, ኧረ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `idioms`
*B1 · phrasing*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`compound-verbs-ale`) in this situation [V-doc: map row].
- **Use:** frequent idioms attested in Okiri's captions only (map attestation rule).
- **Pitfalls:** Only idioms attested in Okiri's captions; learners translate their own idioms literally [V-doc: map attestation rule]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** meaning-choice items (recognition); recall is typing the missing word of an attested idiom; mastery is ten idioms recognised and five recalled, on two days.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `sequencing-a-story`
*B1 · phrasing*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`converb-chains`, `temporal-clauses-after-before`) in this situation [V-doc: map row].
- **Use:** first, then, after that, in the end with converb chains.
- **Pitfalls:** Finite verbs in every clause instead of a converb chain [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** picture-story telling; mastery is a five-step story.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `expressing-opinion`
*B1 · phrasing*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`possibility-yichalal`, `complement-clauses-ende`) in this situation [V-doc: map row]; forms named in the map: ይመስለኛል [V-att: FineWeb-2 `amh_Ethi` sample, via map].
- **Use:** I think, in my view, I agree or not (ይመስለኛል [V-doc: map]).
- **Pitfalls:** ይመስለኛል placed first as in English I think [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** opinion prompts; mastery is an opinion with a reason.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); map example forms: ይመስለኛል [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `cause-and-consequence`
*B1 · phrasing*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`because-sile`) in this situation [V-doc: map row]; forms named in the map: ስለዚህ, ምክንያት [V-att: FineWeb-2 `amh_Ethi` sample, via map].
- **Use:** because, so, that is why (ስለዚህ, ምክንያት [V-doc: map]).
- **Pitfalls:** ስለ- + noun (about, or because of) confused with ስለ- + relative verb (because) [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** cause-effect tasks; mastery is a two-link chain.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); map example forms: ስለዚህ, ምክንያት [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `complaints-and-problems`
*B1 · phrasing*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`prepositional-suffixes-l-b`) in this situation [V-doc: map row]; forms named in the map: ችግር [V-att: FineWeb-2 `amh_Ethi` sample, via map].
- **Use:** explaining a problem politely with the against-me suffix (ችግር [V-doc: map]).
- **Pitfalls:** Register boundary: polite you and softeners with officials. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** complaint role play; mastery is a polite complaint.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); map example forms: ችግር [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `hopes-plans-ambitions`
*B1 · phrasing*
- **Form:** ሊ- intention, እንዲ- purpose, infinitive መሆን + ፈለገ for wanting to become (`past-copula-neber`).
- **Use:** hoping, planning, wanting to become.
- **Pitfalls:** Want to become needs መሆን (`past-copula-neber`), not ነው [V-doc: review A6]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** future-self tasks; mastery is three typed plans, one with "become".
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `online-comments-and-replies`
*B1 · phrasing*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`informal-messages`) in this situation [V-doc: map row].
- **Use:** YouTube, Telegram, TikTok comments in fidel and romanised Amharic.
- **Pitfalls:** Public comments in familiar forms to older or unknown people; romanised spelling variants accepted [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** comment-reply tasks; mastery is an accepted reply.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `summarising-a-short-text`
*B1 · phrasing*
- **Form:** reporting verbs and converb chains.
- **Use:** main points of a short article or clip.
- **Pitfalls:** Copying sentences instead of summarising with reporting verbs [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** typed summary of a 100–150-word text in at most 40 words. Observable criteria: names the two or three key points listed by the item author, uses one reporting verb with አለ or a converb chain, copies no clause of more than four words from the source. Graded by the frontier model with a second-model cross-check; feed path: choose the best summary (recognition) plus the typed version.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `checking-understanding`
*B1 · phrasing*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`question-words-am`) in this situation [V-doc: map row].
- **Use:** do you mean, did I understand right, say it again.
- **Pitfalls:** Echo questions without the polite forms to elders [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** clarification role plays; mastery is two strategies used.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `informal-go-between`
*B1 · phrasing*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`reported-speech-ale`) in this situation [V-doc: map row].
- **Use:** relaying between family members or in a shop.
- **Pitfalls:** Losing the persons when relaying (the quote keeps its own persons with አለ) [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** three-party relay; mastery is a correct relay with persons kept.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `formal-register`
*B1 · register*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`honorific-third-person`) in this situation [V-doc: map row].
- **Use:** official letters, speeches, news: polite pronouns, Ge'ez-derived vocabulary, written conventions.
- **Pitfalls:** Register boundary: no English mixing; no spoken demonstratives. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** register sorting; mastery is a short formal message.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `written-vs-spoken-amharic`
*B1 · register*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`demonstratives-am`, `formal-register`) in this situation [V-doc: map row]; forms named in the map: ይህ/ይሄ [V-att: FineWeb-2 `amh_Ethi` sample, via map].
- **Use:** forms that differ between writing and speech (ይህ/ይሄ), news against chat spelling [V-doc: map].
- **Pitfalls:** Register boundary: both accepted; Okiri marks which is which. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** convert spoken to written; mastery is a correct conversion.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: FineWeb-2 counts [V computed: FineWeb-2 sample or Unicode, via map]; [I]; map example forms: ይህ/ይሄ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].


## B2

### `headline-news-style-am`
*B2 · grammar*
- **Form:** present perfect reporting verbs (ገልጿል, አስታውቋል), honorific plural for officials (ተናግረዋል, ብለዋል), the passive (ተብሏል), the linker ሲሆን, nominalised መሆኑን [V-doc: map; V computed: FW2 ሲሆን 2,616, መሆኑን 2,192, ብለዋል 1,169].
- **Use:** the grammar of EBC, Fana, BBC, VOA and DW Amharic bulletins and articles.
- **Pitfalls:** reading ሲሆን as "when" only (it also joins clauses as "and, while"); honorific plural read as real plural.
- **Teach and prove:** headline and lead-paragraph decoding; mastery is a correct summary of a news item and one written news-style sentence frame filled.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: FineWeb-2 counts [V computed: FineWeb-2 sample or Unicode, via map]; map example forms: ገልጿል, አስታውቋል, ተናግረዋል, ሲሆን [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `frequentative-stems`
*B2 · grammar*
- **Form:** reduplicated stems for repeated, scattered or slight action (ሰባበረ type) [V-doc: map, verify; zero in FW2 today].
- **Use:** lively narration.
- **Pitfalls:** reading as typos.
- **Teach and prove:** **recognition only** (added to the map's list in the resolver pass, FE-21 exemption needed): pairs of base and frequentative; mastery is recognising five, on two days.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 1995 [I]; map example forms: ሰባበረ [I] (verify); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `relatives-with-prepositions-am`
*B2 · grammar*
- **Form:** relative with a resumptive suffix on the verb for place, instrument, beneficiary (the house I live in) [V-doc: map].
- **Use:** written and careful speech.
- **Pitfalls:** omitting the resumptive; preposition left stranded (en).
- **Teach and prove:** sentence-combining with labels; mastery is two produced.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 1995 [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `counterfactual-past-am`
*B2 · grammar* *(re-described 9 Dec 2026)*
- **Form:** if-clause ቢ- + imperfective + ኖሮ; main clause verb + ነበር [V-doc: map; I, Leslau 1995/2000, verify].
- **Use:** regrets, unrealised past.
- **Pitfalls:** using ከ- conditions; putting ነበር instead of ኖሮ in the if-clause.
- **Teach and prove:** regret prompts; mastery is one typed counterfactual.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 1995 [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `nominalised-clauses-mehon`
*B2 · grammar*
- **Form:** መሆን with possessive and object suffixes (መሆኑን, መሆኑ) [V-doc: map; FW2 መሆኑ 722].
- **Use:** "the fact that", frequent in news and formal speech.
- **Pitfalls:** replacing with እንደ- everywhere (accepted, less formal [I]).
- **Teach and prove:** news decoding; mastery is reading five and writing one.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: FineWeb-2 counts [V computed: FineWeb-2 sample or Unicode, via map]; Leslau 1995 [I]; map example forms: መሆኑን [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `by-doing-be-me`
*B2 · grammar*
- **Form:** በ- + infinitive (by doing, while doing) [V-doc: map].
- **Use:** frequent written linker of means.
- **Pitfalls:** Using a converb where the written linker በ- + infinitive is expected, or the reverse; en learners look for a gerund ending [I].
- **Teach and prove:** means-and-result tasks; mastery is one produced.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 1995 [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `news-and-media-vocab`
*B2 · vocabulary*
- **Form:** Scope: broadcast and online news words (ዜና, ሰበር ዜና [V-doc: map]). Frequency band: lemma ranks 3,001–5,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Broadcast and online news vocabulary [V-doc: map row].
- **Pitfalls:** News words are often Ge'ez-layer or formal synonyms of everyday words [I]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** headline reading; mastery is 80% on a news word set.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); map example forms: ዜና, ሰበር ዜና [V-att: YouTube titles]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `society-politics-vocab`
*B2 · vocabulary*
- **Form:** Scope: government, regions, elections, rights (መንግስት/መንግሥት, ክልል [V-doc: map]) in neutral wording. Each entry carries: neutral gloss; loaded terms flagged for `ethnic-and-language-sensitivity`. Frequency band: lemma ranks 3,001–5,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Government, regions, elections, rights, in neutral wording [V-doc: map row].
- **Pitfalls:** Neutral wording only; region and party names are labels [V-doc: map row]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** balanced news pairs; mastery is explaining a news item neutrally.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); map example forms: መንግስት/መንግሥት, ክልል [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `business-and-economy-vocab`
*B2 · vocabulary*
- **Form:** Scope: prices, inflation, trade, coffee exports, remittances. Frequency band: lemma ranks 3,001–5,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Prices, inflation, trade, coffee exports, remittances [V-doc: map row].
- **Pitfalls:** Formal and everyday synonyms differ by register [I]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** economy headlines; mastery is describing a price change.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `science-environment-vocab`
*B2 · vocabulary*
- **Form:** Scope: drought, rain, climate, health, the dam and rivers. Frequency band: lemma ranks 3,001–5,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Drought, rain, climate, health, the dam and rivers [V-doc: map row].
- **Pitfalls:** Many terms are loans or Ge'ez-derived coinages with spelling variants [I]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** report reading; mastery is summarising a report.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `arts-culture-vocab`
*B2 · vocabulary*
- **Form:** Scope: music (tizita and other modes as labels), film, theatre, poetry and genres. Frequency band: lemma ranks 3,001–5,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Music, film, theatre, poetry and their genres [V-doc: map row].
- **Pitfalls:** Music modes (tizita and others) are labels without English equivalents [V-doc: interim notes]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** review reading; mastery is a short review.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); map example forms: ፊልም [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `word-building`
*B2 · vocabulary*
- **Form:** Scope: root-and-pattern families: one root with its verb stems and nouns. Each entry carries: the root, linked family members. Frequency band: lemma ranks 3,001–5,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Root and pattern families: one root giving a verb, its derived stems and its nouns [V-doc: map row].
- **Pitfalls:** Root families are recognised before they are produced; not every pattern applies to every root [I]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** family-completion tasks; mastery is guessing the meaning of two unseen family members.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 1995 [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `geez-loan-layer`
*B2 · vocabulary*
- **Form:** Scope: formal and religious words from Ge'ez and their everyday near-synonyms; Ge'ez-type plurals. Frequency band: lemma ranks 3,001–5,000 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Formal and religious vocabulary from Ge'ez, and its everyday Amharic near-synonyms [V-doc: map row].
- **Pitfalls:** Ge'ez-type plurals and formal words used in everyday speech sound stilted [I]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** register-pair cards; mastery is choosing the formal word in a formal item.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `fast-speech-am`
*B2 · pronunciation*
- **Form:** full-speed elisions and contractions, young Addis speech [V-doc: map].
- **Use:** Following talk shows and dramas at full speed: elisions, contractions and the speech of young Addis speakers [V-doc: map row].
- **Pitfalls:** all: losing word boundaries where suffixes merge; young Addis speech features unknown from lessons [I].
- **Teach and prove:** drama and talk-show clips; mastery is gist at normal speed. Scoring: listening only. Minimal pairs: careful against fast renderings of frequent words (labels, from clips) [I]. Full entry in `docs/curriculum/phonology/am.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `argument-connectors`
*B2 · phrasing*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`cause-and-consequence`) in this situation [V-doc: map row]; forms named in the map: በተጨማሪ, ይሁን እንጂ, ስለሆነም, ለምሳሌ [V-att: FineWeb-2 `amh_Ethi` sample, via map].
- **Use:** moreover, however, therefore, for example (በተጨማሪ, ይሁን እንጂ, ስለሆነም, ለምሳሌ [V-doc: map]).
- **Pitfalls:** Formal connectors (ስለሆነም) in casual speech [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** argument building; mastery is four connectors used.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); map example forms: በተጨማሪ, ይሁን እንጂ, ስለሆነም, ለምሳሌ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `concession-and-opposition`
*B2 · phrasing*
- **Form:** ቢሆንም, ምንም እንኳን + ቢ-.
- **Use:** although, even if, despite, whereas.
- **Pitfalls:** ቢሆንም and ምንም እንኳን + ቢ- mixed in one clause [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** balanced-argument writing; mastery is two concessions.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `facilitating-a-discussion`
*B2 · phrasing*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`expressing-opinion`) in this situation [V-doc: map row].
- **Use:** inviting reactions, building on ideas.
- **Pitfalls:** Interrupting elders; bare imperatives [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** group-task roles; mastery is leading one round.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `hedging-and-nuance`
*B2 · phrasing*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`possibility-yichalal`) in this situation [V-doc: map row].
- **Use:** perhaps, it seems, as far as I know (ምናልባት FW2 223 [V computed]).
- **Pitfalls:** Over-hedging with ምናልባት in every clause [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** hedge-insertion tasks; mastery is three hedges.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `online-collaboration`
*B2 · phrasing*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`online-comments-and-replies`) in this situation [V-doc: map row].
- **Use:** group chats, linking posts, sorting misunderstandings.
- **Pitfalls:** Tone misread in text; familiar forms in work groups [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** group-chat simulation; mastery is resolving one misunderstanding.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `polite-disagreement`
*B2 · phrasing*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`expressing-opinion`, `polite-you-ersso`) in this situation [V-doc: map row].
- **Use:** disagreeing while keeping face, especially with elders.
- **Pitfalls:** Register boundary: polite you, softeners, indirectness with elders. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** typed reply or **Talk scene** with an elder. Observable criteria: polite pronoun and 3rd-plural agreement throughout, one hedge from the taught list (ይመስለኛል, ምናልባት type), an acknowledgement before the contrast, no bare imperative. Frontier model with a second-model cross-check.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `reformulating`
*B2 · phrasing*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`checking-understanding`) in this situation [V-doc: map row]; forms named in the map: ማለት [V-att: FineWeb-2 `amh_Ethi` sample, via map].
- **Use:** in other words (ማለት [V-doc: map]).
- **Pitfalls:** ማለት over-used as a filler [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** paraphrase tasks; mastery is two reformulations.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); map example forms: ማለት [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `relaying-detailed-arguments`
*B2 · phrasing*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`summarising-a-short-text`) in this situation [V-doc: map row].
- **Use:** passing on arguments and significance of a text or talk.
- **Pitfalls:** Reporting with the learner's own tense shift; Amharic keeps the quote's tense [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** mediation tasks; mastery is a complete relay.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `structuring-an-argument`
*B2 · phrasing*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`argument-connectors`) in this situation [V-doc: map row].
- **Use:** introducing, developing, concluding.
- **Pitfalls:** English-style thesis-first order where a slower build-up is expected in formal speech [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** short essay; mastery is a three-part structure.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `verb-noun-collocations`
*B2 · phrasing*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`compound-verbs-ale`) in this situation [V-doc: map row].
- **Use:** fixed verb-noun pairs, many with አደረገ and compound verbs.
- **Pitfalls:** Calques of the learner's own verb + noun pairs instead of the Amharic verb with አደረገ or a compound verb [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** collocation matching; mastery is ten correct pairs.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `professional-writing-register`
*B2 · register*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`formal-register`) in this situation [V-doc: map row].
- **Use:** letters, reports, minutes in standard written Amharic.
- **Pitfalls:** Register boundary: formal pronouns, no chat spelling, Ethiopic punctuation. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** email-to-an-office tasks; mastery is an accepted formal email.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `ethnic-and-language-sensitivity`
*B2 · register*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`society-politics-vocab`) in this situation [V-doc: map row].
- **Use:** ethnic and regional references in news and talk; Amharic framed as one of Ethiopia's languages [V-doc: map, brief §6].
- **Pitfalls:** Register boundary: recognition only; Okiri never asks a learner's ethnicity. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** recognition and explanation items; no production.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `code-switching-awareness-am`
*B2 · register*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`amharic-english-mixing`) in this situation [V-doc: map row].
- **Use:** where English fits (youth, diaspora, tech) and where Amharic is expected (news, elders, formal).
- **Pitfalls:** Heavy English in formal or elder settings [V-doc: map grading note 5]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** register judgement items; mastery is 80% correct judgements.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].


## C1

### `literary-converb-style`
*C1 · grammar*
- **Form:** long converb chains and embedded relatives in novels, essays and editorials [V-doc: map].
- **Use:** reading literature and editorials; production in formal writing.
- **Pitfalls:** losing track of the subject across a long chain.
- **Teach and prove:** parse-the-chain tasks; mastery is a correct paraphrase of a long sentence.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 1995 [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `academic-lexicon`
*C1 · vocabulary*
- **Form:** Scope: lectures, reports, research vocabulary, largely Ge'ez-derived. Frequency band: lemma ranks 5,001–7,500 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Vocabulary of lectures, reports and research [V-doc: map row].
- **Pitfalls:** Ge'ez-derived terms against English loans in the same field [I]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** abstract reading; mastery is 80% on a set.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `proverbs-and-references`
*C1 · vocabulary*
- **Form:** Scope: frequent proverbs (ተረት, ምሳሌ [V-doc: map]) attested in captions or a cited collection. Frequency band: lemma ranks 5,001–7,500 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Frequent proverbs and sayings, attested in Okiri's captions or a cited collection [V-doc: map row].
- **Pitfalls:** Only attested proverbs are taught; learners translate English proverbs word for word [V-doc: map attestation rule]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** meaning and use-context items (recognition); recall is typing the missing word of an attested proverb; mastery is ten recognised and five recalled, on two days.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); map example forms: ተረት, ምሳሌ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `synonym-precision`
*C1 · vocabulary*
- **Form:** Scope: near-synonyms by register and connotation (Ge'ez against everyday words). Frequency band: lemma ranks 5,001–7,500 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Choosing between near-synonyms by register and connotation [V-doc: map row].
- **Pitfalls:** Ge'ez-layer and everyday synonyms are not interchangeable by register [I]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** choose-the-word items; mastery is 80%.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `ideophones-and-expressive-verbs`
*C1 · vocabulary*
- **Form:** Scope: sound-symbolic words with አለ for manner, speed and sound [V-doc: map]. Frequency band: lemma ranks 5,001–7,500 of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Sound-symbolic words used with አለ for manner, speed and sound in lively speech [V-doc: map row].
- **Pitfalls:** Ideophones need አለ (or its converb ብሎ) to work as verbs; only attested ones are taught [V-doc: map; I]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** recognition in lively speech (choose the meaning); recall is typing the attested ideophone for a described sound or manner; mastery is ten recognised and four recalled, on two days.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: Leslau 1995 [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `expressive-intonation`
*C1 · pronunciation*
- **Form:** melody for irony, surprise, anger, warmth.
- **Use:** Melody for irony, surprise, anger and warmth [V-doc: map row].
- **Pitfalls:** all: reading irony and warmth by the learner's own melody cues; flat delivery [I].
- **Teach and prove:** clip-based emotion judgement; no gate. Scoring: recognition only today. Minimal pairs: none lexical; melody contrasts on the same clip line (labels) [I]. Full entry in `docs/curriculum/phonology/am.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `debate-and-persuasion`
*C1 · phrasing*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`structuring-an-argument`) in this situation [V-doc: map row].
- **Use:** persuading and rebutting.
- **Pitfalls:** Direct contradiction of an elder without face-saving forms [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** typed rebuttal to a 3–4-sentence position, or a **Talk scene**. Observable criteria: restates the opposing point, gives one reason with ምክንያቱም or ስለ-, one concession (ቢሆንም type), one conclusion marker; frontier model with a second-model cross-check.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `explaining-cultural-references`
*C1 · phrasing*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`holidays-and-religious-life-vocab`) in this situation [V-doc: map row].
- **Use:** history, religion, songs, films.
- **Pitfalls:** Explaining one faith's references as if they were everyone's [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** explain-the-reference tasks; mastery is two explained.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `idiomatic-fluency`
*C1 · phrasing*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`idioms`) in this situation [V-doc: map row].
- **Use:** using idioms naturally.
- **Pitfalls:** Over-using one idiom; idioms outside their register [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** conversation with idiom prompts; mastery is three natural uses.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `irony-and-understatement`
*C1 · phrasing*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`expressive-intonation`) in this situation [V-doc: map row].
- **Use:** teasing, irony, understatement.
- **Pitfalls:** Irony read literally, or literal statements read as irony [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** recognition (choose the intended meaning of an attested clip line); recall is typing a short plain paraphrase of the intended meaning; mastery is four of five recognised and two recalled, on two days.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `steering-a-discussion`
*C1 · phrasing*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`facilitating-a-discussion`) in this situation [V-doc: map row].
- **Use:** guiding a group with questions and summaries.
- **Pitfalls:** Summaries that drop the polite forms [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** moderation tasks; mastery is one steered discussion.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `storytelling-and-anecdote`
*C1 · phrasing*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`sequencing-a-story`) in this situation [V-doc: map row].
- **Use:** timing, voices, teret-style openings as labels.
- **Pitfalls:** Finite verbs instead of converb chains; no timing [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** typed anecdote (or **Talk scene**) of 6–10 clauses. Observable criteria: an opening frame, at least three events in order with converb chains or ከዚያ/በኋላ, one reported line with አለ, a closing line; frontier model with a second-model cross-check.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `synthesis-of-sources`
*C1 · phrasing*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`relaying-detailed-arguments`) in this situation [V-doc: map row].
- **Use:** combining several sources.
- **Pitfalls:** Sources quoted without reporting verbs [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** two-source synthesis; mastery is an accurate combined account.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `wordplay-and-humour`
*C1 · phrasing*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`irony-and-understatement`) in this situation [V-doc: map row].
- **Use:** puns and jokes in comedy and social media.
- **Pitfalls:** Puns explained rather than played; wax and gold missed [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** explain-the-joke items; mastery is three explained.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `written-cohesion`
*C1 · phrasing*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`structuring-an-argument`) in this situation [V-doc: map row].
- **Use:** reference, ellipsis and connectors across long texts (ይህም, ሲሆን chains).
- **Pitfalls:** Repeating nouns where Amharic uses ይህም and ellipsis; over-long ሲሆን chains [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** cohesion-repair tasks; mastery is a cohesive paragraph.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `wax-and-gold`
*C1 · phrasing*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`wordplay-and-humour`) in this situation [V-doc: map row]; forms named in the map: ሰምና ወርቅ [I].
- **Use:** ሰምና ወርቅ, a surface and a hidden meaning in poetry, songs and speech [V-doc: map].
- **Pitfalls:** Register boundary: recognition only; only cited or attested lines. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** explain-both-meanings items; no production.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: [I]; map example forms: ሰምና ወርቅ [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `register-switching`
*C1 · register*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`code-switching-awareness-am`, `formal-register`) in this situation [V-doc: map row].
- **Use:** formal, everyday, mixed and street registers.
- **Pitfalls:** Mixing Ge'ez-layer words into street register, or slang into formal register [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** rewrite across registers; mastery is two correct rewrites.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `online-tone-and-register`
*C1 · register*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`online-collaboration`) in this situation [V-doc: map row].
- **Use:** public comments, private chats, work groups.
- **Pitfalls:** Familiar forms in public comments to strangers [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** tone-adjustment tasks; mastery is three accepted rewrites.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `strong-language-awareness`
*C1 · register*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`register-switching`) in this situation [V-doc: map row].
- **Use:** insults and taboo words and their weight.
- **Pitfalls:** Register boundary: recognition only; never produced in tasks. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** weight-rating items; mastery is correct ranking.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `literary-and-journalistic-register`
*C1 · register*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`headline-news-style-am`) in this situation [V-doc: map row].
- **Use:** editorials, columns, novels.
- **Pitfalls:** Producing literary forms in speech [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** style-identification; mastery is 80%.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `addis-street-slang`
*C1 · register*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`register-switching`) in this situation [V-doc: map row]; forms named in the map: አራዳ [V-att: FineWeb-2 `amh_Ethi` sample, via map].
- **Use:** arada slang of young Addis speakers (አራዳ [V-doc: map]).
- **Pitfalls:** Register boundary: recognition only; attested items only. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** meaning-choice items; no production.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: [I]; map example forms: አራዳ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].


## C2

### `geez-and-archaic-forms-recognition`
*C2 · grammar*
- **Form:** Ge'ez phrases in services and songs, older literary forms [V-doc: map].
- **Use:** recognition only; needs the FE-21 recognition-only exemption.
- **Pitfalls:** reading Ge'ez words as Amharic.
- **Teach and prove:** recognition items; mastery is identifying Ge'ez phrases in four of five.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: [I]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `connotation-and-nuance`
*C2 · vocabulary*
- **Form:** Scope: fine shades of meaning. Frequency band: lemma ranks 7,501–10,000+ of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Fine shades of meaning and connotation [V-doc: map row].
- **Pitfalls:** Connotations are checked against an answer set, never invented [V-doc: interim notes, review B8]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** connotation judgements: choose the word with the stated register or shade from 3–4 near-synonyms (recognition, 80% on a set of 10); recall is typing the near-synonym that fits a given register; on two days.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `rare-and-literary-lexicon`
*C2 · vocabulary*
- **Form:** Scope: literature, qene poetry, older texts (ቅኔ [V-doc: map]). Frequency band: lemma ranks 7,501–10,000+ of `docs/curriculum/frequency/am.md` (the level band; hand-pinned items regardless of rank).
- **Use:** Words of literature, qene poetry and older texts [V-doc: map row].
- **Pitfalls:** Literary and qene words are recognised in their source; producing them in speech sounds archaic [I]. Homophone spellings (ሥ/ስ, ሀ/ሐ/ኀ, አ/ዐ) are both correct and are never marked wrong, while a different row or order is a different word; unwritten gemination can hide which word is meant; nouns for people take gendered agreement [V-doc: map, "Proving content and grading notes" item 2; I].
- **Teach and prove:** recognition in texts; mastery is reading a literary passage with gloss help.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); map example forms: ቅኔ [V-att: FineWeb-2 `amh_Ethi` sample, via map]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `prosody-for-precision`
*C2 · pronunciation*
- **Form:** stress, melody and timing for fine distinctions.
- **Use:** Using stress, melody and timing to make fine distinctions [V-doc: map row].
- **Pitfalls:** all: English-style emphatic stress instead of word order, clefts and clitics [I].
- **Teach and prove:** shadowing; no gate. Scoring: not scored today. Minimal pairs: none lexical; focus contrasts as in `focus-and-sentence-stress-am` [I]. Full entry in `docs/curriculum/phonology/am.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `regional-accents`
*C2 · pronunciation*
- **Form:** Gojjam, Gondar, Wollo, rural northern Shewa (e.g. Menz; not the urban Shewa model), and L2 Amharic [V-doc: map].
- **Use:** Recognising Gojjam, Gondar, Wollo and rural northern Shewa (e.g. Menz) speech and Amharic spoken as a second language; recognition only [V-doc: map row].
- **Pitfalls:** all: treating regional forms as errors; assuming one pronunciation for all Amharic [I].
- **Teach and prove:** accent identification; mastery is answering four of five content questions on regional clips, on two days. Scoring: recognition only. Minimal pairs: regional against Addis forms, only from cited or attested sources [I]. Full entry in `docs/curriculum/phonology/am.md`.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); WP dialect list [V, secondary]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `allusion-and-wordplay`
*C2 · phrasing*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`wax-and-gold`) in this situation [V-doc: map row].
- **Use:** allusions to scripture, history, songs, films.
- **Pitfalls:** Missing scriptural allusions; explaining them as one faith's [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** explain-the-allusion items; mastery is three explained.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `building-consensus`
*C2 · phrasing*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`steering-a-discussion`) in this situation [V-doc: map row].
- **Use:** guiding a group to agreement.
- **Pitfalls:** Pressing for agreement without face-saving forms [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** **Talk scene** with two simulated speakers. Observable criteria: summarises each position, names the shared point, proposes one compromise with a jussive (let's), checks agreement with a question; frontier model with a second-model cross-check.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `explaining-how-a-text-works`
*C2 · phrasing*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`synthesis-of-sources`) in this situation [V-doc: map row].
- **Use:** a text's slant, register, irony.
- **Pitfalls:** Judging slant by the learner's own culture's cues [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** analysis tasks; mastery is an accurate analysis.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `fine-modification`
*C2 · phrasing*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`hedging-and-nuance`) in this situation [V-doc: map row].
- **Use:** precise qualification and degree.
- **Pitfalls:** Degree words stacked; checked against an answer set [V-doc: review B8]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** rewrite-with-precision tasks: given a plain statement and a target degree, add the matching qualifier from the taught set (degree words, hedges, ብቻ/እንኳ type); mastery is three correct typed rewrites, checked against the item's answer set.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `genre-conventions`
*C2 · phrasing*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`written-cohesion`) in this situation [V-doc: map row].
- **Use:** letters, reports, speeches, eulogies, wedding speeches.
- **Pitfalls:** Transferring the learner's own letter and speech formulas [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** genre writing; mastery is one accepted text per genre tested.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `managing-online-friction`
*C2 · phrasing*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`online-tone-and-register`) in this situation [V-doc: map row].
- **Use:** calming conflict, hostile comments.
- **Pitfalls:** Answering hostility in kind; familiar forms to strangers [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** typed de-escalation reply to a hostile comment. Observable criteria: no insult or sarcasm, acknowledges the poster's point, polite or neutral address, one de-escalating move (offer to continue privately, correct a fact neutrally); frontier model with a second-model cross-check.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `self-repair-and-restructuring`
*C2 · phrasing*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`reformulating`) in this situation [V-doc: map row].
- **Use:** restructuring mid-sentence smoothly.
- **Pitfalls:** Restarting the whole clause instead of repairing [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** typed items that interrupt a sentence and ask the learner to restart it with ማለቴ or a reformulation marker and a grammatical new frame; **Talk scene** for the spoken version. Observable criteria: the repair marker, a complete clause after it, agreement intact. Fluency itself is not scored.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `social-meaning-of-variation`
*C2 · register*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`register-switching`) in this situation [V-doc: map row].
- **Use:** what accent, mixing and slang say about a speaker.
- **Pitfalls:** Treating regional or mixed speech as wrong [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** speaker-profile items; mastery is 80%.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `institutional-and-diplomatic-register`
*C2 · register*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`professional-writing-register`) in this situation [V-doc: map row].
- **Use:** parliament, diplomacy, ceremony.
- **Pitfalls:** Everyday words where Ge'ez-layer formal words are expected [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** speech recognition and a formal address; mastery is an accepted address.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `cross-cultural-mediation`
*C2 · register*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`explaining-cultural-references`) in this situation [V-doc: map row].
- **Use:** between regions, faiths, generations, and Ethiopia and the diaspora.
- **Pitfalls:** Assuming one faith, region or generation speaks for all [I]. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** mediation scenarios; mastery is a balanced mediation.
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: CEFR (shared id); interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

### `regional-varieties-recognition-am`
*C2 · register*
- **Form:** No fixed form of its own: it uses the frames of its prerequisites (`regional-accents`) in this situation [V-doc: map row].
- **Use:** regional words and forms in songs and regional media (Gojjam, Gondar, Wollo, rural northern Shewa) [V-doc: map].
- **Pitfalls:** Register boundary: recognition only. Familiar you to an elder or stranger where `polite-you-ersso` applies, or the wrong gender ending for the person addressed (`gender-in-verbs-and-address`); word-for-word transfer of the learner's own frame order (en, es, fr, pt-BR, zh-Hans: verb before object; all: a connector before every clause; hi is verb-final like Amharic) [V-doc: map contrast notes; I].
- **Teach and prove:** recognition items (choose the standard equivalent of a regional form); mastery is four of five, on two days. ---
- **Sources:** Map row [V-doc: `docs/curriculum/am.md`]: WP [V, secondary]; Leyu dialect datasets [V]; interim notes block (9 Dec 2026), reviewed in `docs/curriculum/reviews/am.md` [V-doc].

---

## Open questions and owner decisions

1. **Primary source order** (superseded in part by the migration: the primary is now FLEURS `am_et`, CC BY 4.0,
   and FineWeb-2 a companion pending the owner; `frequency/am.md`, `reviews/am.md` M1). The interim notes and, since the resolver pass, the map's "Vocabulary targets
   per level" make spam-filtered FineWeb-2 the interim primary ranking source;
   `docs/languages/am.md` §2.1 still says web text is "never the ranking source" and puts WAXAL
   first among third-party seeds. The reason is today's measurement (WAXAL's counts look like
   prompted description speech). The owner should confirm, and the brief be updated (not edited by
   session 8).
2. **README index row.** `docs/curriculum/README.md` lists am as 70 | 42 | 33 | 27 | 21 | 16 | 209;
   after today (resolver re-level and the migration's `confusable-verbs-am` included) it is 71 | 48 | 36 | 27 | 21 | 16 | 219. Session 8 may not edit that file.
3. **New concepts' forms and readings:** counts are [V computed]; glosses and analyses are [I],
   especially the aspectual auxiliaries (corrected by the resolver: experiential converb + ዐወቀ,
   inferential converb + ኖረ; whether ዋለ/አደረ belong), the clitics -ስ and -ማ, verb type labels
   A/B/C, and condolence formulas. The resolver's corrections (ሳ- without -ም, ቢ- as the general
   if, ቢ- … ኖሮ … ነበር, 1sg አል-, polite 3pl agreement with ነዎት and -ዎ, ሆነ as the suppletive
   copula, the multiplicative numerals) are also [I] and need a page reading of Leslau 1995 or
   2000.
4. **Answering negative yes/no questions:** which answer word confirms a negative statement.
5. **Contours** for questions, focus and lists (`question-intonation`, `focus-and-sentence-stress-am`):
   need a published phonetic source or measured audio.
6. **HornMorpho licence file** to be opened at the source (GitHub refused the request today), and
   the GPL-3.0 server-only reading confirmed by the lawyer.
7. **Strong language timing:** comedy clips expose learners to insults before C1; keep
   `strong-language-awareness` at C1 with clip warnings, or add an earlier awareness note.
8. **Leipzig Corpora Collection** Amharic lists and their licence remain unverified.
9. **Map judgement calls 1–12** remain open; no native speaker is available, so each needs a
   published source or stays [I]. The brief's proposal of a paid one-off linguist review is an
   owner decision, not assumed here.
10. **FE-21 exemption** for the recognition-only grammar concepts
    `geez-and-archaic-forms-recognition` and `frequentative-stems`; `recognitionOnlyIds` must list
    all 11 recognition-only ids when Amharic is wired.
11. **Level placements against a published learner sequence** (review A15): Leslau 2000's lesson
    order, an FSI or DLI Amharic course, or the Ethiopian MoE Amharic-as-second-language syllabus,
    each opened and tagged [V]. Until then the order is *(judgement)*.
12. **Sound concepts gated by script concepts** (review B11): `seven-vowels-am`,
    `ejective-consonants`, `gemination-contrast` and `labialised-consonants-am` depend on their
    script concepts, which delays listening work for heritage learners who cannot read fidel.
    Removing a prerequisite is outside this pass; the owner decides. Meanwhile the planner may
    schedule their listening items as practice before the script concept is proved.
13. **Amharic grader quality** for the B2–C2 "rated" criteria: the brief puts Amharic LLM quality
    at the tier-3 process; validate the frontier-model grader against a small hand-checked set
    (AI-only, two models agreeing) before these criteria count for mastery.
14. **Count the CC BY check columns:** Leyu and BDU transcripts (spoken) and the CC BY ASb, Global
    Storybooks and StoryWeaver Amharic texts (learner); compare their top-1,000 with filtered
    FineWeb-2 as was done for WAXAL.
15. **WAXAL collection protocol:** read the WAXAL paper to confirm or reject the
    prompted-description reading of its `amh` counts.
16. **Counsel:** combining ODC-By and CC BY-SA data in one derived database; whether a bundled rank
    table should exist at all (the map keeps ranks server-side).
17. **Calendar at A1** (review B9): `ethiopian-time-and-calendar` stays a prerequisite of
    `days-months-seasons` (no prerequisite removed in this pass) but its A1 mastery is now light;
    the owner may still drop the prerequisite.

Each item above is an owner row in `docs/curriculum/reviews/am.md` (Disagreement log) and a judgement
call in the map (calls 13–26).

---

## Sources

- Added in the migration (9 December 2026): FLEURS (https://huggingface.co/datasets/google/fleurs, commit
  `70bb2e84b976b7e960aa89f1c648e09c59f894dd`, `license: cc-by-4.0`), `data/am_et/{train,dev,test}.tsv` counted [V
  computed]; CC BY 4.0 legal code https://creativecommons.org/licenses/by/4.0/legalcode.en [V]; ODC-By 1.0 §3.1
  re-read [V]; Wikipedia *Amharic*, "Phonology" (https://en.wikipedia.org/wiki/Amharic) [V, secondary].
- WAXAL dataset card: https://huggingface.co/datasets/google/WaxalNLP (README fetched 9 December
  2026) [V]; the 25 labelled `data/ASR/amh/*.parquet` files read by HTTP range requests (columns
  `id`, `speaker_id`, `transcription`, `gender` only) and counted the same day [V computed].
- FineWeb-2 dataset card: https://huggingface.co/datasets/HuggingFaceFW/fineweb-2 (README fetched
  9 December 2026) [V]; `data/amh_Ethi/test/000_00000.parquet` downloaded and counted the same day
  [V computed]. Nothing from either dataset is stored in the repository.
- ODC-By 1.0 licence text: https://opendatacommons.org/licenses/by/1-0/ (opened 9 December 2026) [V].
- Common Crawl terms of use: https://commoncrawl.org/terms-of-use (opened 9 December 2026) [V].
- wordfreq README: https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md (fetched
  9 December 2026) [V].
- FrequencyWords README: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md
  (fetched 9 December 2026) [V]; `content/2018/am/am_50k.txt` returned HTTP 404 [V].
- Leipzig Corpora Collection, Amharic download page: https://wortschatz.uni-leipzig.de/en/download/Amharic
  (anti-bot page only, 9 December 2026).
- Leyu Amharic Addis Ababa dialect, Hugging Face API metadata:
  https://huggingface.co/api/datasets/leyu-amharic/leyu-amharic-addis-ababa-dialect (`cc-by-4.0`,
  read by the resolver 9 December 2026) [V].
- BDU Amharic ASR, Hugging Face API metadata: https://huggingface.co/api/datasets/chappM/amharic-bdu-asr
  (`cc-by-4.0`, read by the resolver 9 December 2026) [V].
- Re-checked by reviewer B on 9 December 2026 (reported, not re-opened by the resolver): the
  FineWeb-2 README (https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/raw/main/README.md),
  ODC-By 1.0 §4.2–4.4, the Common Crawl terms of use §1–3, and the WAXAL README
  (https://huggingface.co/datasets/google/WaxalNLP/raw/main/README.md).
- HornMorpho: https://github.com/hltdi/HornMorpho (not reachable from this session today; licence
  and version from `docs/languages/am.md` S17) [V-doc].
- Okiri documents [V-doc]: `docs/curriculum/am.md` (map, incl. its FineWeb-2 counts, Wikipedia
  reading and gemination dataset cards of 8 December 2026), `docs/curriculum/can-do.md`,
  `docs/curriculum/README.md`, `docs/curriculum/notes/README.md`, `docs/languages/am.md`,
  `docs/content-sources/by-language/african-creole.md` §10, `docs/vocabulary-frequency-plan.md` §1,
  `docs/non-latin-foundation.md`.
- From knowledge, not checked in this session [I]: Leslau, W. (1995). *Reference Grammar of
  Amharic*; Leslau, W. (2000). *Introductory Grammar of Amharic*; Appleyard, D. (1995).
  *Colloquial Amharic*; Kane, T. L. (1990). *Amharic-English Dictionary*.
