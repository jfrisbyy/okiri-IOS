# Tagalog / Filipino (tl): grammar and usage notes

```gate
language: tl
concepts: 217
written_by: session 8 author agent 2026-12-09 (interim notes); resolver 2026-12-09; migrated to STANDARD §2.2 by session 8 migration agent 2026-12-09
```

**Status:** migrated, session 8 (languages B), 9 December 2026, to `docs/languages/STANDARD.md`
§2.2. **AI only:** no native speaker or Filipino linguist has reviewed these notes, and none is
assumed or promised. Two independent AI reviewers checked the interim draft and a resolver
applied the accepted findings (`docs/curriculum/reviews/tl.md`). The migration changed the
format, not the substance: each interim block became the five standard fields, and a
**Sources** field was added from the map's source column.

**Where the rest of the interim file went.**
- The completeness check (old §1) is now the map's `## Completeness checklist` coverage block
  (`docs/curriculum/tl.md`, STANDARD §3.4).
- The pronunciation, tone and phoneme notes (old §3) are now `docs/curriculum/phonology/tl.md`.
- The frequency vocabulary plan (old §4) is now `docs/curriculum/frequency/tl.md`. Its primary
  source changed in the migration (FineWeb-2 is not in the STANDARD licence set); see that file.
- The open questions (old §5) are owner rows in the review file's disagreement log and the map's
  "Judgement calls to verify" (calls 12–22). The old sources list (old §6) is split between the
  phonology and frequency files and the map's Sources.

**Variety taught** (map header): Manila Tagalog-based Filipino as spoken, spelled to the KWF
rules (*Ortograpiyang Pambansa*, *Manwal sa Masinop na Pagsulat*) without accent marks, with
Taglish (Tagalog–English mixing) taught as a real register. Southern Tagalog (Batangas,
Quezon), Bulacan and Marinduque forms, Tagalog spoken by first-language speakers of other
Philippine languages, deep or purist Tagalog, conyo and youth slang are recognition only.

**Evidence tags** (STANDARD ground rules): [V] read at a named source with the date;
[V, secondary] read through a secondary summary (Wikipedia); [V-doc] from another Okiri
document (named); [V computed] computed from a named file; [I] the author's knowledge,
unchecked; *(judgement)* a placement or policy choice. **Every linguistic statement in an entry
not tagged otherwise is [I]**: the forms come from the map, whose own forms are [I] unless the
map tags them [V, secondary: KWF via Wikipedia]. No Tagalog example sentences appear in this
file: only markers, particles, affixes, function words, citation forms and pattern labels
(`can-do.md` §3; the label ruling is in the review file, log D4).

**Field mapping used in the migration.** Grammar: Form, Meaning and use → Use, Typical errors →
Pitfalls, Teach and test → Teach and prove. Vocabulary: Scope and Size and band → Form, the map
description → Use, Entry data and Teach and test → Teach and prove; the vocabulary **Pitfalls**
were written in the migration (new, [I]; review file, post-review changes). Pronunciation:
Contrast → Form, the map description → Use, Typical errors → Pitfalls, Teach and test plus
Scoring (and the glottal stop's phrase-position note) → Teach and prove. Phrasing and register:
Frame by label → Form, Situation → Use, Register boundary → Pitfalls.

**Counts.** The map has **217** concepts (A1 55, A2 53, B1 43, B2 28, C1 22, C2 16); this
file has one entry per id, in map order (level, then grammar, vocabulary, pronunciation,
phrasing, register, as the implementation list orders them).

**Default mastery and evidence rule** (resolver, 9 Dec 2026, review B4; applies to every block
unless the block says otherwise) *(judgement)*:
- **Threshold.** A block's mastery line must be met on two separate days. Where a block names
  no number, the default is 8 of 10 items correct across the item types it names.
- **Item types.** Only the types the app has: multiple choice, typed fill-blank, transform, tile
  ordering, listening choice, and LLM-rubric writing items. "Rated X" (precise, natural,
  appropriate, effective, cohesive) means a score at the block's level on that criterion of
  the shared CEFR-band rubric (range, accuracy, coherence, register, task, mediation), scored
  by the AI judge, with no error that changes meaning. No human rater is assumed.
- **Speaking.** Tagalog has no live learner recogniser routed yet (`docs/curriculum/phonology/tl.md`, Speech technology notes). Until one is, a spoken
  task is done as typed turns, and a timed task becomes a typed text of similar length (about
  100 words per spoken minute). Say-it items count only once a recogniser is routed.
- **Feed path.** A correct comprehension check on a feed clip that contains the concept's
  listed forms, or a tap-to-learn on one of them followed by a correct recall at the next
  review, counts as one recognition item. Feed evidence alone can complete a recognition-only
  concept; a productive concept also needs at least one productive item. Feed-captured gaps
  are never prerequisite-blocked, so this is the main path for heritage learners.
- **Recognition-only concepts:** 8 of 10 comprehension items; no production is asked.

---

## A1

55 concepts, in map order.

### `predicate-first-order`
- **Form:** predicate (noun, adjective, verb or pronoun) + topic phrase (*ang*/*si* phrase or a topic pronoun); no copula word.
- **Use:** the neutral clause shape of speech in every register; the topic is what the clause is about, usually definite. *Ay* order is the marked alternative (`ay-inversion`).
- **Pitfalls:** en, es, pt-BR, fr: subject first and an inserted "be" word; hi: predicate at the end; zh-Hans: topic-first habit carried over without *ay*.
- **Teach and prove:** a two-slot frame (predicate | topic) with nouns and adjectives before verbs. Recognition (reorder tiles), recall (fill the predicate slot), productive (describe a photo). Mastery: three predicate types placed first with no copula.
- **Sources:** S&O72 ch. 2 [I]; K93 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `ang-topic-marker`
- **Form:** *ang* before common nouns; *mga* (said *manga*) for plural; *ang mga* together.
- **Use:** marks the topic, which is definite or specific; with a non-actor-focus verb the *ang* phrase is the object (A2). Plural is optional when context shows it.
- **Pitfalls:** en, fr, es: reading *ang* as "the" and putting it on every noun, including predicate nouns; leaving *mga* off, or putting it on numbers.
- **Teach and prove:** contrast an *ang* phrase with a bare predicate noun; tap the topic in heard clauses. Recognition first, then production in identity and description frames. Mastery: correct *ang* vs no marker in ten mixed items.
- **Sources:** S&O72 ch. 2 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `ng-marker`
- **Form:** *ng*, pronounced *nang*; written as a separate two-letter word.
- **Use:** possessor after the noun; non-topic actor and non-topic (often indefinite) object; the object after *gusto*, *may* chunks and actor-focus verbs.
- **Pitfalls:** everyone: *sa* or *ang* for an indefinite object; reading *ng* as /ng/ (`spelling-ng-mga`); hi speakers map it to a single case postposition and over-use it.
- **Teach and prove:** possession first (highest transparency), then object after actor-focus verbs. Role-sorting (owner / thing) on heard phrases. Mastery: chooses *ng* vs *sa* vs *ang* for possessor and indefinite object.
- **Sources:** S&O72 ch. 2 [I]; H05 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `sa-marker`
- **Form:** *sa* before common nouns; *nasa* (be at); *nasaan* (where is).
- **Use:** place, direction, goal, recipient and definite non-topic objects; *nasa* + place is the locative predicate.
- **Pitfalls:** en, es, fr: only "in/at" meaning learnt, missing recipient and definite-object uses; confusion of *nasa* (location) with *may* (existence).
- **Teach and prove:** place first, then recipient, then definite object at A2. Item types: pick the marker for a scene; answer a *nasaan* question with *nasa*. Mastery: *sa* across three roles.
- **Sources:** S&O72 ch. 2 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `personal-name-markers`
- **Form:** *si* (topic), *ni* (possessor/actor), *kay* (*sa*-type); plural *sina*, *nina*, *kina*.
- **Use:** personal names, and kin titles used as names, take these instead of *ang/ng/sa*. The plural forms mean "X and company".
- **Pitfalls:** *ang* before a name; *sa* before a name instead of *kay*; *ni* vs *ng* confusion in spelling.
- **Teach and prove:** introductions and family photos; marker choice for a name in three roles. Recognition of *sina* groups in listening. Mastery: six of six marker choices with names.
- **Sources:** S&O72 ch. 2 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `ang-pronouns`
- **Form:** *ako, ikaw/ka, siya, kami, tayo, kayo, sila*; *ka* is the short (clitic) form, *ikaw* the full form.
- **Use:** topic pronouns. *Siya* is he and she. *Ikaw* starts a clause or stands alone; *ka* follows the first word.
- **Pitfalls:** en, es, fr, pt-BR, hi: looking for a gendered third person; *ka* clause-initially; *ikaw* after the verb.
- **Teach and prove:** full forms in short answers, *ka* in frames after the predicate. Test position choice (*ka* vs *ikaw*) and pronoun recognition in fast speech. Mastery: correct form in both positions.
- **Sources:** S&O72 ch. 3 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `inclusive-exclusive-we`
- **Form:** *tayo* / *natin* / *atin* (with the listener) vs *kami* / *namin* / *amin* (without). *kita* as the dual "you and I" is rare and recognition only; the frequent *kita* is the *ko* + *ka* portmanteau (`ng-pronouns`).
- **Use:** every "we" chooses; *kami* to a listener excludes them socially; *tayo* is also the hortative "let's".
- **Pitfalls:** en, es, fr, pt-BR and hi lack the split, so learners default to *kami*; zh-Hans speakers may know the colloquial 咱们/我们 split (not used by every speaker), a positive transfer [I].
- **Teach and prove:** picture scenes with the listener inside or outside the group. Choose the form; produce it in *let's* invitations. Mastery: 8 of 10 scene choices.
- **Sources:** S&O72 ch. 3 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `ng-pronouns`
- **Form:** *ko, mo, niya, namin, natin, ninyo/niyo, nila*. Portmanteau *kita* = *ko* (I, actor) + *ka* (you, topic): *ko ka* never occurs; *ko* + *kayo* stays two words [I; S&O72].
- **Use:** possessor after the noun; non-topic actor after an object-focus verb (A2) and after *gusto*-type pseudo-verbs. *kita* is among the most frequent clitics in speech (loving, helping, seeing, waiting for "you" with an "I" actor) and is met first as a chunk.
- **Pitfalls:** using *ako* where *ko* is needed after *gusto*; placing *ko* before the noun; *ko ka* for *kita*; *niyo* vs *ninyo* register (both accepted, *niyo* spoken).
- **Teach and prove:** possession first; *gusto* + *ko/mo* as a chunk; *kita* as a chunk at A1, productive once `in-object-focus` (A2) is known; actor role later. Item types: replace a name with a pronoun; choose *ako* vs *ko*; choose *kita* vs *ko kayo*. Mastery: 8 of 10 possession, *gusto* and *kita* frames without error.
- **Sources:** S&O72 ch. 3 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `sa-pronouns`
- **Form:** *akin, iyo, kaniya/kanya, amin, atin, inyo, kanila*; before a noun with the linker (*aking*, *iyong*).
- **Use:** possession before the noun, "mine/yours" as a predicate, and after *sa*/*para sa*.
- **Pitfalls:** confusing pre-posed *iyong* (your) with the demonstrative-derived *iyong*/*yung*; forgetting the linker before the noun.
- **Teach and prove:** contrast post-posed *ko* with pre-posed *aking*; predicate "mine" in a who-owns-it game. Mastery: three uses (pre-posed, predicate, after *para sa*).
- **Sources:** S&O72 ch. 3 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `linker-na-ng`
- **Form:** *-ng* after a vowel, *-g* after *n*, separate *na* after other consonants.
- **Use:** joins any modifier and its head in either order (adjective + noun, numeral + noun, later relative clauses and complement clauses).
- **Pitfalls:** en, zh-Hans: omitting it; everyone: *na* after a vowel; confusing linker *na* with the particle *na* (already).
- **Teach and prove:** adjective + noun in both orders; numeral + noun. Item types: attach the right allomorph; spot the missing linker. Mastery: correct allomorph in ten phrases.
- **Sources:** S&O72 ch. 3 [I]; K93 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `ma-adjectives`
- **Form:** *ma-* + root and bare-root adjectives; plural adjective with reduplicated syllable (recognition); linker on either side of the noun.
- **Use:** describing people, food and places; as predicates (first slot) or modifiers.
- **Pitfalls:** adding *ma-* to bare-root adjectives; omitting the linker; English adjective order assumed fixed.
- **Teach and prove:** opposites in pairs; predicate use before attributive use. Mastery: describe a picture with three adjectives as predicate and modifier.
- **Sources:** S&O72 ch. 4 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `ang-exclamatives`
- **Form:** *ang* + adjective root (the *ma-* dropped), optionally + *ng* + noun.
- **Use:** "how hot / how pretty" reactions; among the most frequent evaluative frames in vlogs and talk [I, to be confirmed by the frequency list].
- **Pitfalls:** keeping *ma-* (reads as a topic noun phrase, not an exclamation); flat intonation.
- **Teach and prove:** chunk first from feed clips; contrast *ang* + root (exclamation) with *ang* + *ma-* adjective + noun. Item types: react to a picture; recognise in audio. Mastery: five spontaneous exclamations in reaction tasks.
- **Sources:** S&O72 ch. 4 [I]; frequency (judgement) (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `demonstratives-tl`
- **Form:** *ito / iyan / iyon* (topic), *nito / niyan / niyon* (*ng*), *dito / diyan / doon* (*sa*, place); spoken *'to, 'yan, 'yun*; locative-existential *nandito / nandiyan / nandoon* (formal *narito / nariyan / naroon*) for "is here / there"; *heto, ayan, ayun* (here it is) for recognition. Manner series *ganito* etc. in `manner-demonstratives-tl` (A2).
- **Use:** three-way distance: near speaker, near listener, far from both. The *nandito* series answers *nasaan* for people and things where *nasa* + noun does not fit pronouns and deixis.
- **Pitfalls:** en, es, fr: two-way system assumed, *iyan* vs *iyon* misused; *dito* for "is here" (needs *nandito*); chat forms not recognised.
- **Teach and prove:** pointing games with speaker and listener positions; where-is answers. Item types: choose the form for a scene; recognise contractions in audio. Mastery: correct distance choice in 8 of 10, and 8 of 10 *nandito*-series answers.
- **Sources:** S&O72 ch. 3 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `existential-may-wala`
- **Form:** *may* directly before a noun or verb; *mayroon*/*meron* with the linker or before a clitic; *wala* + linker for absence.
- **Use:** there is / have; there isn't / don't have. *Meron* and *wala* are full answers.
- **Pitfalls:** a linker after *may*; *may* before a pronoun clitic (needs *mayroon/meron*); *hindi* instead of *wala* for absence.
- **Teach and prove:** shop and fridge scenarios; short answers *meron / wala*. Item types: fill *may* vs *meron*; choose *wala* vs *hindi*. Mastery: correct in the shop role-play.
- **Sources:** S&O72 ch. 6 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `negation-hindi-huwag`
- **Form:** *hindi* (spoken *'di*) before the predicate; *wala* for existence and having; *huwag* (spoken *'wag*) + linker for commands.
- **Use:** three negators by clause type; *hindi* pulls short pronouns forward (`clitic-pronoun-position`).
- **Pitfalls:** *hindi* for absence; *hindi* in commands; missing linker after *huwag*.
- **Teach and prove:** one negator per clause type, then a mixed sort. Item types: choose the negator; negate a heard statement. Mastery: 9 of 10 negator choices.
- **Sources:** S&O72 ch. 6 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `clitic-pronoun-position`
- **Form:** short pronouns (*ko, mo, ka, ako, siya, ...*) follow the first word of the clause: after *hindi*, a question word, *gusto* and similar words, before the verb.
- **Use:** obligatory in speech and writing; the source of the most frequent learner word-order errors.
- **Pitfalls:** en, es, fr, pt-BR, hi: pronoun left after the verb in negative or question clauses; es speakers sometimes transfer clitic-before-verb correctly by accident.
- **Teach and prove:** chunk the commonest negative and question frames first, then generalise. Item types: tile ordering; error spotting; spoken production after *hindi*. Mastery: correct position in five frame types.
- **Sources:** S&O72 ch. 6 [I]; K93 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `um-verbs-aspect`
- **Form:** infix *-um-* after the first consonant; prefix *um-* on vowel-initial roots [I; S&O72]; four forms: infinitive/command (*-um-*), completed (*-um-*), ongoing (*-um-* + CV reduplication), contemplated (CV reduplication, no *-um-*).
- **Use:** actor focus with intransitive and many transitive verbs; aspect (begun or not, finished or not), not tense.
- **Pitfalls:** everyone: reading contemplated as "future" and ongoing as "present" only; zh-Hans and en: infix placement; reduplicating the wrong syllable.
- **Teach and prove:** a timeline grid (begun? finished?) before tense words; form drills on five roots. Item types: choose the form for a time phrase; build forms from a root. Mastery: four forms of new roots, and the right form for a context.
- **Sources:** S&O72 ch. 5 [I]; H05 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `mag-verbs-aspect`
- **Form:** *mag-* (infinitive/contemplated base), *nag-* (completed), *nag-* + CV reduplication (ongoing), *mag-* + CV reduplication (contemplated).
- **Use:** actor focus for many everyday activities and for English roots (`english-words-tagalog-grammar`).
- **Pitfalls:** reduplicating *mag* instead of the root's first syllable; mixing *-um-* and *mag-* on one root (`um-mag-contrast`, B1).
- **Teach and prove:** same aspect grid as `um-verbs-aspect`, then mixed sets. Mastery: correct four forms and the right affix for the core roots.
- **Sources:** S&O72 ch. 5 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `pseudo-verbs-gusto`
- **Form:** two sets [I; S&O72]. *gusto, ayaw, kailangan* (formal *ibig*, *nais*) + *ng*-actor + infinitive or noun (linker on the actor pronoun before an infinitive). *puwede/pwede* (formal *maaari*) and *dapat*: the actor takes the form the next verb's focus requires, the *ang*-form + linker before an actor-focus infinitive and the *ng*-form before an object-focus one (from A2). Linker on the pseudo-verb when no actor is expressed.
- **Use:** want, not want, need, can/may, should. They do not inflect for aspect.
- **Pitfalls:** the wrong actor set for the pseudo-verb, both ways: *ako* after *gusto* (en, es, fr, pt-BR) and *ko* after *puwede*/*dapat* with an actor-focus verb (over-generalising the *gusto* rule); inflecting the following verb for aspect; English-order *I want* calques.
- **Teach and prove:** chunk *gusto ko* / *ayaw ko* + noun first (needs only `ng-pronouns`); then *puwede* / *dapat* + *ang*-pronoun; infinitives after `um-verbs-aspect`, at first as chunks of the commonest roots. Item types: complete want/need/can frames; choose *ako* vs *ko* by pseudo-verb; respond to offers. Mastery: 8 of 10 frames with the right actor set, both sets tested.
- **Sources:** S&O72 ch. 5 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `yes-no-questions-ba`
- **Form:** rising intonation; optional clitic *ba* in second position; answers *oo*, *opo* (respect), *hindi*.
- **Use:** *ba* is frequent but droppable in speech; with respect the answer is *opo*/*hindi po*.
- **Pitfalls:** *ba* sentence-final after a long clause (it is a clitic); answering *oo* to elders.
- **Teach and prove:** pair with `question-intonation` and `po-opo-respect`. Item types: insert *ba*; choose the answer word by addressee. Mastery: forms questions with and without *ba* correctly.
- **Sources:** S&O72 ch. 6 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `question-words-tl`
- **Form:** *ano, sino, kanino, saan, kailan, bakit, paano, ilan, magkano, alin, nasaan*; *gaano* + *ka-* + adjective root (how big, long, far; the same *ka-* degree base as *kasing-* in `comparatives-mas`); often followed by *ang* (cleft) and attracting clitics.
- **Use:** *saan* (where, events and directions) vs *nasaan* (where is X); *ilan* (how many) vs *magkano* (how much money); *kanino* (whose, to/for whom) is the *sa*-form of *sino* (`sa-pronouns`, `personal-name-markers`); *gaano* frames degree and duration questions (`time-frequency-tl`): recognised at A1, produced at A2.
- **Pitfalls:** *saan* for *nasaan*; *ilan* for prices; *sino* for *kanino*; *gaano* + *ma-* adjective instead of *ka-* + root; English-final placement.
- **Teach and prove:** question-word sorting by answer type; information-gap tasks. Mastery: right word for 10 of 10 answer types (8 of 10 at first attempt), *gaano* frames from A2.
- **Sources:** S&O72 ch. 6 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `basic-particles`
- **Form:** clitics *na* (already, now), *pa* (still, yet, more), *lang* (only, just), *din*/*rin* (also).
- **Use:** very frequent; they change the meaning of short answers and requests.
- **Pitfalls:** sentence-final placement in long clauses; *din* after a vowel instead of *rin* (accepted in speech, see `d-r-alternation`); confusing particle *na* with linker *na*.
- **Teach and prove:** chunks from clips first, then contrast pairs. Item types: choose the particle for a context; place it. Mastery: correct choice and position in short answers.
- **Sources:** S&O72 ch. 6 [I]; frequency (judgement) (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `paki-requests`
- **Form:** *paki-* + verb root (object-focus logic: the thing requested is the topic) for "please do (for me)"; *pa-* + root for "let me have / may I get" (the *pabili*, *pahingi*, *pahiram* types); both often with *po* [I].
- **Use:** *paki-*: the addressee does it; *pa-*: the speaker receives or gets to do it (buying, asking for, borrowing). The two highest-frequency service frames at A1.
- **Pitfalls:** adding *paki-* to an inflected verb; *paki-* where *pa-* is meant (asking someone to buy instead of to sell to you); using *please* alone with elders.
- **Teach and prove:** chunk the commonest roots for each (repeat, pass, open; buy, ask for, borrow), then contrast pairs; needs only `predicate-first-order`. Mastery: 8 of 10 *paki-*/*pa-* choices and three requests in a service role-play (typed until a recogniser is routed).
- **Sources:** S&O72 ch. 5 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `imperatives-tl`
- **Form:** actor-focus infinitive (*-um-*, *mag-*, *ma-*) + *ka/kayo*; *tayo* for let's; *tara* (come on). From A2 (`in-object-focus`): object- or locative-focus infinitive (*-in*, *i-*, *-an*) + *mo/ninyo*, the addressee being the actor in the *ng*-form [I; S&O72].
- **Use:** direct commands are softened with *na*, *naman*, *po* and *paki-*.
- **Pitfalls:** completed form used as command; bare commands to elders; from A2, *ka* with an *-in* imperative (which then reads as "you will be V-ed").
- **Teach and prove:** pair with `polite-requests` (A2). Item types: turn an infinitive into a command; choose softeners by addressee; from A2, choose *ka* vs *mo* by the verb's focus. Mastery: 8 of 10 commands and let's-suggestions in a game task; at A2, 8 of 10 *ka*/*mo* choices.
- **Sources:** S&O72 ch. 5 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `everyday-vocab`
- **Form:** core people, objects and daily-life words not covered by a themed id, plus the English nouns natives actually use (counted as English spans, not Tagalog lemmas). Size and band: ~300 Tagalog lemmas from rank band 1–1,000 (`docs/curriculum/frequency/tl.md`).
- **Use:** Core high-frequency words for people, objects and daily life, including the English words natives use for them.
- **Pitfalls:** learning the English nouns natives use as Tagalog lemmas, or forcing a rare native word where natives say the English noun; ignoring stress and the final glottal stop on words that differ only by them (`stress-and-accent-marks`).
- **Teach and prove:** Entry data: root, affix pattern if any, stress and final glottal stop, Spanish/English loan flag, register. tap-to-learn and spaced recall; picture naming; listening to identify. Mastery: recall in two directions after a week.
- **Sources:** CEFR; frequency list (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `numbers-time`
- **Form:** native numbers 1–100 with the linker before nouns, prices, dates and clock time (Spanish-derived *alas-* forms; see `three-number-systems`). Size and band: ~60 items; native numerals are function-word frequency.
- **Use:** Native Tagalog numbers, how to say a price and a date, and telling the time.
- **Pitfalls:** dropping the linker between a numeral and its noun (*isang*, *dalawang*); native numerals for clock time where natives use the Spanish-derived *alas-* forms; switching systems inside one price.
- **Teach and prove:** Entry data: linker form (*isang*, *dalawang*), stress, which system natives use for the context. listening first (prices and times in clips), then production. Mastery: understands prices and times in all three systems at speed.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `family-vocab`
- **Form:** parents, siblings with older/younger distinctions (*ate*, *kuya*), grandparents, in-laws, godparents (*ninong*, *ninang*), *kapatid*, *pinsan*. Size and band: ~40 items, mostly band 1–2,000.
- **Use:** Family members and kinship terms, with the separate words for older sibling and the in-law terms.
- **Pitfalls:** expecting separate everyday brother and sister nouns where Tagalog has the gender-neutral *kapatid*; missing that *kuya* (older brother) and *ate* (older sister) mark both age and gender and double as address titles (`kinship-address-terms`); es, pt-BR, fr: expecting a gendered word for cousin (*pinsan* is neutral); missing the godparent terms (*ninong*, *ninang*).
- **Teach and prove:** Entry data: kin term, address-term use (`kinship-address-terms`), loan origin (Chinese-derived *ate/kuya* [I], Spanish-derived *tito/tita*). family-tree tasks; heritage learners describe their own family. Mastery: names relations and uses the right title.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `food-drink-vocab`
- **Form:** meals (*almusal, tanghalian, merienda, hapunan*), rice words (*bigas*, *kanin*), dishes, street food, drinks. Size and band: ~80 items, band 1–3,000; dish names are proper or culture-bound.
- **Use:** Common foods, drinks and meals (almusal, tanghalian, merienda, hapunan), rice words and street food.
- **Pitfalls:** one word for rice where Tagalog separates uncooked *bigas* from cooked *kanin*; reading *merienda* as a meal rather than the snack between meals; es and pt-BR: Spanish-derived food words with shifted senses (`false-friends`).
- **Teach and prove:** Entry data: root, the rice distinctions, loan flag, region for dish names. ordering role-play, menu reading. Mastery: orders a meal and names five dishes.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `home-vocab`
- **Form:** rooms, furniture, household objects; many Spanish (*kutsara*, *mesa*) and English loans. Size and band: ~60 items, band 1–3,000.
- **Use:** Rooms, furniture and everyday objects at home, many of them Spanish or English loans.
- **Pitfalls:** es and pt-BR: expecting Spanish loans to keep Spanish spelling and sense (they are respelled, `spanish-loan-layer`); en: hunting for native words where natives use the loan.
- **Teach and prove:** Entry data: loan flag and source spelling, stress. picture labelling; *nasaan* / *nasa* tasks. Mastery: locates ten objects with *nasa*.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `colors-vocab`
- **Form:** colour words, mostly Spanish loans, with native *pula*, *puti*, *itim*; linker attachment; reduplicated "-ish" forms at B1 (`reduplication-tl`). Size and band: ~15 items.
- **Use:** Colour words, most of them Spanish loans used with the linker.
- **Pitfalls:** forgetting the linker between colour and noun; assuming every colour word is a loan (*pula*, *puti*, *itim*, *dilaw* are native) or that none is.
- **Teach and prove:** Entry data: loan flag, linker form. describe objects with colour + linker. Mastery: ten colours with correct linker.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `body-vocab`
- **Form:** body parts; *masakit* and *sumasakit* for pain. Size and band: ~40 items, band 1–3,000.
- **Use:** Body parts, and masakit and sumasakit for saying what hurts.
- **Pitfalls:** using *masakit* (it hurts) and *may sakit* (is ill) as if they were the same; translating English body idioms word for word.
- **Teach and prove:** Entry data: stress, glottal stop (several body words are glottal-final [I]). point-and-name; pain-reporting frames with `health-vocab`. Mastery: reports where it hurts.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `places-town-vocab`
- **Form:** *sari-sari* store, market (*palengke*), church, mall, terminal, school, hospital; signs. Size and band: ~50 items.
- **Use:** Shops, the sari-sari store, market, church, mall, terminal and public places, and the signs that name them.
- **Pitfalls:** treating *palengke* (the wet market), the supermarket and the mall as one place; translating the *sari-sari* store as a generic shop.
- **Teach and prove:** Entry data: loan flag; the English form natives use on signs. map tasks with `sa-marker`; reading signs. Mastery: names and locates places on a map.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `directions-vocab`
- **Form:** *kaliwa, kanan, diretso, malapit, malayo*, turns, and *sa* phrases of position (fuller relational nouns in `spatial-nouns-motion-tl`). Size and band: ~25 items.
- **Use:** Left, right, straight on, near, far, and the sa phrases of position.
- **Pitfalls:** dropping *sa* before positions; *kanan* and *kaliwa* swapped at speed; relational nouns used without the following *ng* (`spatial-nouns-motion-tl`).
- **Teach and prove:** Entry data: stress, Spanish-loan forms (*diretso*). route-following in listening; giving one-step directions. Mastery: follows a three-step route.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `jobs-vocab`
- **Form:** common jobs, many English or Spanish loans; native agent forms with *mang-* and *taga-* for recognition. Size and band: ~40 items.
- **Use:** Common jobs, many of them English or Spanish loans.
- **Pitfalls:** coining native job words where natives use the English or Spanish loan; mis-segmenting the *mang-* and *taga-* agent forms (recognition only here).
- **Teach and prove:** Entry data: loan flag, gender pairs where Spanish loans keep them (*doktor/doktora*, recognition). introductions (`introducing-yourself`). Mastery: states own and family jobs.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `days-months-seasons`
- **Form:** days and months (Spanish-derived, often said in English), *tag-init* and *tag-ulan*, main holidays (religious ones in `religion-and-fiesta-vocab-tl`). Size and band: ~35 items.
- **Use:** Days and months (Spanish-derived names, often said in English), the wet and dry seasons, and holidays.
- **Pitfalls:** expecting four seasons where everyday speech has the dry *tag-init* and wet *tag-ulan*; insisting on the Spanish-derived day and month names where natives often say them in English; dates without *sa* or *noong*.
- **Teach and prove:** Entry data: Spanish-derived spelling, the English form natives use, stress. calendar tasks; dates in all number systems. Mastery: says and understands a date.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `common-adjectives`
- **Form:** frequent describing words in opposite pairs; *ma-* and bare-root forms. Size and band: ~80 lemmas, band 1–1,000.
- **Use:** Frequent describing words and their opposites.
- **Pitfalls:** adding *ma-* to bare-root adjectives or dropping it where it belongs; forgetting the linker in attributive use (`linker-na-ng`).
- **Teach and prove:** Entry data: *ma-* or bare root, stress, intensified forms. opposites matching; describe-a-picture. Mastery: 40 adjectives in recall.
- **Sources:** CEFR (shared id); frequency list (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `common-verbs`
- **Form:** the most frequent verb roots, each learnt with its usual affix(es) and focus. Size and band: ~100 roots, band 1–1,000.
- **Use:** The most frequent verb roots, learnt with the affix they take.
- **Pitfalls:** learning a root without its affix and focus and then attaching the wrong affix (`um-mag-contrast`); reading tense into the English gloss.
- **Teach and prove:** Entry data: root, actor-focus affix (*-um-* / *mag-* / *ma-*), object-focus affix, stress shifts under suffixation. root + affix flashcards with aspect grids. Mastery: produces the actor-focus completed form of 50 roots.
- **Sources:** CEFR (shared id); frequency list (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `three-number-systems`
- **Form:** native numbers for counting small amounts; Spanish-derived for clock time and many prices; English for big amounts, years, phone numbers. Size and band: the three sets as function words; frequency claims [I], to be checked on captions (`docs/curriculum/frequency/tl.md`).
- **Use:** Native numbers for counting small amounts, Spanish-derived numbers for clock time and many prices, English numbers for big amounts, phone numbers and years.
- **Pitfalls:** one system for everything; native numerals for years and phone numbers where natives use English; native numerals for clock time instead of the *alas-* forms.
- **Teach and prove:** Entry data: system, contexts of use, linker forms. listening first: identify a price, time or year in each system. Production: the system natives use for the context. Mastery: 90% comprehension of mixed-system numbers.
- **Sources:** Frequency (judgement); S&O72 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `five-vowels-tl`
- **Form:** five vowel letters over a historical three-vowel system (/i~e/, /u~o/ variants in native words); no schwa reduction.
- **Use:** Five vowel letters; i and e, and u and o, were once one sound each in native words, so their spelling varies; vowels are never reduced to a schwa. Full notes: `docs/curriculum/phonology/tl.md`.
- **Pitfalls:** en and pt-BR: reducing unstressed vowels; pt-BR palatalising *t/d* before *i*.
- **Teach and prove:** listen-and-repeat with reference audio; minimal sets by label (full vowel vs reduced). Outside level-up (D8). Mastery (outside level-up, D8): 8 of 10 listening discriminations by label; production is scored only once the forced-alignment route exists (`docs/curriculum/phonology/tl.md`, Speech technology notes). Scoring: transcript-only today (vowel quality is not scorable); phoneme scoring later (`docs/curriculum/phonology/tl.md`).
- **Sources:** S&O72 ch. 1 [I]; H05 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `glottal-stop`
- **Form:** /ʔ/ vs none, word-finally, before written initial vowels and between vowels; unwritten in ordinary spelling.
- **Use:** The glottal stop is a real consonant: at the end of many words, before every written initial vowel and between vowels; ordinary spelling does not show it. Full notes: `docs/curriculum/phonology/tl.md`.
- **Pitfalls:** everyone drops it, esp. es, fr, pt-BR.
- **Teach and prove:** minimal-pair families (glottal-final vs open-final) by label on the pronunciation card, presented in isolation or phrase-finally only. Recognition before production. Mastery (outside level-up, D8): 8 of 10 listening discriminations. Scoring: inferable from a transcript only where a minimal pair yields another word; otherwise forced alignment later. Phrase position: a word-final glottal stop is normally lost phrase-medially, including before the linker *-ng* (the glottal-final noun + *-ng* type), so final-glottal pairs are audible mainly phrase-finally or in isolation [I].
- **Sources:** S&O72 ch. 1 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `ng-velar-nasal`
- **Form:** /ŋ/ in all positions, including word-initial, vs /n/ and /ng/ (n + g).
- **Use:** The ng sound anywhere in a word, including at the start, where English and Spanish speakers do not have it. Full notes: `docs/curriculum/phonology/tl.md`.
- **Pitfalls:** en, es, fr, pt-BR, hi: inserting a vowel or a /g/, or replacing with /n/ initially.
- **Teach and prove:** start from word-final /ŋ/ (known to en speakers), move it to initial position. Minimal pairs /ŋ/ vs /n/ by label. Mastery (outside level-up, D8): 8 of 10 listening discriminations by label; production is scored only once the forced-alignment route exists (`docs/curriculum/phonology/tl.md`, Speech technology notes). Scoring: transcript-level only when the recogniser returns a different word.
- **Sources:** S&O72 ch. 1 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `stress-and-accent-marks`
- **Form:** penultimate vs final stress and presence of a final glottal stop: the four dictionary classes (*malumay*, *mabilis*, *malumi*, *maragsa*).
- **Use:** Stress and final glottal stop tell some words apart; the dictionary accent marks show both but are optional and rarely written. Full notes: `docs/curriculum/phonology/tl.md`.
- **Pitfalls:** fr: phrase-final stress; zh-Hans: pitch on each syllable; all: ignoring stress in pairs.
- **Teach and prove:** the card shows stress and glottal marks from the lexicon; running text never does. Recognition of stress pairs by label; the marks themselves are recognition only. Mastery (outside level-up, D8): 8 of 10 listening discriminations by label; production is scored only once the forced-alignment route exists (`docs/curriculum/phonology/tl.md`, Speech technology notes). Scoring: wrong stress inferable only via a different lexicon word; otherwise later.
- **Sources:** KWF 2014 [V, secondary]; S&O72 ch. 1 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `tapped-r-and-plain-stops`
- **Form:** tap /ɾ/ vs English approximant; unaspirated /p t k/ vs aspirated.
- **Use:** A tapped r and p, t, k without the puff of air English adds. Full notes: `docs/curriculum/phonology/tl.md`.
- **Pitfalls:** en: aspiration and approximant r; zh-Hans: aspirated stops and r; es and hi transfer well.
- **Teach and prove:** reference audio comparison; listening discrimination. Outside level-up. Mastery (outside level-up, D8): 8 of 10 listening discriminations by label; production is scored only once the forced-alignment route exists (`docs/curriculum/phonology/tl.md`, Speech technology notes). Scoring: not scorable from a transcript.
- **Sources:** S&O72 ch. 1 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `spelling-ng-mga`
- **Form:** written *ng* read *nang*; *mga* read *manga*; the 28-letter alphabet with *ñ* and *ng* [V-doc: map, KWF via Wikipedia].
- **Use:** The written words ng (said nang) and mga (said manga), and the 28-letter Filipino alphabet with ñ and ng. Full notes: `docs/curriculum/phonology/tl.md`.
- **Pitfalls:** reading *ng* as /ŋ/ alone and *mga* letter by letter.
- **Teach and prove:** read-aloud of short marker phrases; dictation of *ng* and *mga*. Mastery: correct reading in a passage. Scoring: reading-aloud items; transcript can show it.
- **Sources:** KWF 2014 [V, secondary] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `alphabet-and-spelling-aloud`
- **Form:** spelling a name or email with English letter names (everyday) vs *abakada* syllable names (school, recognition).
- **Use:** Spelling a name or email aloud: natives use the English letter names, while the old abakada names are taught in school. Full notes: `docs/curriculum/phonology/tl.md`.
- **Pitfalls:** expecting Spanish letter names.
- **Teach and prove:** spell-your-name tasks; dictation. Mastery: spells name and email understandably. Scoring: transcript of spelled letters.
- **Sources:** [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `question-intonation`
- **Form:** final rise for yes/no questions without *ba* vs falling statement.
- **Use:** The rising melody that turns a statement into a yes/no question when ba is left out. Full notes: `docs/curriculum/phonology/tl.md`.
- **Pitfalls:** fr and en mostly fine; zh-Hans: tone-like pitch; heritage learners usually fine.
- **Teach and prove:** listening (question or statement?), then imitation. Recognition is the mastery evidence at A1. Mastery (outside level-up, D8): 8 of 10 listening discriminations by label; production is scored only once the forced-alignment route exists (`docs/curriculum/phonology/tl.md`, Speech technology notes). Scoring: not from a transcript; later from pitch tracking.
- **Sources:** S&O72 ch. 1 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `introducing-yourself`
- **Form:** predicate-first identity frames with *ako*; *taga-* + place for origin; *nakatira sa* for residence.
- **Use:** name, age, origin, residence, job, and whether one is Filipino-American or learning for family.
- **Pitfalls:** Register boundary: *po* with elders and in formal settings.
- **Teach and prove:** role-play with three addressees (peer, elder, official). Mastery: a 30-second introduction with the right respect forms.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `likes-and-dislikes`
- **Form:** *gusto*, *ayaw*, *mahilig sa*; *din/rin* for "me too"; *hindi rin* for "me neither".
- **Use:** saying what you like, love, dislike; agreeing.
- **Pitfalls:** Register boundary: neutral; English *love* / *favorite* acceptable as Taglish.
- **Teach and prove:** survey tasks; react to posts. Mastery: states and asks about five preferences.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `everyday-transactions`
- **Form:** *magkano*, *pabili* (*pa-* request), *paki-*, *bayad po*, *para po* (stop here).
- **Use:** store, market, ordering food, jeepney and tricycle fares.
- **Pitfalls:** Register boundary: *po* with vendors and drivers is normal; *Kuya/Ate* as address.
- **Teach and prove:** scenario role-plays with audio prompts. Mastery: completes a purchase and a fare payment.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `simple-online-posts`
- **Form:** `ang-exclamatives`, *sobrang* + adjective (A2), Taglish reactions.
- **Use:** short post or comment about what you did or liked; reactions.
- **Pitfalls:** Register boundary: informal; chat spellings accepted.
- **Teach and prove:** write a reaction to a feed post. Mastery: three appropriate reactions.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `relaying-simple-information`
- **Form:** *sabi* + *ng*/*ni* (chunk), numbers in the right system, *nasa*.
- **Use:** passing on a name, time, price or place from a sign or another person.
- **Pitfalls:** Register boundary: neutral.
- **Teach and prove:** read a sign, tell a friend. Mastery: accurate relay of four details.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `greetings-politeness`
- **Form:** *magandang* + time-of-day noun; *salamat*; *po* attached.
- **Use:** greetings by time of day, *kumusta*, thanks, apologies (*pasensya*, *sorry*), leave-taking (*ingat*), and *mano po* to elders (a gesture plus phrase).
- **Pitfalls:** Register boundary: English *hi/hello/thank you* are normal with peers; with elders, *po* forms.
- **Teach and prove:** greeting cycle scenarios with three addressees. Mastery: appropriate greeting and thanks by addressee.
- **Sources:** [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `po-opo-respect`
- **Form:** clitic *po* (and *ho*, less formal) in second position; *opo* (yes, respectful); *kayo/ninyo* and *sila/nila* for one person as extra respect.
- **Use:** speaking to anyone older, in authority, or a stranger in service contexts.
- **Pitfalls:** Register boundary: omitting *po* with elders is rude; overusing it with peers sounds distant or ironic.
- **Teach and prove:** addressee-switch drills; role-play (typed until a tl recogniser is routed, see the phonology file's Speech technology notes) scored on *po* presence and position. Mastery: *po* in 90% of eligible turns over at least 10 turns. Heritage learners: production focus.
- **Sources:** S&O72 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `kinship-address-terms`
- **Form:** *Ate, Kuya, Tita, Tito, Lola, Lolo, Manong, Manang*; title + name.
- **Use:** addressing family and strangers by kin titles.
- **Pitfalls:** Register boundary: *Kuya/Ate* to service workers and slightly older strangers; *Tita/Tito* to parents' friends; first name alone to elders is rude.
- **Teach and prove:** picture-of-person → choose title. Mastery: correct title in five scenarios.
- **Sources:** [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `taglish-everyday-register`
- **Form:** Tagalog frame (markers, clitics, particles) + English nouns natives use.
- **Use:** everyday Manila speech mixes English words into Tagalog clauses.
- **Pitfalls:** Register boundary: pure Tagalog is never wrong; English never required (map, Taglish rules).
- **Teach and prove:** recognition of English spans in clips; grader accepts native-like insertions. No production mastery required at A1. Mastery: 8 of 10 English spans identified in clips; any native-like insertion or pure-Tagalog answer accepted in other items.
- **Sources:** Bau04 [I]; Thompson 2003 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

## A2

53 concepts, in map order.

### `in-object-focus`
- **Form:** suffix *-in* (*-hin* after vowel-final roots without a final glottal stop; glottal-final roots take *-in*) for infinitive; infix *-in-* for completed (prefix *in-* on vowel-initial roots, often *ni-* on *l*/*y*/*w*-initial roots) [I; S&O72]; *-in-* + CV reduplication for ongoing; CV reduplication + *-in* for contemplated; actor in the *ng* form, object as *ang* topic.
- **Use:** the object (usually definite) is the topic. Natives use object focus very often for definite objects.
- **Pitfalls:** en, es, fr, pt-BR: avoiding it and over-using actor focus; building a passive; *ako* instead of *ko* for the actor; *-in-* + *-in* stacked on completed forms.
- **Teach and prove:** aspect grid again with the *-in* paradigm; then role mapping (doer *ng*, thing *ang*). Item types: transform actor-focus with a definite object; pick the topic. Mastery: four forms of new roots and correct role marking.
- **Sources:** S&O72 ch. 5 [I]; H05 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `i-object-focus`
- **Form:** prefix *i-* with the *-in-* infix for completed/ongoing forms (*ibinigay*-type), reduplication for contemplated.
- **Use:** topic is the thing moved, given, put, thrown or cooked (conveyance).
- **Pitfalls:** using *-in* with roots that take *i-*; dropping the infix in completed forms.
- **Teach and prove:** learn the affix with the root (lexical); sort roots by object-focus affix. Mastery: right affix and form for ten common roots.
- **Sources:** S&O72 ch. 5 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `an-locative-focus`
- **Form:** suffix *-an* (*-han* after vowel-final roots without a final glottal stop; glottal-final roots take *-an*) with the *-in-* infix in completed/ongoing forms (*in-*/*ni-* before vowel-initial and *l*/*y*/*w* roots, as in `in-object-focus`) [I].
- **Use:** topic is the place, the person affected or the surface (go to, help, pay, wash).
- **Pitfalls:** *sa* phrase kept after making it the topic; *-in* for *-an* roots.
- **Teach and prove:** contrast *-in* / *i-* / *-an* on one root where all three exist [I]; sort tasks. Mastery: picks the affix for 8 of 10 roots.
- **Sources:** S&O72 ch. 5 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `focus-choice-basic`
- **Form:** rule of thumb, no new morphology: definite object → object-focus verb with *ang* object; indefinite object → actor-focus verb with *ng* object.
- **Use:** the A2 decision procedure; full discourse-based choice is `focus-selection` (B1).
- **Pitfalls:** actor focus with a definite (named, *ito*) object; *ang* on an indefinite object.
- **Teach and prove:** definite/indefinite flags on the object, then choose the verb. Error-spotting items. Mastery: 80% correct choices in mixed sets.
- **Sources:** S&O72 ch. 5 [I]; K93 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `ma-perception-verbs`
- **Form:** *ma-* / *na-* object-focus forms of seeing, hearing, understanding, forgetting, knowing (*nakita*, *narinig*-type).
- **Use:** these forms out-number other forms of the same roots in speech [I, to be confirmed by the frequency list].
- **Pitfalls:** using *-in* forms with the wrong meaning (deliberate looking vs seeing).
- **Teach and prove:** chunk-first from clips; contrast with *-in* (look at) by label. Mastery: correct choice in perception contexts.
- **Sources:** S&O72 ch. 5 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `ma-intransitive-verbs`
- **Form:** *ma-* (contemplated base), *na-* (completed), *na-* + CV (ongoing), *ma-* + CV (contemplated).
- **Use:** body actions and states (sleep, bathe, be scared, fall).
- **Pitfalls:** confusing with *ma-* adjectives and with abilitative *ma-*; reduplicating *ma*.
- **Teach and prove:** aspect grid for a small set; distinguish from adjectives by the aspect forms. Mastery: four forms of five roots.
- **Sources:** S&O72 ch. 5 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `nakaka-adjectives`
- **Form:** two reduplication patterns, both accepted [I; S&O72]. Everyday speech: *naka-* + *ka-* + root (the prefix's last syllable repeated: the *nakakatawa* type). Standard written Filipino (news, school, KWF): *naka-* + first CV of the root + root (the *nakatatawa* type).
- **Use:** "making one laugh, annoyed, embarrassed, tired"; constant in vlogs and comments [I]. Learners meet the formal type in news text from B1 (`formal-register`).
- **Pitfalls:** reading it as abilitative (*can*) only; confusing it with stative *naka-* (`stative-naka`); marking the formal type wrong or "correcting" the spoken one.
- **Teach and prove:** reaction tasks to clips; contrast *nakaka-* vs *ma-* adjective of the same root; recognise both reduplication types. Grader and analyser keep both types in their variant tables (`docs/curriculum/frequency/tl.md`, Build). Mastery: five reactions with *nakaka-* (8 of 10 items).
- **Sources:** S&O72 [I]; frequency (judgement) (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `recent-perfective-ka`
- **Form:** *ka-* + CV reduplication + root, usually with *lang* and a *ng*-actor; no topic.
- **Use:** "just did"; an aspect, not a time adverb.
- **Pitfalls:** adding *ang*-pronoun as actor; using *lang* alone with a completed form (acceptable but different).
- **Teach and prove:** chunk first; then build from roots. Mastery: produces it for five roots in context.
- **Sources:** S&O72 ch. 5 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `past-time-reference`
- **Form:** completed forms + *kahapon, kanina, noong* + time noun; ongoing forms + *dati*/*noon* for past habits.
- **Use:** narrating past events and habits. The have-you-ever experience question (completed abilitative *naka-*/*nakapag-* + *na*) is taught here as an A2 chunk; the pattern is `abilitative-maka` (B1) (review A15).
- **Pitfalls:** completed form for past habits; *noon* vs *noong* (with following noun).
- **Teach and prove:** weekend-story prompts; timeline matching. Mastery: short past narrative with correct aspect.
- **Sources:** S&O72 ch. 5 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `future-plans`
- **Form:** contemplated forms + *bukas, mamaya, sa susunod na* + time noun; *balak*, *plano* + linker.
- **Use:** plans and intentions.
- **Pitfalls:** infinitive for future; English *will* calques.
- **Teach and prove:** planner tasks; invitations (`invitations-and-arrangements`). Mastery: three plans with contemplated forms.
- **Sources:** S&O72 ch. 5 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `ang-clefts`
- **Form:** noun or pronoun predicate + *ang* + verb (the verb nominalised by *ang*).
- **Use:** answers who/which questions; contrastive focus. The verb must be in the focus of the questioned role [I; K93].
- **Pitfalls:** actor-focus verb when the questioned noun is the object.
- **Teach and prove:** who-did-it games; question-answer pairs. Mastery: correct focus on the clefted verb.
- **Sources:** S&O72 ch. 9 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `relative-linker-clauses`
- **Form:** head noun + linker + verb clause (or reverse); the head must be the verb's topic (focus restriction).
- **Use:** "the person who …", "the food that …".
- **Pitfalls:** relativising a non-topic (wrong focus); inserting a relative word (es *que*, fr *qui*).
- **Teach and prove:** describe-the-person tasks; choose the verb focus for the head. Mastery: 8 of 10 correct focus choices.
- **Sources:** S&O72 ch. 3 [I]; K93 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `comparatives-mas`
- **Form:** *mas* + adjective + *kaysa* (spoken *kesa*) + *sa*/*kay*; *pinaka-* superlative; *kasing-* and *pareho* for equality.
- **Use:** comparing prices, people, places.
- **Pitfalls:** *mas* + *ma-* dropped wrongly; *kaysa* without *sa*/*kay*.
- **Teach and prove:** compare two products; superlative quizzes. Mastery: comparatives, superlatives and equality in one task.
- **Sources:** S&O72 ch. 4 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `intensifiers-tl`
- **Form:** *napaka-* + root; *sobra* + linker; *super*, *very*; reduplicated adjectives; *ang* … *ng* … exclamations.
- **Use:** degree; register differs (*napaka-* neutral, *sobra*/*super* casual).
- **Pitfalls:** *napaka-* + *ma-* adjective; missing linker after *sobra*.
- **Teach and prove:** rate-it tasks with register cues. Mastery: three intensifiers used in the right register.
- **Sources:** S&O72 ch. 4 [I]; frequency (judgement) (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `enclitic-order`
- **Form:** after the first word [I; S&O72 ch. 6, to be checked against the text]: one-syllable pronouns (*ko*, *mo*, *ka*, and *kita*) first; then *na*/*pa*; then *po*/*ho*; then the other particles (*din/rin*, *lang*, *ba*, *daw*, *naman* …); two-syllable pronouns (*siya*, *kami*, *tayo*, *kayo*, *sila*, *namin*, *nila* …) normally after the particles. The inner order of the rarer particles is **unverified** and not tested as fixed.
- **Use:** governs every clause with two or more clitics.
- **Pitfalls:** putting all pronouns before particles; *po* last instead of early (before *ba*); *ba* before *din* or *lang*.
- **Teach and prove:** tile ordering with the most frequent pairs first (*na po*, *na ba*, *po ba*, *rin ba*, *lang ba*). Tile items must test the one-syllable vs two-syllable pronoun split. Mastery: 8 of 10 pairs and triples ordered correctly, drawn only from the verified slots.
- **Sources:** S&O72 ch. 6 [I]; K93 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `pa-na-nuances`
- **Form:** *hindi na* (not anymore), *hindi pa* (not yet), *wala na*, *meron pa*, *pa* (more), *na* (now).
- **Use:** time-phase meanings frequent in short answers.
- **Pitfalls:** swapping *na*/*pa* in negatives.
- **Teach and prove:** timeline pictures; quick-answer drills. Mastery: 9 of 10 choices.
- **Sources:** S&O72 ch. 6 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `kapag-when`
- **Form:** *kapag* / *pag* + contemplated or ongoing form.
- **Use:** whenever; when (future). Past "when" uses *noong*/*nang* (`time-clauses-tl`).
- **Pitfalls:** *kapag* for past events; *kung* for whenever (sometimes accepted).
- **Teach and prove:** routines and conditions. Mastery: habitual and future *when* clauses.
- **Sources:** S&O72 ch. 7 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `para-purpose`
- **Form:** *para sa* + noun (for someone); *para* + infinitive or clause (in order to); formal *upang* at B2.
- **Use:** purpose and beneficiary.
- **Pitfalls:** aspect on the verb after *para*; *para* without *sa* before a noun.
- **Teach and prove:** gift and errand tasks. Mastery: both uses correctly.
- **Sources:** S&O72 ch. 7 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `tag-questions-diba`
- **Form:** *di ba*, *ha*, *'no*, *eh* (sentence-final or second position).
- **Use:** seeking agreement, softening, giving reasons; tone carries attitude.
- **Pitfalls:** overuse of *di ba*; *eh* misread as hesitation only.
- **Teach and prove:** recognition in clips first; then production in chat tasks. Mastery: appropriate tag in three contexts.
- **Sources:** [I]; frequency (judgement) (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `english-words-tagalog-grammar`
- **Form:** affix + English root with a hyphen (*nag-* + root, *i-* + root, *-in* on root), aspect by reduplicating the first syllable of the English root [I]; English adjective + linker.
- **Use:** how natives verbalise English; normal in vlogs, offices and chat.
- **Pitfalls:** forcing Tagalog roots where natives use English (not wrong, but unnatural); wrong focus affix on English roots.
- **Teach and prove:** recognition first; production optional (never required). Mastery: correct affix-aspect on three English roots when chosen.
- **Sources:** Bau04 [I]; K93 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `ay-inversion`
- **Form:** topic + *ay* (spoken *'y* after a vowel) + predicate.
- **Use:** writing, news, speeches, prayer, school; rare in casual talk. Recognised at A2, produced in formal register from B1 (`formal-register`).
- **Pitfalls:** en, es, fr: overusing *ay* because it looks like a copula.
- **Teach and prove:** reading signs and headlines; convert between orders. Mastery (A2): recognition; production is checked at B1.
- **Sources:** S&O72 ch. 9 [I]; frequency (judgement) (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `reflexive-sarili`
- **Form:** *sarili* + *ng*-pronoun or possessive (*sarili ko*-type); *sarili* + linker as "own"; *mag-isa* (alone). (Added 9 Dec 2026.)
- **Use:** reflexive objects, emphatic self, own; *mag-isa* for by oneself.
- **Pitfalls:** en: plain pronoun for reflexive; es/fr: reflexive clitic logic transferred to verbs.
- **Teach and prove:** self-care and "by myself" tasks. Mastery: reflexive and "own" uses in context.
- **Sources:** S&O72 ch. 3 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `negative-indefinites-tl`
- **Form:** *wala* + linker + noun or indefinite; *wala … kahit isa*; *hindi … kailanman*; formal *sinuman*, *anuman* (recognition). (Added 9 Dec 2026.)
- **Use:** nobody, nothing, never, nowhere; Tagalog builds these with *wala* and *kahit* rather than single negative pronouns [I].
- **Pitfalls:** *hindi* + question word as negative pronoun; es/fr double-negation transferred wrongly.
- **Teach and prove:** after `existential-may-wala`; answer-negatively tasks. Mastery: four negative-indefinite meanings.
- **Sources:** S&O72 ch. 6 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `quantifiers-tl`
- **Form:** *lahat, marami, kaunti, ilan, iba, bawat, kalahati* + linker; numeral + linker + noun; *mga* + number for "about". (Added 9 Dec 2026.)
- **Use:** quantity without classifiers or measure words; *bawat* + noun for each.
- **Pitfalls:** zh-Hans: inserting a measure word; missing linker; *mga* misread as plural before numbers.
- **Teach and prove:** shopping and counting tasks. Mastery: six quantifiers with linker.
- **Sources:** S&O72 ch. 8 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `spatial-nouns-motion-tl`
- **Form:** *sa* + relational noun (*loob, labas, ilalim, ibabaw, tabi, harap, likod*) + *ng*/*ni*; *galing (sa)*, *mula sa* (source); *papunta (sa)*, *hanggang* (goal); motion verbs with *-um-*. (Added 9 Dec 2026.)
- **Use:** precise position, source and goal.
- **Pitfalls:** en, es, fr: preposition-only thinking, dropping the *ng* after the relational noun; *galing* vs *mula* register.
- **Teach and prove:** picture positions; route narratives. Mastery: position and source/goal in a description task.
- **Sources:** S&O72 ch. 7 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `time-frequency-tl`
- **Form:** *tuwing* + time noun; *araw-araw*; *lagi/palagi*, *madalas*, *minsan*, *bihira*; *hindi … kailanman*; *mula … hanggang*; duration phrases. (Added 9 Dec 2026.)
- **Use:** routines, frequency, durations and spans.
- **Pitfalls:** *minsan* (sometimes / once) ambiguity; placing frequency adverbs English-style after the verb with clitics in the wrong slot.
- **Teach and prove:** routine descriptions; schedule reading. Mastery: frequency and span in a routine task.
- **Sources:** S&O72 ch. 7 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `stative-naka`
- **Form:** *naka-* + root, no aspect inflection (the *nakaupo*, *nakahiga*, *nakatira* types); with clothing roots, "wearing" (added by the resolver, 9 Dec 2026, review A5) [I; S&O72].
- **Use:** a resulting state or bodily position: seated, lying down, standing, wearing, living at. Very frequent in descriptions and where-is answers; *nakatira sa* is already an A1 chunk in `introducing-yourself`.
- **Pitfalls:** inflecting it for aspect; reading it as the completed abilitative *naka-* (managed to, `abilitative-maka`, B1) or as *nakaka-* (`nakaka-adjectives`); en, es, fr, pt-BR: a "be" word or a participle calque.
- **Teach and prove:** picture descriptions of positions and clothing; then a three-way sort: stative *naka-* vs *nakaka-* vs (from B1) abilitative *naka-*. Mastery: 8 of 10 descriptions with the right form, and 8 of 10 in the sort.
- **Sources:** S&O72 ch. 5 [I]; added by the resolver, 9 Dec 2026 (review A5) (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `manner-demonstratives-tl`
- **Form:** *ganito* / *ganyan* / *ganoon* (spoken *ganun*), the manner and likeness series matching the three-way distance of `demonstratives-tl`; with the linker before a noun (*ganitong* + noun) for "this kind of" (added by the resolver, 9 Dec 2026, review A6) [I; S&O72].
- **Use:** "like this / like that" as manner adverbs (showing how something is done) and "such" before a noun. *ganun* is also a filler (`spoken-fillers`, B1); this concept teaches the content use.
- **Pitfalls:** *ito*/*iyan* where the manner series is needed; dropping the linker before a noun; the wrong distance member.
- **Teach and prove:** show-how tasks with gestures in clips; choose the series member by distance; recognise *ganun* as filler vs manner. Mastery: 8 of 10 choices, and the linker before a noun in 4 of 5 items.
- **Sources:** S&O72 ch. 3 [I]; added by the resolver, 9 Dec 2026 (review A6) (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `ordinal-distributive-numbers`
- **Form:** *ika-* + native numeral (ordinal), *una* (first); distributive *tig-*; *isa-isa*.
- **Use:** dates and floors, order, "each one gets".
- **Pitfalls:** *ika-* with Spanish numbers; *tig-* misread.
- **Teach and prove:** ranking and sharing tasks. Mastery: ordinal and distributive in context.
- **Sources:** S&O72 ch. 8 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `shopping-money-vocab`
- **Form:** prices, change (*sukli*), discounts, sizes, *piso*, *sentimo*, haggling, e-wallet terms (English). Size and band: ~60 items, band 1,001–2,000.
- **Use:** Prices, change, discounts, sizes, the peso and sentimo, haggling at the market and paying by e-wallet.
- **Pitfalls:** *sukli* (change) confused with *bayad* (payment); haggling where prices are fixed; reading a price in the wrong number system.
- **Teach and prove:** Entry data: number system used, English span flag. market role-play with audio. Mastery: completes a haggled purchase.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `travel-transport-vocab`
- **Form:** jeepney, tricycle, bus, MRT/LRT, ride-hailing, traffic, fare, getting off (*para po* as chunk). Size and band: ~60 items.
- **Use:** Jeepney, tricycle, bus, MRT and LRT, ride-hailing, traffic, the fare and getting off (para po).
- **Pitfalls:** missing *para po* as the stop request; English ride verbs left without Tagalog affixes; leaving out *po* with drivers (`po-opo-respect`).
- **Teach and prove:** Entry data: loan flag, the English term natives use. commute scenarios. Mastery: plans and narrates a commute.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `health-vocab`
- **Form:** symptoms, doctor, pharmacy, *health center*, *masakit*, *may sakit*. Size and band: ~60 items.
- **Use:** Symptoms, the doctor, the pharmacy and the health centre, with masakit and may sakit.
- **Pitfalls:** *masakit* and *may sakit* confused; leaving out *po* with doctors and nurses (`po-opo-respect`).
- **Teach and prove:** Entry data: English vs Tagalog choice in clinics (much English). clinic role-play. Mastery: describes symptoms and understands advice.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `daily-routine-vocab`
- **Form:** verbs and time words of a day, with their affixes. Size and band: ~50 items.
- **Use:** The verbs and time words of a typical day.
- **Pitfalls:** verb roots used without their affix or aspect form; clock times in the wrong number system.
- **Teach and prove:** Entry data: affix per verb, aspect forms. describe a day with `time-frequency-tl`. Mastery: a routine narrative.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `leisure-sports-vocab`
- **Form:** basketball, videoke, malling, games, music, series; many English spans. Size and band: ~50 Tagalog items plus English spans (not counted).
- **Use:** Basketball, videoke, malling, games, music and series, with the English words natives use.
- **Pitfalls:** forcing native coinages where natives use the English word, or the reverse; English leisure verbs left without Tagalog affixes.
- **Teach and prove:** Entry data: English span flag. hobbies interview. Mastery: a typed hobbies exchange of six or more turns using 10 items correctly (spoken once a tl recogniser is routed).
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `describing-people`
- **Form:** appearance and character, including colloquial descriptors. Size and band: ~60 items.
- **Use:** Appearance and character.
- **Pitfalls:** missing the linker in attributive use; copying blunt comments on weight or looks heard in casual speech into settings where they offend; en speakers reading such comments as insults when they are not meant as one.
- **Teach and prove:** Entry data: politeness flag (some appearance words are blunt by en norms but normal in Tagalog talk [I]). describe-a-person games. Mastery: describes two people.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `feelings-vocab`
- **Form:** emotions including those English splits differently (*hiya*, *tampo*, *kilig*, *inis*, *lungkot*). Size and band: ~50 items.
- **Use:** Emotions and moods, including the ones English splits differently (hiya, tampo, kilig).
- **Pitfalls:** glossing *hiya*, *tampo* and *kilig* with one English word each, which none of them has; missing that *tampo* is directed at someone close.
- **Teach and prove:** Entry data: gloss with usage note for untranslatables. match feelings to scenes. Mastery: 8 of 10 scene-matching items on the untranslatable feelings, and five of them used correctly in typed reactions.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `weather-vocab`
- **Form:** heat, rain, humidity, typhoon signals (*signal no.*), floods (*baha*). Size and band: ~30 items; moved from A1 (map).
- **Use:** Hot, rainy and humid weather, typhoon signals and flood words.
- **Pitfalls:** confusing *ulan* (rain) with *bagyo* (typhoon) in news; reading a typhoon *signal no.* as a wind speed measured on the spot rather than a public warning level for the winds expected.
- **Teach and prove:** Entry data: English terms in forecasts. weather report listening. Mastery: understands a forecast.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `nature-and-animals-vocab`
- **Form:** animals, sea and islands, mountains, rice fields, typhoons. Size and band: ~60 items.
- **Use:** Animals, the sea and islands, mountains, rice fields and typhoons.
- **Pitfalls:** Spanish- or English-derived animal and plant words taken in their source-language sense; general words used where the feed uses specific ones.
- **Teach and prove:** Entry data: native vs Spanish/English term. picture tasks; travel vlogs. Mastery: names 30 items.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `clothing-vocab`
- **Form:** clothes and accessories (mostly loans), *barong*, Filipiniana. Size and band: ~40 items; moved from A1 (map).
- **Use:** Clothes and accessories, mostly English and Spanish loans, and the barong and Filipiniana.
- **Pitfalls:** looking for native words where natives use loans; treating the *barong* and Filipiniana as costume rather than formal wear.
- **Teach and prove:** Entry data: loan flag. shopping for clothes. Mastery: buys and describes clothes.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `spanish-loan-layer`
- **Form:** Spanish-derived everyday words (household, food, time, religion), their respelling (*k* for *c/qu*) and shifted meanings. Size and band: several hundred across bands; this concept teaches the pattern, not a list.
- **Use:** The Spanish-derived words of everyday Tagalog (household, food, time, religion), their respelling, and their shifted meanings.
- **Pitfalls:** es and pt-BR (fr through shared Romance roots): assuming the source sense, spelling and stress of a loan (respelled, e.g. *k* for *c*/*qu*, *s* for *z*); shifted meanings (`false-friends`).
- **Teach and prove:** Entry data: Spanish etymon, meaning shift flag. es and pt-BR learners: recognise-and-respell tasks; others: pattern awareness. Mastery: reads and spells 20 loans.
- **Sources:** Rubino [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `religion-and-fiesta-vocab-tl`
- **Form:** church and Mass, patron saints, town fiesta, Simbang Gabi, Noche Buena, Undas, Holy Week; Islam and other faiths named respectfully. (Added 9 Dec 2026.) Size and band: ~40 items; Spanish loans dominate.
- **Use:** Church and Mass, the patron saint and the town fiesta, Simbang Gabi, Noche Buena, Undas and Holy Week, and the Muslim and other faiths of the Philippines named respectfully.
- **Pitfalls:** assuming every Filipino is Catholic; naming Muslim and other faiths carelessly; equating *Undas* with Halloween.
- **Teach and prove:** Entry data: loan origin, faith context, sensitivity flag (`docs/languages/tl.md` §6 [V-doc]). calendar and festival clips; neutral, non-devotional framing *(judgement)*. Mastery: recognises the main festivals and terms.
- **Sources:** [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `interjections-tl`
- **Form:** reaction words *naku, aray, hay, ay, uy, grabe, sayang, sige*. (Added 9 Dec 2026.) Size and band: ~20 items; high spoken frequency [I, check on captions].
- **Use:** Interjections and reaction words (naku, aray, hay, ay, uy, grabe, sayang, sige): what each signals, how strong it is and where it fits.
- **Pitfalls:** over-using the strong ones (*grabe*, *naku*) in formal settings; reading *sige* as full agreement where it can close a topic or avoid a no (`indirect-refusals-hiya`); the interjection *ay* confused with the inversion marker *ay*.
- **Teach and prove:** Entry data: what it signals (surprise, pain, regret, agreement), strength, register. match interjection to clip moment; use in chat replies. Mastery: picks the fitting reaction in 8 of 10.
- **Sources:** [I]; frequency (judgement) (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `d-r-alternation`
- **Form:** *d* → *r* between vowels in some words and particles (*din/rin*, *daw/raw*, *dito/rito*).
- **Use:** D becomes r between vowels in some words and particles: din and rin, daw and raw, dito and rito. Full notes: `docs/curriculum/phonology/tl.md`.
- **Pitfalls:** applying it everywhere; not recognising *r* forms.
- **Teach and prove:** after-vowel/after-consonant sorting. Mastery: correct written choice in particles from B1. Scoring: transcript shows the form; grader accepts both in speech *(judgement)*.
- **Sources:** S&O72 ch. 1 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `colloquial-contractions`
- **Form:** full vs short forms (*hindi/'di*, *iyan/'yan*, *iyon/'yun*, *ito/'to*, *huwag/'wag*, *mayroon/meron*).
- **Use:** The shortened forms of speech and chat: 'di, 'yan, 'yun, 'to, 'wag, meron, and kase for kasi. Full notes: `docs/curriculum/phonology/tl.md`.
- **Pitfalls:** not recognising short forms in audio; using them in formal writing.
- **Teach and prove:** listening first; register sort. Mastery: recognition at speed; production only in informal tasks. Scoring: transcript shows the form.
- **Sources:** [I]; frequency (judgement) (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `affix-sound-changes`
- **Form:** *o* → *u* before a suffix, stress shift, inserted *h* or *n* (*-hin*/*-han* only after vowel-final roots with no final glottal stop), vowel deletion (syncope) under suffixation; *-um-* and *-in-* become prefixes *um-*/*in-* on vowel-initial roots and *-in-* is often *ni-* before *l*/*y*/*w* [I]. The affix analyser (`docs/curriculum/frequency/tl.md`, Build) uses the same conditions.
- **Use:** What happens when a suffix is added: o becomes u, stress moves, an h or n is inserted, and some vowels drop. Full notes: `docs/curriculum/phonology/tl.md`.
- **Pitfalls:** keeping the root unchanged; wrong stress.
- **Teach and prove:** build suffixed forms from roots with the card showing stress. Mastery: ten correct suffixed spellings. Scoring: spelling in writing; stress later.
- **Sources:** S&O72 ch. 1 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `hyphen-and-loan-spelling`
- **Form:** hyphen after a consonant-final prefix before a vowel-initial root (marks the glottal stop), before English or proper-noun roots, and in full reduplication; respelled vs kept loans [V-doc: map, KWF loan rules, secondary]; hyphen rules [I]. (Added 9 Dec 2026.)
- **Use:** Spelling beyond ng and mga: the hyphen after a consonant-final prefix before a vowel (it shows the glottal stop), before English roots and in full reduplication; o and u in suffixed forms; respelled and unrespelled loans. Full notes: `docs/curriculum/phonology/tl.md`.
- **Pitfalls:** writing prefix + vowel root as one word; hyphenating CV reduplication of native roots (CV reduplication of English roots is hyphenated, as in `english-words-tagalog-grammar`).
- **Teach and prove:** sort-and-spell tasks. Mastery: correct hyphenation in ten forms. Scoring: spelling items in writing tasks; tolerated in chat.
- **Sources:** KWF 2014 [V, secondary, loans only]; [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `everyday-connectors`
- **Form:** *at*, *saka*, *pero*, *kasi*, *kaya*, *tapos*, *pagkatapos*.
- **Use:** linking simple sentences.
- **Pitfalls:** Register boundary: *tapos* and *kasi* are spoken; formal equivalents at B2.
- **Teach and prove:** combine-two-sentences tasks. Mastery: four connectors in a short text.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `invitations-and-arrangements`
- **Form:** *tara*, *gusto mo ba*, *sige*, contemplated forms, indirect declines (preview of `indirect-refusals-hiya`).
- **Use:** inviting, accepting, declining kindly, fixing time and place.
- **Pitfalls:** Register boundary: direct refusals are face-threatening.
- **Teach and prove:** chat role-play. Mastery: arranges a meeting and declines politely.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `online-transactions`
- **Form:** *paki-*, *po*, Taglish verbs, order-status vocabulary.
- **Use:** ordering online, delivery and courier chats, seller messages in Taglish.
- **Pitfalls:** Register boundary: sellers use *po*; buyers too.
- **Teach and prove:** simulated seller chat. Mastery: completes an order and a follow-up.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `relaying-the-main-point`
- **Form:** *sabi*, *daw* (preview), connectors.
- **Use:** telling someone the gist of a message or announcement.
- **Pitfalls:** Register boundary: neutral.
- **Teach and prove:** listen to a notice, relay it. Mastery: main point and two details relayed.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `group-task-language`
- **Form:** a what-do-you-think question with *tingin*, *tayo*, *sige*, *game*.
- **Use:** simple shared tasks.
- **Pitfalls:** Register boundary: *tayo* inclusiveness matters.
- **Teach and prove:** collaborative planning tasks. Mastery: suggests, asks and agrees.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `polite-requests`
- **Form:** *paki-*, *puwede po ba*, *sana*, *naman*, *makiki-* service requests (pass through, use, borrow) as A2 chunks, the pattern at B1 (`social-maki`, review A15).
- **Use:** requests to elders, staff and strangers.
- **Pitfalls:** Register boundary: imperatives without softeners are rude to elders.
- **Teach and prove:** addressee-switch request tasks. Mastery: softened requests in three settings.
- **Sources:** [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `informal-messages`
- **Form:** greetings and closings, short forms, chat spellings (*'yung*, *kase*, *pano*).
- **Use:** chats, texting, Taglish abbreviations.
- **Pitfalls:** Register boundary: chat spellings accepted, not shown as Okiri's own spelling.
- **Teach and prove:** reply to chat threads. Mastery: natural short messages.
- **Sources:** [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

## B1

43 concepts, in map order.

### `focus-selection`
- **Form:** choice among actor (*-um-*, *mag-*, *ma-*, *mang-*), object (*-in*, *i-*) and locative (*-an*) focus; no new affixes.
- **Use:** chosen by definiteness of the object, which participant the discourse tracks, and relativisation/cleft constraints [I; K93, H05].
- **Pitfalls:** actor-focus default; switching focus mid-story without reason; relativising a non-topic.
- **Teach and prove:** retell a clip keeping one participant as topic; error correction in connected text. Mastery: appropriate focus in a 150-word narrative.
- **Sources:** S&O72 ch. 5 [I]; K93 [I]; H05 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `abilitative-maka`
- **Form:** *maka-* / *naka-* (actor), *makapag-* / *nakapag-* (for *mag-* roots); *ma-* / *na-* object-focus abilitative. Ongoing and contemplated forms reduplicate in two ways, both accepted: spoken, the prefix syllable (*nakakapunta*, *makakapagluto* types); formal written, the root's first syllable (*nakapupunta*, *makapagluluto* types) [I; S&O72]. The completed *naka-*/*nakapag-* + *na* experience question (have you ever …) is taught as an A2 chunk (map, A2 placement).
- **Use:** being able to, managing to, getting to do.
- **Pitfalls:** *puwede* everywhere; confusing *naka-* abilitative with stative *naka-* (`stative-naka`, A2).
- **Teach and prove:** "did you manage to" dialogues. Mastery: five abilitative forms in context.
- **Sources:** S&O72 ch. 5 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `involuntary-na`
- **Form:** *na-* completed forms (*ma-* contemplated) of action roots.
- **Use:** things happening by accident (dropped, broken, forgot).
- **Pitfalls:** using deliberate *-in* forms for accidents, which sounds like confession of intent.
- **Teach and prove:** accident stories and complaints (`complaints-and-problems`). Mastery: accident reports with *na-*.
- **Sources:** S&O72 ch. 5 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `causative-pa`
- **Form:** *magpa-* (actor causer), *pa-* … *-in* (causee as topic), *ipa-* (thing as topic).
- **Use:** having, getting or letting someone do something (services: haircut, repair).
- **Pitfalls:** wrong participant marked as topic; *magpa-* vs *pa-…-in* confusion.
- **Teach and prove:** service errands. Mastery: three causative frames.
- **Sources:** S&O72 ch. 5 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `social-maki`
- **Form:** *maki-* (join in), *makiki-* (polite request: pass through, use, borrow).
- **Use:** social participation and polite asking.
- **Pitfalls:** *paki-* vs *maki-* swap.
- **Teach and prove:** contrast *paki-* (you do it) with *makiki-* (let me). Mastery: right choice in five requests.
- **Sources:** S&O72 ch. 5 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `reciprocal-mag-an`
- **Form:** *mag-* … *-an* (with reduplication for ongoing) for reciprocity (the help-each-other and write-to-each-other types); *magka-* for mutual relations (*magkapatid*-type). Some verbs are lexically reciprocal with plain *mag-* and no *-an* (the *usap* type) [I].
- **Use:** doing something to each other; being in a relation with each other.
- **Pitfalls:** using *sila* + plain verb for reciprocity; adding *-an* to lexical reciprocals.
- **Teach and prove:** relationship descriptions. Mastery: 8 of 10 reciprocal and relational forms.
- **Sources:** S&O72 ch. 5 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `pag-gerund`
- **Form:** *pag-* + root (for *-um-* roots), *pag-* + CV + root (for *mag-* roots), *pagka-* forms.
- **Use:** action nouns as topics and objects; *pag-* + root for "upon" (`time-clauses-tl`).
- **Pitfalls:** wrong reduplication; English gerund order.
- **Teach and prove:** hobby and rule statements. Mastery: action nouns in three roles.
- **Sources:** S&O72 ch. 7 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `nang-vs-ng`
- **Form:** *nang* (past "when", = *noong*; "so that", = *upang*/*para*; manner adverbs; between repeated verbs, as in `repetitive-actions`; *na* + linker) vs marker *ng*; same sound [V-doc: map, KWF via Wikipedia, for the spelling distinction; the function list is I].
- **Use:** spelling rule; natives often confuse them [I].
- **Pitfalls:** everyone, including heritage learners.
- **Teach and prove:** sort-by-function tasks; accepted as *ng* at A1–A2, flagged from B1 (map grading). Mastery: 90% correct spelling in writing.
- **Sources:** KWF 2014 [V, secondary]; S&O72 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `manner-adverbs`
- **Form:** adjective + linker before the verb, or verb + *nang* + adjective.
- **Use:** how something is done.
- **Pitfalls:** *ng* for *nang*; missing linker.
- **Teach and prove:** describe actions. Mastery: both orders correctly.
- **Sources:** S&O72 ch. 4 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `kung-conditionals`
- **Form:** *kung* + contemplated form; *kung hindi* (otherwise); *kung* = whether.
- **Use:** open conditions; indirect yes/no questions (`complement-clauses-tl`).
- **Pitfalls:** *kapag* vs *kung* nuance; completed form in open conditions.
- **Teach and prove:** if-then plans. Mastery: open conditions and *kung hindi*.
- **Sources:** S&O72 ch. 7 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `sana-optative`
- **Form:** clitic *sana* with contemplated (wish/hope) or completed forms (regret, should have).
- **Use:** wishes, hopes, polite requests, regrets.
- **Pitfalls:** *sana* clause-initially only; tense reading.
- **Teach and prove:** wishes and regrets tasks. Mastery: both uses.
- **Sources:** S&O72 ch. 6 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `reported-speech-daw`
- **Form:** clitic *daw/raw* (hearsay); *sabi* + *ng*-actor + *na* + clause; *tanong* … *kung*.
- **Use:** hearsay evidential and reporting; *daw* also marks rumours and second-hand facts.
- **Pitfalls:** omitting *daw* when relaying; English backshift.
- **Teach and prove:** relay tasks (`informal-go-between`). Mastery: correct *daw/raw* and reporting frames.
- **Sources:** S&O72 ch. 6 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `indefinites-kahit`
- **Form:** *kahit* + question word (*ano, sino, saan, kailan*); *kahit na* (even if).
- **Use:** free-choice "any"; concessive "even".
- **Pitfalls:** *kahit* without question word for "any".
- **Teach and prove:** choice dialogues. Mastery: four free-choice forms.
- **Sources:** S&O72 ch. 7 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `repetitive-actions`
- **Form:** root + *nang* + root; reduplicated roots; *paulit-ulit*.
- **Use:** doing again and again, continuously.
- **Pitfalls:** *ng* for *nang*.
- **Teach and prove:** describe habits and annoyances. Mastery: two repetition patterns.
- **Sources:** S&O72 ch. 5 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `past-narrative-aspect`
- **Form:** combination of completed, ongoing, recent-perfective forms with *noon*, *tapos*, *habang*, *bigla*.
- **Use:** background vs foreground in stories.
- **Pitfalls:** completed form for background; *habang* + completed.
- **Teach and prove:** retell a clip. Mastery: background/foreground marked correctly.
- **Sources:** S&O72 ch. 5 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `um-mag-contrast`
- **Form:** roots taking both *-um-* and *mag-* with meaning differences (e.g. directional or intensive readings) and roots taking only one [I; S&O72].
- **Use:** lexical; learnt per root.
- **Pitfalls:** wrong affix producing a different or non-existent word.
- **Teach and prove:** affix-per-root drills on the commonest 50 roots. Mastery: 85% correct affix choice.
- **Sources:** S&O72 ch. 5 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `discourse-particles`
- **Form:** *naman, nga, kaya, pala, yata, talaga, muna, man, kasi* (as particle).
- **Use:** softening, insisting, wondering, realising, hedging.
- **Pitfalls:** omission (sounds blunt); misplacement; overuse of *talaga*.
- **Teach and prove:** particle-insertion tasks with context cues; listening for attitude. Mastery: appropriate particle in five contexts.
- **Sources:** S&O72 ch. 6 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `epistemic-baka-siguro`
- **Form:** *baka*, *siguro*, *malamang*, *sigurado*, *tiyak*, formal *maaari*; *baka* + contemplated for warnings. (Added 9 Dec 2026.)
- **Use:** degrees of likelihood; *baka* also "lest". Strength ordering is [I] and needs the reviewers' check.
- **Pitfalls:** *baka* as certain; *siguro* as "sure" (false friend with Spanish *seguro*, es/pt-BR).
- **Teach and prove:** likelihood scales; prediction tasks. Mastery: four levels of certainty.
- **Sources:** S&O72 ch. 6 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `time-clauses-tl`
- **Form:** *bago* + infinitive; *habang*; *pagkatapos* (+ *ng* + noun or clause); *hanggang*; *noong* / *nang* (past when); *pag-* + root (upon). (Added 9 Dec 2026.)
- **Use:** sequencing events inside one sentence.
- **Pitfalls:** aspect on the verb after *bago*; *kapag* for past "when".
- **Teach and prove:** sequence tasks with picture strips. Mastery: five time clause types.
- **Sources:** S&O72 ch. 7 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `complement-clauses-tl`
- **Form:** verb of knowing/saying/thinking + *na* (complementiser) + clause; *kung* + clause (whether); question word + clause (indirect wh-). (Added 9 Dec 2026.)
- **Use:** reporting thoughts, knowledge and questions.
- **Pitfalls:** omitting *na*; direct-question order in indirect questions.
- **Teach and prove:** "I think / I don't know if" tasks. Mastery: three complement types.
- **Sources:** S&O72 ch. 7 [I]; K93 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `reduplication-tl`
- **Form:** full root reduplication (every, one by one), root reduplication + *-an* (pretend, toy), reduplicated colours and adjectives (somewhat), intensity reduplication. (Added 9 Dec 2026.)
- **Use:** productive word formation distinct from aspect CV reduplication.
- **Pitfalls:** confusing CV (aspect) with full reduplication; hyphen omission.
- **Teach and prove:** meaning-matching for reduplicated forms; build one per pattern. Mastery: four patterns recognised, two produced.
- **Sources:** S&O72 ch. 8 [I]; H05 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `work-and-study-vocab`
- **Form:** office and BPO work, school levels, exams, enrolment; largely Taglish. Size and band: ~80 Tagalog items plus English spans.
- **Use:** Office, BPO and call-centre work, school levels, exams and enrolment, largely in Taglish.
- **Pitfalls:** forcing formal Filipino terms where offices and schools use English; mapping school levels onto another country's system.
- **Teach and prove:** Entry data: English span flag; formal Filipino equivalent for school forms. job interview and school admin tasks. Mastery: describes work or study.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `technology-internet-vocab`
- **Form:** phones, load, data, apps, social media; Taglish verbs on English roots. Size and band: mostly English spans; ~30 Tagalog items.
- **Use:** Phones, load, data, apps, social media and the Taglish verbs built on them.
- **Pitfalls:** *load* read as weight rather than prepaid credit; English roots left without Tagalog affixes or given the wrong focus (`english-words-tagalog-grammar`).
- **Teach and prove:** Entry data: affix patterns used with English roots. tech-support chats. Mastery: handles a phone-load problem.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `housing-vocab`
- **Form:** renting, boarding house, condo, utilities, barangay, neighbours. Size and band: ~50 items.
- **Use:** Renting, the boarding house and condo, utilities, the barangay and neighbours.
- **Pitfalls:** *boarding house* and *condo* taken in their US or UK sense; *barangay* read as a neighbourhood only, missing its role as the smallest unit of government.
- **Teach and prove:** Entry data: loan flag. renting role-play. Mastery: negotiates a rental.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `everyday-admin-vocab`
- **Form:** IDs, barangay clearance, banks, remittances, government offices. Size and band: ~50 items; many English/acronym forms.
- **Use:** IDs, the barangay clearance, banks, remittances and government offices.
- **Pitfalls:** the barangay clearance confused with other clearances; English acronyms spelled out with the wrong letter names (`alphabet-and-spelling-aloud`).
- **Teach and prove:** Entry data: English vs Filipino form on official documents. form-filling and office dialogue. Mastery: completes an admin errand.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `false-friends`
- **Form:** Spanish- and English-derived words whose meanings shifted, keyed by native language. Size and band: ~40 items per native language list.
- **Use:** Spanish- and English-derived words whose meaning shifted in Tagalog, keyed by native language.
- **Pitfalls:** es and pt-BR (fr through shared Romance roots): trusting the source-language sense of a Spanish loan; en: English loans with Philippine senses taken in their home sense.
- **Teach and prove:** Entry data: source word, Tagalog meaning, native-language trap. es/pt-BR/fr: trap-identification; en: English-loan shifts. Mastery: 80% on trap items.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `cultural-values-vocab`
- **Form:** *hiya, utang na loob, pakikisama, bayanihan, malasakit, bahala na*. Size and band: ~15 core terms.
- **Use:** Hiya, utang na loob, pakikisama, bayanihan, malasakit and bahala na: what they mean and how they are used.
- **Pitfalls:** glossing *hiya* as shame only, *bahala na* as fatalism only and *utang na loob* as a money debt; using the words to stereotype.
- **Teach and prove:** Entry data: explanation of use, not just gloss; stereotype caution. scenario interpretation. Mastery: explains three values in context.
- **Sources:** [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `nasal-assimilation`
- **Form:** *mang-*, *pang-*, *sing-* nasal assimilates to the root's first consonant (*m* before labials, *n* before dentals), sometimes replacing it.
- **Use:** The final nasal of mang-, pang- and sing- merges with the first consonant of the root. Full notes: `docs/curriculum/phonology/tl.md`.
- **Pitfalls:** keeping *ng* + full root.
- **Teach and prove:** form-building tasks. Mastery: ten correct forms. Scoring: spelling in writing; the analyser must undo it (`docs/curriculum/frequency/tl.md`, Build).
- **Sources:** S&O72 ch. 1 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `intonation-and-particles`
- **Form:** melodies of statements, lists, questions, and final *eh*, *ha*, *'no*.
- **Use:** The melodies of statements, questions, lists and sentence-final eh, ha and 'no, and how they carry attitude. Full notes: `docs/curriculum/phonology/tl.md`.
- **Pitfalls:** flat delivery; English list intonation.
- **Teach and prove:** imitation with reference audio; attitude-identification in listening. Mastery (outside level-up, D8): 8 of 10 listening discriminations by label; production is scored only once the forced-alignment route exists (`docs/curriculum/phonology/tl.md`, Speech technology notes). Scoring: not scorable from transcripts.
- **Sources:** [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `spoken-fillers`
- **Form:** *ano*, *ganun*, *parang*, *ay*, *so*, *like*, *basically*.
- **Use:** real Taglish speech.
- **Pitfalls:** Register boundary: avoided in formal speech.
- **Teach and prove:** recognition in clips; light use in speaking tasks. Mastery: recognition.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `idioms`
- **Form:** attested expressions only (map, "Proving content and grading notes", item 5).
- **Use:** frequent idioms and body-part expressions.
- **Pitfalls:** Register boundary: some idioms are crude; flagged.
- **Teach and prove:** meaning matching from clips. Mastery: 15 idioms recognised.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `sequencing-a-story`
- **Form:** *una*, *tapos*, *pagkatapos*, *bigla*, *sa wakas*.
- **Use:** telling events in order.
- **Pitfalls:** Register boundary: *tapos* spoken; formal sequencing at B2.
- **Teach and prove:** picture-strip narration. Mastery: a 6-event story.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `expressing-opinion`
- **Form:** *sa tingin ko*, *para sa akin*, *feeling ko*.
- **Use:** giving and justifying opinions.
- **Pitfalls:** Register boundary: hedging expected (`hedging-and-nuance`).
- **Teach and prove:** opinion prompts. Mastery: opinion + reason.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `cause-and-consequence`
- **Form:** *kasi*, *dahil*, *kaya*, *kaya nga*, *dahil dito*.
- **Use:** explaining reasons and results.
- **Pitfalls:** Register boundary: *kasi* spoken; *dahil* neutral-formal.
- **Teach and prove:** why-questions. Mastery: three cause-result links.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `complaints-and-problems`
- **Form:** *po*, involuntary *na-*, *sana*, *paki-*.
- **Use:** polite complaints to sellers, landlords, customer service.
- **Pitfalls:** Register boundary: confrontation avoided; indirectness valued.
- **Teach and prove:** complaint role-plays. Mastery: resolves a problem politely.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `hopes-plans-ambitions`
- **Form:** *sana*, *balak*, *pangarap*, *gusto* + linker + *maging*.
- **Use:** talking about hopes and goals.
- **Pitfalls:** Register boundary: neutral.
- **Teach and prove:** goals interview. Mastery: hopes and plans with reasons.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `online-comments-and-replies`
- **Form:** Taglish reactions, particles, *po* in replies to creators.
- **Use:** comment sections under videos and posts.
- **Pitfalls:** Register boundary: bashing and slang are recognition only.
- **Teach and prove:** reply to comments. Mastery: three appropriate replies.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `summarising-a-short-text`
- **Form:** *ang sabi*, *daw*, connectors.
- **Use:** passing on the gist of an article or post.
- **Pitfalls:** Register boundary: neutral.
- **Teach and prove:** summary tasks. Mastery: accurate gist.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `checking-understanding`
- **Form:** a what-again request with *ulit*; an in-other-words check with *ibig sabihin*; a right? check with *tama* + *ba*.
- **Use:** asking for repetition and clarification.
- **Pitfalls:** Register boundary: *po* with elders.
- **Teach and prove:** clarification in noisy-audio tasks. Mastery: uses three strategies.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `informal-go-between`
- **Form:** *daw*, *sabi niya*, *tanong niya kung*.
- **Use:** relaying between a Tagalog speaker and a non-speaker.
- **Pitfalls:** Register boundary: respect forms kept when relaying elders' words.
- **Teach and prove:** mediation role-play. Mastery: accurate two-way relay.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `formal-register`
- **Form:** *ay* order, fewer English words, formal connectors, full forms (no contractions), and the formal reduplication after multi-syllable prefixes (root's first syllable repeated: the *nakatatawa*, *makapagluluto* types, against spoken *nakakatawa*, *makakapagluto*).
- **Use:** news, school, church, government.
- **Pitfalls:** Register boundary: formal Filipino vs everyday Taglish; the grader accepts both reduplication types everywhere and expects the formal type only in formal-writing items.
- **Teach and prove:** rewrite casual text formally. Mastery: a formal paragraph (~120 words) rated B1 on the register criterion of the rubric (default rule above), with formal reduplication in at least two forms.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `indirect-refusals-hiya`
- **Form:** non-committal answers by label (a we-will-see reply, *sige*, a Taglish try reply).
- **Use:** declining without saying no; reading such answers.
- **Pitfalls:** Register boundary: a direct *hindi* to a request can embarrass both sides.
- **Teach and prove:** interpret responses; decline politely. Mastery: reads and produces indirect refusals.
- **Sources:** [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `taglish-register-choice`
- **Form:** heavy Taglish (friends, vlogs, offices) vs Filipino (news, ceremonies, rural elders, formal writing).
- **Use:** choosing how much English to mix.
- **Pitfalls:** Register boundary: grader flags heavy English in formal items.
- **Teach and prove:** register-matching tasks. Mastery: appropriate mix in three settings.
- **Sources:** Bau04 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

## B2

28 concepts, in map order.

### `benefactive-ipag`
- **Form:** *ipag-* (for *mag-* roots) and *i-* (for *-um-* roots) with the beneficiary as topic.
- **Use:** doing something for someone; less frequent than *para sa* + noun in speech [I].
- **Pitfalls:** confusing benefactive *i-* with conveyance *i-*.
- **Teach and prove:** contrast with *para sa*; recognition then production. Mastery: three benefactive forms.
- **Sources:** S&O72 ch. 5 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `instrumental-ipang`
- **Form:** *ipang-* (instrument as topic), *ika-* (cause as topic).
- **Use:** written and formal; rarely produced in speech. **Recognition only.**
- **Pitfalls:** misreading the topic as the object.
- **Teach and prove:** reading comprehension; multiple choice on who/what did what. Needs the FE-21 recognition-only exemption (map). Mastery: 8 of 10 comprehension items (recognition only; feed clips count, default rule above).
- **Sources:** S&O72 ch. 5 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `stacked-affixes`
- **Form:** combined affixes read from the outside in (*makapagpa-*, *ipinapa-*, *pinaki-*).
- **Use:** layered meanings (ability + causation, etc.).
- **Pitfalls:** reading inner affix first.
- **Teach and prove:** decomposition tasks; build two-layer forms. Mastery: decomposes ten forms.
- **Sources:** S&O72 ch. 5 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `counterfactuals`
- **Form:** *kung* … *sana* + completed forms; formal *sana'y*.
- **Use:** unreal past conditions and regrets.
- **Pitfalls:** contemplated forms in unreal past.
- **Teach and prove:** "if only" tasks. Mastery: three counterfactuals.
- **Sources:** S&O72 ch. 7 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `formal-connectors`
- **Form:** *upang*, *sapagkat*, *subalit*, *ngunit*, *samantalang*, *bagaman*, *gayunman*.
- **Use:** news and essays; in FineWeb-2 web text *upang* is about half as frequent as *para* [V computed, `docs/curriculum/frequency/tl.md`, Checks], a sign of written register.
- **Pitfalls:** using them in casual speech (sounds stilted).
- **Teach and prove:** convert spoken connectors to formal ones. Mastery: formal paragraph with four connectors.
- **Sources:** S&O72 ch. 7 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `nominalised-predicates`
- **Form:** *ang* + verb as subject of a nominal predicate; clefts for contrast.
- **Use:** "what he did was …" in argument.
- **Pitfalls:** focus mismatch in the nominalised verb.
- **Teach and prove:** contrastive statements. Mastery: two contrastive structures.
- **Sources:** S&O72 ch. 9 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `agentless-object-focus`
- **Form:** object-focus verb with no *ng*-actor.
- **Use:** Tagalog's passive equivalent in news and notices.
- **Pitfalls:** adding a by-phrase calque; actor focus with indefinite actor.
- **Teach and prove:** news-headline rewriting. Mastery: agentless reports.
- **Sources:** K93 [I]; H05 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `aspect-nuance`
- **Form:** contemplated for imminent and hypothetical; ongoing for repeated past; aspect in requests.
- **Use:** fine aspect distinctions.
- **Pitfalls:** tense mapping.
- **Teach and prove:** contrastive pairs by label. Mastery: correct nuance in 8 of 10.
- **Sources:** S&O72 ch. 5 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `ellipsis-and-reference-tl`
- **Form:** zero topic or actor when known; demonstratives and their *ng*/*sa* forms (*nito*, *doon*) for back-reference. (Added 9 Dec 2026.)
- **Use:** cohesion across clauses when focus changes.
- **Pitfalls:** repeating full nouns (en); losing track of who acted after a focus change.
- **Teach and prove:** reference-tracking questions on texts; write a linked paragraph. Mastery: unambiguous reference in a 200-word text.
- **Sources:** H05 [I]; K93 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `news-and-media-vocab`
- **Form:** broadcast and tabloid news words (*balita*, *ulat*, *nasawi*, *sugatan*). Size and band: ~100 items, band 3,001–5,000.
- **Use:** Broadcast and tabloid news vocabulary: balita, ulat, nasawi, sugatan, imbestigasyon.
- **Pitfalls:** tabloid and broadcast words (*nasawi*, *sugatan*) used in conversation where speech uses everyday words; news register copied into chat.
- **Teach and prove:** Entry data: register (broadsheet, tabloid, broadcast). news listening. Mastery: follows a news item.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `society-politics-vocab`
- **Form:** government, elections, barangay, Senate, courts, social issues. Size and band: ~100 items.
- **Use:** Government, elections, the barangay, the Senate and courts, and social issues.
- **Pitfalls:** barangay and national offices mapped onto another country's; politically charged terms used without knowing their charge.
- **Teach and prove:** Entry data: formal vs Taglish term; sensitivity flag. news summaries. Mastery: discusses an issue neutrally.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `business-and-economy-vocab`
- **Form:** inflation, jobs, OFW work, remittances. Size and band: ~80 items; much Taglish.
- **Use:** Prices, inflation, jobs, overseas work and remittances, mostly in Taglish.
- **Pitfalls:** formal Filipino economy terms used where speech uses English; OFW and remittance terms treated as neutral when they can be sensitive in a family.
- **Teach and prove:** Entry data: English span flag. economic news. Mastery: explains a price change.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `science-environment-vocab`
- **Form:** typhoons, floods, earthquakes, volcanoes, climate, health science. Size and band: ~80 items.
- **Use:** Typhoons, floods, earthquakes and volcanoes, climate and health science.
- **Pitfalls:** deep Tagalog coinages used where natives use English; disaster words used lightly.
- **Teach and prove:** Entry data: formal Filipino vs English term. disaster bulletins. Mastery: understands a bulletin.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `arts-culture-vocab`
- **Form:** OPM, teleserye, film, literature, festivals. Size and band: ~80 items.
- **Use:** OPM, teleserye, film, literature, festivals and fiestas.
- **Pitfalls:** *teleserye* taken as any TV series rather than the Filipino TV drama serial; OPM read as one genre rather than a label for Filipino popular music across genres.
- **Teach and prove:** Entry data: proper names separate from lemmas. reviews and discussions. Mastery: discusses a show.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `word-building`
- **Form:** *ka-* … *-an*, *pang-*, *pala-*, *taga-*, *ma-* … *-in*, *mapag-*; compounds. Size and band: patterns, not counts.
- **Use:** Ka- … -an, pang-, pala-, taga-, ma- … -in and mapag- for nouns, adjectives and agent words.
- **Pitfalls:** putting an affix on a root that does not take it; reading *ka-* … *-an* only as an abstract noun and missing its place and collective senses; *pala-* (habitual) confused with *mapag-*.
- **Teach and prove:** Entry data: affix meaning, productivity. derive and interpret new forms. Mastery: 80% on unseen derivations.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `connected-speech-reductions`
- **Form:** dropped vowels, merged particles, clipped pronouns in fast speech; stress and intonation that still mark contrast and focus at speed (`cando.b2.phonology`).
- **Use:** Syllables and words merged in fast speech: dropped vowels, merged particles and clipped pronouns; and how stress and intonation still mark contrast and focus at speed. Full notes: `docs/curriculum/phonology/tl.md`.
- **Pitfalls:** failure to parse fast speech.
- **Teach and prove:** slow-to-fast listening ladders. Mastery (outside level-up, D8): 8 of 10 listening discriminations by label; production is scored only once the forced-alignment route exists (`docs/curriculum/phonology/tl.md`, Speech technology notes). Scoring: listening comprehension only.
- **Sources:** [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `argument-connectors`
- **Form:** *una sa lahat*, *bukod dito*, *sa kabilang banda*, *kaya naman*.
- **Use:** structured argument.
- **Pitfalls:** Register boundary: formal-neutral.
- **Teach and prove:** argument outlines. Mastery: four connectors used.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `concession-and-opposition`
- **Form:** *kahit na*, *bagaman*, *pero*, *subalit*, *gayunpaman*.
- **Use:** conceding and contrasting.
- **Pitfalls:** Register boundary: *pero* spoken, others formal.
- **Teach and prove:** pros-and-cons tasks. Mastery: concession in speech and writing.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `facilitating-a-discussion`
- **Form:** question frames with *po*, *tayo*, turn-giving.
- **Use:** inviting views and moving talk on.
- **Pitfalls:** Register boundary: seniority shapes who speaks first.
- **Teach and prove:** group discussion tasks. Mastery: chairs a short discussion.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `hedging-and-nuance`
- **Form:** *yata*, *siguro*, *parang*, *medyo*, *baka*.
- **Use:** softening claims.
- **Pitfalls:** Register boundary: unhedged claims sound arrogant.
- **Teach and prove:** soften strong statements. Mastery: appropriate hedging.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `online-collaboration`
- **Form:** linking replies, *tayo*, polite reminders.
- **Use:** group chats and shared tasks.
- **Pitfalls:** Register boundary: tone management.
- **Teach and prove:** simulated group chat. Mastery: keeps a task on track.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `polite-disagreement`
- **Form:** hedges + *pero*; *sa tingin* + *ng*-pronoun + *lang* (label).
- **Use:** disagreeing without loss of face.
- **Pitfalls:** Register boundary: never direct contradiction of elders.
- **Teach and prove:** disagreement role-plays. Mastery: disagrees without offence.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `reformulating`
- **Form:** *ibig kong sabihin*, *ang punto ko*, *in other words*.
- **Use:** saying it another way.
- **Pitfalls:** Register boundary: neutral.
- **Teach and prove:** paraphrase tasks. Mastery: three reformulations.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `relaying-detailed-arguments`
- **Form:** *daw*, *ayon sa*, reporting verbs.
- **Use:** passing on arguments and stance from news or discussions.
- **Pitfalls:** Register boundary: formal when relaying news.
- **Teach and prove:** mediation tasks. Mastery: stance and two arguments relayed.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `structuring-an-argument`
- **Form:** argument connectors.
- **Use:** claim, reasons, example, conclusion.
- **Pitfalls:** Register boundary: spoken Taglish vs written Filipino.
- **Teach and prove:** short essay and talk. Mastery: structured argument.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `verb-noun-collocations`
- **Form:** collocations by label (make a decision, give an opinion) and Taglish equivalents.
- **Use:** fixed verb-noun pairs.
- **Pitfalls:** Register boundary: formal vs Taglish variants.
- **Teach and prove:** collocation matching. Mastery: 20 collocations.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `professional-writing-register`
- **Form:** mostly English or formal Filipino.
- **Use:** work emails, reports, notices.
- **Pitfalls:** Register boundary: when each is expected.
- **Teach and prove:** write a notice in formal Filipino. Mastery: appropriate register choice.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `taglish-social-varieties`
- **Form:** recognition of markers by label.
- **Use:** conyo, upper-class English-heavy speech, provincial-accented Tagalog, youth styles.
- **Pitfalls:** Register boundary: **recognition only**; learners should not imitate.
- **Teach and prove:** identify the variety in clips. Mastery: recognition.
- **Sources:** [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

## C1

22 concepts, in map order.

### `deep-affixation-recognition`
- **Form:** literary and formal affixes, for example *magsi-* / *magsipag-* (plural actors), *ipinang-*, and rare stacked combinations [I]. (*pakiki-* and *mapag-* are not here: they are everyday and taught earlier in `social-maki`, `cultural-values-vocab` and `word-building`.)
- **Use:** literature and formal prose. **Recognition only.**
- **Pitfalls:** misparse.
- **Teach and prove:** reading comprehension; decomposition MCQ. FE-21 exemption needed. Mastery: 8 of 10 decomposition or comprehension items (recognition only).
- **Sources:** S&O72 [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `creative-affixation`
- **Form:** *pa-* (pretending), *nag-* + English, *ma-* + English adjectives.
- **Use:** comedy and social media play; productive.
- **Pitfalls:** forms natives do not use; register misjudgement.
- **Teach and prove:** interpret and produce attested patterns only. Mastery: two playful forms used appropriately.
- **Sources:** [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `formal-syntax-control`
- **Form:** long *ay* sentences, stacked relative clauses, nominalisations.
- **Use:** essays and speeches.
- **Pitfalls:** losing focus agreement in long clauses.
- **Teach and prove:** essay writing with feedback. Mastery: 400-word essay with controlled syntax.
- **Sources:** [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `academic-lexicon`
- **Form:** university Filipino and English replacements. Size and band: ~200 items, band 5,001–7,000.
- **Use:** The Filipino of the university, with the English terms that usually replace it.
- **Pitfalls:** purist Filipino terms where academics speak English, and English where a Filipino-medium text expects the Filipino term.
- **Teach and prove:** Entry data: Filipino term, English term usually used. academic reading. Mastery: reads an academic text.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `proverbs-and-references`
- **Form:** *salawikain*, sayings, film/song/history references. Size and band: ~60 items, attested only.
- **Use:** Salawikain, sayings, and references to film, teleserye, songs and history.
- **Pitfalls:** altering or inventing a *salawikain*; using a reference outside the generation that knows it.
- **Teach and prove:** Entry data: source citation. meaning and use matching. Mastery: explains ten.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `synonym-precision`
- **Form:** near-synonyms of native, Spanish and English origin. Size and band: pattern concept.
- **Use:** Choosing among near-synonyms of native, Spanish and English origin.
- **Pitfalls:** treating native, Spanish and English synonyms as interchangeable when they differ in register and warmth.
- **Teach and prove:** Entry data: connotation and register. choose-the-word tasks. Mastery: 80%.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `youth-slang-recognition`
- **Form:** syllable-reversal slang, swardspeak, online slang. Size and band: attested only; dates fast.
- **Use:** Syllable-reversal slang, gay lingo (swardspeak) and fast-changing online slang; recognition only, never graded as production.
- **Pitfalls:** producing slang, which dates fast and can offend; misreading swardspeak as plain Tagalog. Recognition only.
- **Teach and prove:** Entry data: date attested, source. **recognition only**, never graded as production. Mastery: 8 of 10 comprehension items (recognition only; feed clips count, default rule above).
- **Sources:** [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `deep-tagalog-lexicon`
- **Form:** purist coinages natives recognise but rarely say. Size and band: ~100 items.
- **Use:** Deep or purist Tagalog words, many coined to replace loans, that natives recognise but rarely say; recognition only.
- **Pitfalls:** producing purist coinages in everyday talk, where they sound stiff or comic. Recognition only.
- **Teach and prove:** Entry data: everyday equivalent. **recognition only**; reading tasks. Mastery: 8 of 10 comprehension items (recognition only; feed clips count, default rule above).
- **Sources:** [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `expressive-intonation`
- **Form:** sarcasm, teasing, surprise, emphasis melodies.
- **Use:** Intonation for sarcasm, teasing, surprise and emphasis. Full notes: `docs/curriculum/phonology/tl.md`.
- **Pitfalls:** missed sarcasm.
- **Teach and prove:** attitude identification; imitation. Mastery (outside level-up, D8): 8 of 10 listening discriminations by label; production is scored only once the forced-alignment route exists (`docs/curriculum/phonology/tl.md`, Speech technology notes). Scoring: listening-based only.
- **Sources:** [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `debate-and-persuasion`
- **Form:** argument connectors, hedges, rhetorical questions.
- **Use:** arguing a case formally and in Taglish.
- **Pitfalls:** Register boundary: face-saving still expected.
- **Teach and prove:** debate tasks. Mastery: a typed argued case of ~300 words (spoken once a recogniser is routed) rated C1 on the rubric's coherence, range and register criteria (default rule above).
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `explaining-cultural-references`
- **Form:** explanatory frames.
- **Use:** explaining Filipino references to outsiders and vice versa.
- **Pitfalls:** Register boundary: avoid stereotypes.
- **Teach and prove:** explain a reference from a clip. Mastery: clear explanation.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `idiomatic-fluency`
- **Form:** idioms and particles in combination.
- **Use:** fast conversation.
- **Pitfalls:** Register boundary: natural, not forced.
- **Teach and prove:** conversation tasks scored for naturalness. Mastery: rated natural.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `irony-and-understatement`
- **Form:** intonation plus particles.
- **Use:** comedy, teasing (*asaran*), comments.
- **Pitfalls:** Register boundary: teasing elders is risky.
- **Teach and prove:** interpret sarcasm in clips. Mastery: 80% interpretation.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `steering-a-discussion`
- **Form:** open questions, summaries.
- **Use:** guiding groups.
- **Pitfalls:** Register boundary: seniority.
- **Teach and prove:** facilitation. Mastery: steers to a decision.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `storytelling-and-anecdote`
- **Form:** narrative aspect, particles, fillers.
- **Use:** *kuwento*: long, digressive, funny stories.
- **Pitfalls:** Register boundary: informal.
- **Teach and prove:** tell an anecdote. Mastery: a typed anecdote of ~350 words rated C1 for coherence and range, and 8 of 10 comprehension items on *kuwento* clips from the feed.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `synthesis-of-sources`
- **Form:** *ayon sa*, reporting frames.
- **Use:** combining Filipino and English sources.
- **Pitfalls:** Register boundary: formal.
- **Teach and prove:** synthesis writing. Mastery: two-source synthesis.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `wordplay-and-humour`
- **Form:** attested examples only.
- **Use:** puns, *hugot* lines, *banat*.
- **Pitfalls:** Register boundary: some humour is crude.
- **Teach and prove:** explain jokes from clips. Mastery: explains three.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `written-cohesion`
- **Form:** formal connectors, reference (`ellipsis-and-reference-tl`).
- **Use:** long Filipino texts.
- **Pitfalls:** Register boundary: formal.
- **Teach and prove:** essay cohesion scoring. Mastery: cohesive essay.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `register-switching`
- **Form:** register markers.
- **Use:** moving among formal Filipino, Taglish, English-heavy speech.
- **Pitfalls:** Register boundary: setting and addressee.
- **Teach and prove:** same content in three registers. Mastery: appropriate switching.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `online-tone-and-register`
- **Form:** respect, teasing, avoiding *mayabang* impressions.
- **Use:** comments, group chats, posts.
- **Pitfalls:** Register boundary: public vs private.
- **Teach and prove:** rewrite posts for tone. Mastery: tone-appropriate posts.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `strong-language-awareness`
- **Form:** strength scale by label; no examples in content beyond attested clips.
- **Use:** swearing and insults.
- **Pitfalls:** Register boundary: **recognition only**; learners should not use.
- **Teach and prove:** strength rating in listening. Mastery: 8 of 10 comprehension items (recognition only; feed clips count, default rule above).
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `literary-and-journalistic-register`
- **Form:** register features.
- **Use:** broadsheet, tabloid, broadcast, literary prose and poetry.
- **Pitfalls:** Register boundary: genre.
- **Teach and prove:** register identification; short imitation. Mastery: identifies four registers.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

## C2

16 concepts, in map order.

### `regional-tagalog-recognition`
- **Form:** Batangas, Bulacan, Quezon, Marinduque forms and particles.
- **Use:** **recognition only.**
- **Pitfalls:** mistaking regional particles for errors.
- **Teach and prove:** regional clip comprehension. FE-21 exemption needed. Mastery: 8 of 10 comprehension items (recognition only; feed clips count, default rule above).
- **Sources:** [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `archaic-literary-forms`
- **Form:** older literature, songs, prayers; pre-1987 spelling (*c*, *qu*, *manga*).
- **Use:** **recognition only**; Gutenberg read shelf (`asian.md` §9 [V-doc]).
- **Pitfalls:** misreading old spelling.
- **Teach and prove:** read-along with modern-spelling versions. FE-21 exemption needed. Mastery: 8 of 10 comprehension items (recognition only; feed clips count, default rule above).
- **Sources:** [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `connotation-and-nuance`
- **Form:** what native, Spanish or English word choice signals. Size and band: pattern concept.
- **Use:** What a native, Spanish or English word choice says about the speaker and the moment.
- **Pitfalls:** missing what an English or a Tagalog word choice says about class or closeness; Spanish-derived words that sound old-fashioned used as neutral.
- **Teach and prove:** Entry data: connotation labels. explain word-choice effects. Mastery: 80%.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `rare-and-literary-lexicon`
- **Form:** literature, poetry, oratory. Size and band: band 7,001–10,000+.
- **Use:** The vocabulary of literature, poetry and oratory.
- **Pitfalls:** literary words used in conversation; archaic spellings misread (`archaic-literary-forms`).
- **Teach and prove:** Entry data: literary flag. literary reading. Mastery: reads a poem with support.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `prosody-for-precision`
- **Form:** full control of stress, glottal stops and melody.
- **Use:** Full control of stress, glottal stops and melody so that every shade of meaning is clear. Full notes: `docs/curriculum/phonology/tl.md`.
- **Pitfalls:** residual stress and glottal errors.
- **Teach and prove:** reference-audio comparison. Mastery (outside level-up, D8): 8 of 10 listening discriminations by label; production is scored only once the forced-alignment route exists (`docs/curriculum/phonology/tl.md`, Speech technology notes). Scoring: later phoneme scoring.
- **Sources:** [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `regional-accents`
- **Form:** provincial Tagalog and Tagalog of Cebuano, Ilocano and other first-language speakers.
- **Use:** Recognising the Tagalog of Batangas and other provinces, and Tagalog spoken by Cebuano, Ilocano and other first-language speakers; recognition only. Full notes: `docs/curriculum/phonology/tl.md`.
- **Pitfalls:** comprehension loss.
- **Teach and prove:** accent-identification and comprehension. Mastery: 8 of 10 comprehension items (recognition only; feed clips count, default rule above). Scoring: listening only. **Recognition only.**
- **Sources:** [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `allusion-and-wordplay`
- **Form:** attested examples.
- **Use:** layered allusions to songs, films, politics, religion.
- **Pitfalls:** Register boundary: political and religious sensitivity.
- **Teach and prove:** explain allusions. Mastery: explains five.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `building-consensus`
- **Form:** face-saving frames.
- **Use:** guiding a group to agreement.
- **Pitfalls:** Register boundary: seniority.
- **Teach and prove:** consensus tasks. Mastery: reaches agreement.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `explaining-how-a-text-works`
- **Form:** analytical frames.
- **Use:** slant, register, irony in texts.
- **Pitfalls:** Register boundary: formal.
- **Teach and prove:** text analysis. Mastery: clear analysis.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `fine-modification`
- **Form:** particles, adverbs, aspect.
- **Use:** precise qualification.
- **Pitfalls:** Register boundary: all registers.
- **Teach and prove:** nuance rewriting. Mastery: 8 of 10 nuance-rewrite items judged correct by the rubric, with particles, aspect, focus and clitic order intact (also proves `cando.c2.grammar`).
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `genre-conventions`
- **Form:** genre features.
- **Use:** columns, speeches, reviews, letters.
- **Pitfalls:** Register boundary: formal.
- **Teach and prove:** genre writing. Mastery: two genres.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `managing-online-friction`
- **Form:** de-escalation frames.
- **Use:** bashers and misunderstandings.
- **Pitfalls:** Register boundary: public tone.
- **Teach and prove:** reply scenarios. Mastery: calm, effective replies.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `self-repair-and-restructuring`
- **Form:** fillers and restarts.
- **Use:** smooth mid-sentence repair.
- **Pitfalls:** Register boundary: natural.
- **Teach and prove:** spontaneous speech rating. Mastery: in 5 typed or spoken turns with an injected mid-turn change of plan, the learner restructures with a repair marker and keeps focus, markers and clitic order correct (C2 grammatical control, `cando.c2.grammar`).
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `social-meaning-of-variation`
- **Form:** sociolinguistic labels.
- **Use:** what Taglish, conyo, provincial and deep Tagalog signal.
- **Pitfalls:** Register boundary: avoid stereotyping.
- **Teach and prove:** discussion and analysis. Mastery: explains social meaning.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `institutional-and-diplomatic-register`
- **Form:** formal frames.
- **Use:** government, church, diplomatic Filipino.
- **Pitfalls:** Register boundary: highest formality.
- **Teach and prove:** read and draft institutional texts. Mastery: a formal letter.
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].

### `cross-cultural-mediation`
- **Form:** explanatory and bridging frames.
- **Use:** mediating between the Philippines, the diaspora and outsiders.
- **Pitfalls:** Register boundary: sensitivity to heritage identity.
- **Teach and prove:** mediation scenarios. Mastery: two mediation scenarios rated C2 on the rubric's mediation criterion (content accurate, register suited to both sides).
- **Sources:** CEFR (shared id); [I] (map source column). Map row and description: `docs/curriculum/tl.md` [V-doc]. Statements in this entry not tagged otherwise are [I].
