# Croatian (hr): grammar and usage notes

```gate
language: hr
concepts: 232
written_by: Claude, session 8 author and resolver 2026-12-09; migrated to docs/languages/STANDARD.md §2.2 by session 8 (languages B) 2026-12-09
```

**Status:** author draft and resolver revision, session 8 (languages B), 9 December 2026, migrated the
same day from the interim format (`docs/curriculum/notes/README.md`) to `docs/languages/STANDARD.md`
§2.2. **AI only:** no native speaker or Croatian linguist has reviewed any of it, and none is assumed
or promised. Two independent AI reviewer passes and the resolution are in
`docs/curriculum/reviews/hr.md`.

**Map:** `docs/curriculum/hr.md`, 232 concepts (231 reviewed, plus `adverbs-from-adjectives` added in
the migration for the `g-adverbs` domain); 208 count for level-up. One entry per concept below, in map
order.

**What moved where in the migration.** The completeness table (old §1) is now the map's
`## Completeness checklist` (coverage block, with the old table kept beneath it). The pronunciation,
tone and phoneme notes (old §3) are `docs/curriculum/phonology/hr.md`. The frequency vocabulary plan
(old §4) is `docs/curriculum/frequency/hr.md`. The open questions (old §5) are owner rows in the review
log and items in the map's "Judgement calls to verify"; they are also kept at the end of this file.
**Field mapping:** old *Form* → **Form** (vocabulary: scope, size, entry data and rank band;
pronunciation: the contrast; phrasing: the frame by label); old *Meaning and use* or *Situation* and
*Register boundary* → **Use** (where a block had neither, the map description is quoted, tagged
[V-doc]); old *Typical errors* → **Pitfalls** (138 blocks had none: their Pitfalls were written in the
migration, tagged "[I; written in the STANDARD migration]", and listed in the review file's
post-review changes); old *Teach and test*, *Scoring* and *Mastery* → **Teach and prove**; the map
row's source cell plus the review trail → **Sources**.

**Variety taught** (from the map): Standard Croatian (*hrvatski standardni jezik*), Štokavian-based,
ijekavian, Latin script (*gajica*), *Hrvatski pravopis* (IHJJ 2013) as the orthographic reference;
regional colloquial forms accepted in speech and recognised; Bosnian, Montenegrin and Serbian
recognised from C1 and never called "wrong Croatian" [V-doc: `docs/curriculum/hr.md` header].

**Verified today (9 December 2026):**
- FrequencyWords repository: README licence lines, the MIT `LICENSE` file, and the Croatian
  `content/2018/hr/hr_50k.txt` file downloaded and counted [V; `frequency/hr.md`].
- wordfreq README: Croatian shares one word list with Bosnian and Serbian; data CC BY-SA 4.0 [V].
- CLASSLA (the Stanza fork for South Slavic): README (standard and non-standard Croatian models)
  and its `LICENSE` file (Apache 2.0, inherited from Stanford Stanza) [V]; PyPI metadata for
  `classla` 2.2.3 states no licence [V].
- ParlaSpeech-HR 2.0 landing page (hdl 11356/1914) links CC BY-SA 4.0 [V].
- UD_Croatian-SET `LICENSE.txt`: CC BY-SA 4.0 [V].
- Not reachable today: the Leipzig Corpora Collection download page (anti-bot challenge), the
  CLARIN.SI repository search (HTTP 429). `hr_full.txt` failed for the author (HTTP 429) and was
  downloaded by the resolver later the same day (`frequency/hr.md`, Checks).
- Resolver, 9 December 2026: *Hrvatski pravopis* §8.7 *Zarez*, https://pravopis.hr/pravilo/zarez/60/ [V].

**Evidence tags** as in `docs/languages/STANDARD.md`: [V] opened at a named source (URL in Sources at
the end); [V computed] computed from a named file; [V-doc] from an Okiri document (named); [I] the
writer's knowledge, unchecked; *(judgement)* a choice. **Every Croatian form in this file is a label
(morpheme, ending, function word, particle or single citation form) and is [I] unless tagged
otherwise.** No example sentences.

**Recognition-only concepts** (map descriptions end "recognition only"; for
`ConceptTaxonomy.recognitionOnlyIds`; the grammar ones need the FE-21 owner exemption from the
one-productive-use rule): grammar `aorist-recognition`, `pluperfect-recognition`,
`literary-tenses-recognition`, `colloquial-syntax`, `literary-and-archaic-forms`; vocabulary
`everyday-slang-and-loans`, `regional-lexical-variation`, `colloquial-lexicon`; register
`strong-language-awareness`, `neighbouring-standards`, `dialect-awareness`; pronunciation
`pitch-accent-recognition`, `pitch-accent-and-meaning`, `proclitic-stress-shift`,
`dialect-pronunciation`, `regional-accents` (16 ids). The few aorist chunks natives use are produced
inside `storytelling-and-anecdote`, not in `aorist-recognition`.

**Mastery evidence (resolver, 9 Dec 2026).** Every block ends with a **Mastery** line in three
parts, following `MasteryRule` (recognition, recall and, for grammar, one productive use, on two
days; booked from lessons and the For you feed; watching never counts):
- **Lesson path:** the recognition item and the recall item, with a threshold.
- **Feed path:** a graded clip item (pick the form or frame heard, tap the ending, pick the register).
  Where a hand-written "mastery =" line names no feed item, the category default applies: grammar 3
  graded clip items on 2 days; vocabulary 8/10 graded taps per lemma; phrasing and register 3 graded
  clip items.
- **Productive use:** for grammar a typed answer or a Talk/Text scene target; for phrasing and
  register a scene turn. Recognition-only concepts (list above) need none.
- **Vocabulary sets:** the concept counts as mastered when 80% of its lemmas are proven.
Category defaults were added by the resolver to the 176 blocks that had no criterion; blocks
edited for review findings keep their hand-written criteria *(judgement)*.

Native-language codes: en, es, zh-Hans, hi, pt-BR, fr.

## A1

### `noun-gender-endings`
- **Form:** masculine zero ending (consonant); feminine -*a*; neuter -*o*/-*e*; exceptions learnt per noun (masculine -*a* type *tata*; feminine consonant type *stvar*, *noć*).
- **Use:** gender drives every agreement (adjective, participle, pronoun); grammatical, not natural, except for persons.
- **Pitfalls:** en, zh-Hans, hi-speakers skip gender; es, pt-BR, fr learners transfer their own gender for cognates; everyone treats -*a* masculines as feminine.
- **Teach and prove:** noun always shown with a gender colour; sort-by-ending tiles, then agreement with *moj*/*moja*/*moje*; mastery = 90% gender choice on unseen frequent nouns, exceptions flagged.
- **Sources:** HG [I]; Croaticum A1 [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `no-articles`
- **Form:** no article morpheme; *jedan* and demonstratives as optional markers.
- **Use:** definiteness from context, word order (known before new) and demonstratives.
- **Pitfalls:** es, pt-BR, fr, en over-use *jedan* and *taj* as articles; zh-Hans and hi have no problem.
- **Teach and prove:** recognition first (translate from Croatian, choose "a" or "the" by context); productive check: no stray *jedan*/*taj* in short descriptions. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `personal-pronouns-and-drop`
- **Form:** *ja, ti, on, ona, ono, mi, vi, oni, one, ona* (nominative only at A1).
- **Use:** subject pronoun dropped by default; present only for contrast or emphasis.
- **Pitfalls:** en, fr, zh-Hans over-use pronouns; es, pt-BR transfer pro-drop well; three third-plural genders are new to all.
- **Teach and prove:** contrast pairs (pronoun vs no pronoun) in listening; production graded neutral on pronoun use but flagged when every clause has one. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `biti-present`
- **Form:** clitics *sam, si, je, smo, ste, su*; stressed *jesam, jesi, jest(e), jesmo, jeste, jesu*; negative *nisam, nisi, nije, nismo, niste, nisu*.
- **Use:** copula and auxiliary; clitic in statements, stressed form in short answers and at the start of yes/no questions.
- **Pitfalls:** all groups start a clause with the clitic *sam*; zh-Hans and hi drop the copula.
- **Teach and prove:** three-row table (clitic / stressed / negative); short-answer drills; mastery = correct form choice in answer, statement and negation.
- **Sources:** HG [I]; Croaticum A1 [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `present-tense-classes`
- **Form:** endings in -*m, -š, -Ø, -mo, -te, -ju/-e/-u* over three theme vowels -*a-*, -*i-*, -*e-*; *mogu* and *hoću* irregular in 1sg.
- **Use:** present of both aspects; imperfective for the real present.
- **Pitfalls:** guessing the present stem from the infinitive (the type *pisati* → *piš-*); en and zh-Hans drop endings.
- **Teach and prove:** each verb card carries infinitive + 1sg + 3pl; recall of 3pl ending is the hardest test; mastery = 30 frequent verbs in all persons.
- **Sources:** HG [I]; Croaticum A1 [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `imati-and-nema`
- **Form:** *imam … imaju*; *nemam … nemaju*; impersonal *ima* / *nema* + genitive.
- **Use:** possession and existence; *nema* + genitive is the everyday "there isn't any".
- **Pitfalls:** using the nominative after *nema*; using *biti* for existence (es *hay*, fr *il y a* transfer is fine, en "there is" leads to *je*).
- **Teach and prove:** shop and café chunks first; then genitive after *nema* as a recognised pattern; full genitive comes at A2. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]; spoken-usage note [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `negation-ne`
- **Form:** *ne* written apart before the verb; fused *nisam*, *nemam*, *neću*; *nitko*, *ništa*, *nikad*, *nigdje* with *ne*.
- **Use:** negative concord is obligatory.
- **Pitfalls:** en drops *ne* with *ništa* (single negation); writing *ne* joined to verbs other than the fused three.
- **Teach and prove:** error-spotting on single negation; spelling test on *ne* apart; *neću*/*ne ću* both accepted (map judgement call 3). Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]; Pravopis [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `yes-no-questions`
- **Form:** verb + *li*; *je li* / spoken *jel*; intonation only; *da li* (recognised, less typical of the standard).
- **Use:** *li* attaches after the first word (verb); *je li* is a frame for any statement.
- **Pitfalls:** en and fr insert an auxiliary; learners put *li* at the end; *da li* over-produced from other courses.
- **Teach and prove:** tile ordering for *li* questions; listening for intonation-only questions; *da li* accepted in speech, the grader notes the Croatian preference. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]; spoken-usage note [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `question-words`
- **Form:** *što* (spoken *šta* accepted), *tko* (spoken *ko*), *gdje* (spoken *di*), *kad(a)*, *kako*, *koliko*, *zašto*, *koji*.
- **Use:** fronted, no inversion; *koji* agrees like an adjective.
- **Pitfalls:** confusing *tko*/*što* (who/what) for es and pt-BR (*que*/*quem*); *koji* left uninflected.
- **Teach and prove:** match-the-answer exercises; listening with spoken variants; production must use standard forms in writing. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]; spoken-usage note [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `clitic-second-position`
- **Form:** enclitics (*sam*, *ću*, *mi*, *ga*, *se*, *li*) after the first stressed word or phrase.
- **Use:** applies in every clause; the anchor is the first constituent, not the verb.
- **Pitfalls:** es, pt-BR, fr place clitics before the verb; en puts them after the verb; clitic at clause start.
- **Teach and prove:** chunk frames first, then tile drills with one clitic, then two (full cluster at B2); mastery = no clause-initial clitic in free writing.
- **Sources:** HG [I]; placement *(judgement)*. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `accusative-singular`
- **Form:** feminine -*a* → -*u*; masculine inanimate = nominative; masculine animate -*a*; neuter = nominative.
- **Use:** direct object and motion goal (with *u*/*na*).
- **Pitfalls:** forgetting animacy (en, zh-Hans); es *a personal* intuition helps only partly.
- **Teach and prove:** object slot drills with *volim*, *imam*, *trebam*; animacy sorting; mastery = 85% correct endings on frequent nouns.
- **Sources:** HG [I]; Croaticum A1 [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `locative-place`
- **Form:** -*u* (masculine, neuter), -*i* (feminine) after *u*/*na*; *kod* + genitive for at someone's place.
- **Use:** static location; *na* with open places, events and islands, learnt per noun.
- **Pitfalls:** choosing *u* vs *na* by the native language; sibilarisation in feminine locative (-*ci*) missed (taught fully at A2).
- **Teach and prove:** "where is" map tasks; *u*/*na* chosen per noun card; chunk recall for town names. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]; chunk-first *(judgement)*. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `motion-to-places`
- **Form:** *u*/*na* + accusative (where to) vs + locative (where); *iz*/*s(a)* + genitive (where from).
- **Use:** the three-way where/where-to/where-from pattern behind directions and travel.
- **Pitfalls:** locative after verbs of motion (all groups); *iz* vs *s* mirrors *u* vs *na* and is missed.
- **Teach and prove:** triple cards (from / at / to) for the same place; picture-route tasks; mastery = correct case after *ići* and *biti*.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `genitive-in-chunks`
- **Form:** genitive singular -*a* (masculine, neuter), -*e* (feminine) inside chunks after quantities, *nema*, *iz*, *od*, *do*, *bez*, *kod*.
- **Use:** most frequent case after the nominative in speech [I].
- **Pitfalls:** nominative after quantity words; feminine -*e* confused with plural.
- **Teach and prove:** chunk recognition and gap-fill; no paradigm until A2 `genitive-case`. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]; chunk-first *(judgement)*. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `instrumental-with`
- **Form:** -*om*/-*em* (masculine, neuter), -*om* (feminine); *s* vs *sa* before hard clusters.
- **Use:** company (with), means of transport without a preposition.
- **Pitfalls:** using *s* for the instrument of transport (es *en*, fr *en*); *s* vs *sa* choice.
- **Teach and prove:** "with whom / how did you travel" chunks; mastery = transport and company forms in a short travel text.
- **Sources:** HG [I]; Pravopis (s and sa) [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `vocative-everyday`
- **Form:** masculine -*e* / -*u* (the latter after soft stems), with palatalisation (-*k* → -*č*); feminine -*o* for many -*a* nouns, -*e* for nouns in -*ica*, and many women's names unchanged [I].
- **Use:** addressing people in greetings, calls, messages; used constantly.
- **Pitfalls:** nominative for address (all groups); applying -*o* to every female name.
- **Teach and prove:** name cards show both forms; listening to greetings; graded leniently (meaning correct, form noted) *(judgement)*. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]; spoken-usage note [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `adjective-agreement`
- **Form:** -*i*/-*a*/-*o*(-*e*) nominative; -*og*/-*u*/-*o* accusative singular.
- **Use:** adjective before the noun, agreeing in gender, number, case.
- **Pitfalls:** es, pt-BR, fr post-pose adjectives; animate masculine accusative -*og* missed.
- **Teach and prove:** agreement tiles with colour coding; mastery = nominative and accusative singular correct in descriptions.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `possessives`
- **Form:** *moj, tvoj, njegov, njezin* (*njen* accepted), *naš, vaš, njihov*; agree with the possessed noun.
- **Use:** agree with the thing owned, not the owner (except the choice of *njegov*/*njezin*).
- **Pitfalls:** fr, es, pt-BR handle this; en and zh-Hans forget agreement; *njegov*/*njezin* switched by owned noun's gender.
- **Teach and prove:** "whose" picture tasks; *njen* accepted in writing with a note that the standard prefers *njezin* *(judgement)*. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]; Pravopis [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `demonstratives`
- **Form:** *ovaj*/*taj*/*onaj* and their -*a*/-*o* forms; *ovo*, *to* as invariable presentatives.
- **Use:** three-way distance (near me, near you or given, far); *to* also anaphoric.
- **Pitfalls:** two-way systems (en, fr) collapse *taj* and *onaj*; es, pt-BR map well (*este/ese/aquel*).
- **Teach and prove:** pointing tasks with three distances; *ovo je*/*to je* frames. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `modals-and-infinitive`
- **Form:** *htjeti* (*hoću*), *moći* (*mogu*), *morati*, *trebati*, *smjeti* + infinitive -*ti*/-*ći*.
- **Use:** wanting, ability, obligation, need, permission; infinitive is the Croatian norm.
- **Pitfalls:** *da* + present learnt from Serbian materials; conjugating both verbs (es *quiero ir* is fine, but hi and zh-Hans add endings).
- **Teach and prove:** modal + infinitive frames; *da* + present accepted in listening, flagged gently in writing *(judgement)*. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]; frequency-first *(judgement)*. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `liking-and-drago-mi-je`
- **Form:** *volim* + accusative; *sviđa mi se* with the liked thing as subject; *drago mi je*.
- **Use:** *volim* for liking activities and loving; *sviđa* for things one finds pleasing.
- **Pitfalls:** es and pt-BR map *gustar* well; en makes the liker the subject of *sviđati*; dative clitic misplaced.
- **Teach and prove:** both frames side by side; mastery = right frame and agreement in *sviđa*/*sviđaju*.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `reflexive-se`
- **Form:** clitic *se* in second place.
- **Use:** inherently reflexive verbs, true reflexives, reciprocals; *zovem se* frame.
- **Pitfalls:** clause-initial *se*; pre-verbal placement from es, pt-BR, fr.
- **Teach and prove:** frequent *se* verbs as units; tile placement drills. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `perfekt-frequent`
- **Form:** clitic *biti* + l-participle: -*o*/-*la*/-*lo*, plural -*li*/-*le*/-*la*.
- **Use:** the only past natives produce routinely; pronoun dropped, clitic second.
- **Pitfalls:** missing auxiliary; participle agreeing with the wrong gender; -*o* from -*l* surprises everyone.
- **Teach and prove:** ten frequent participles in chunks; learners mark their own gender once in settings; mastery = correct participle gender in self-description.
- **Sources:** HG [I]; frequency-first *(judgement)*. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `future-cu`
- **Form:** *ću, ćeš, će, ćemo, ćete, će* + infinitive; verb-first order written *radit ću* (infinitive without -*i*), never one word.
- **Use:** the everyday future of both aspects.
- **Pitfalls:** writing one word (Serbian convention); clause-initial *ću*; *htjeti* full form used for the plain future.
- **Teach and prove:** both orders (pronoun first, verb first); spelling test on the separated form; neighbour-drift check catches one-word futures. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]; Pravopis [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `imperative-basic`
- **Form:** -*i*/-*ite*, -*j*/-*jte*; *izvoli*/*izvolite*.
- **Use:** instructions and offers; *izvolite* when handing over or inviting to speak.
- **Pitfalls:** confusing *izvolite* with please (*molim*); wrong stem from infinitive.
- **Teach and prove:** classroom and café commands; *izvolite* vs *molim* contrast items. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]; spoken-usage note [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `conjunctions-i-a-ali`
- **Form:** *i*, *a*, *ali*, *ili*.
- **Use:** *a* marks mild contrast or topic shift; *ali* a real adversative.
- **Pitfalls:** *a* read as "and" always (es *y*); using *ali* for topic shifts.
- **Teach and prove:** choose-the-connector items with pairs of clauses described in English; mastery = *a*/*ali* distinction in short texts.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `everyday-vocab`
- **Form:** Scope and size: the top spoken lemmas outside the themed sets, ~400 lemmas, rank band 1–1,000 (`frequency/hr.md`). Each entry carries: lemma, gender (nouns), aspect partner (verbs), genitive singular for nouns with stem changes, stress syllable, audio.
- **Use:** The most frequent words of everyday speech, ranked from spoken sources (map §3), each noun learnt with its gender [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Learning nouns without their gender, then failing every agreement; treating spoken forms (jel, di) as separate lemmas instead of variants; picking up neighbour-standard words from subtitles (the hleb and voz type) as Croatian. [I; written in the STANDARD migration]
- **Teach and prove:** spaced recall; listening recognition in feed clips; mastery = recall of form and gender.
- **Sources:** frequency list (map §3); CEFR. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `numbers-time`
- **Form:** Scope and size: 0–1,000, euro and cent, 24-hour clock, *sat*/*sata*/*sati* after numerals, *pola* + the next hour (the *pola osam* type = 7:30, a trap for en, es, pt-BR, fr), phone numbers read in the groups they are written in [I]; ~60 lemmas. Each entry carries: numeral, its case requirement label (1 / 2–4 / 5+), stress. Rank band: drawn first from the A1 band, ranks 1–1,000 (plus pinned hand lists) (`frequency/hr.md` (Targets and bands)); items outside the band are pinned by hand and flagged.
- **Use:** Numbers, prices in euro and cent (Croatia's currency since 2023), the 24-hour clock, sat, sata and sati after numerals, the clock-time trap of pola plus the next hour (the pola osam type is 7:30), and phone numbers read in the groups they are written in [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** pola plus the next hour read as half past the named hour (en, es, pt-BR, fr); sat after every numeral instead of sata after 2–4 and sati after 5+; prices said with the wrong noun form for cent and euro. [I; written in the STANDARD migration]
- **Teach and prove:** dictation of prices and times; mastery = 90% on spoken numbers in context.
- **Sources:** CEFR; currency [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `numbers-and-noun-forms`
- **Form:** Scope: *jedan*/*jedna*/*jedno*; the 2–4 form (old dual, genitive-singular-like); genitive plural after 5+. Size: ~15 pinned forms (numerals 1–5 and their noun forms) *(judgement)*. Rank band: drawn first from the A1 band, ranks 1–1,000 (plus pinned hand lists) (`frequency/hr.md` (Targets and bands)); items outside the band are pinned by hand and flagged.
- **Use:** prices and ages in chunks (two euros, five euros) before the A2 rule.
- **Pitfalls:** plural nominative after all numbers (every group).
- **Teach and prove:** price chunks; three-column sorting; full rule in `numerals-and-case`. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** HG [I]; chunk-first *(judgement)*. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `family-vocab`
- **Form:** Scope and size: nuclear family, partners, ~25 lemmas; vocatives *mama*, *tata*, *bako*, *djede* as labels. Each entry carries: gender, vocative form, irregular plural (*djeca*, *braća*). Rank band: drawn first from the A1 band, ranks 1–1,000 (plus pinned hand lists) (`frequency/hr.md` (Targets and bands)); items outside the band are pinned by hand and flagged.
- **Use:** Family members and partners, with the vocative forms used to call them [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Calling a relative with the nominative instead of the vocative; en and zh-Hans speakers expecting one word for uncle and aunt (the finer split comes in kinship-terms). [I; written in the STANDARD migration]
- **Teach and prove:** family-tree tasks; finer terms in `kinship-terms` (B1). Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** CEFR. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `food-drink-vocab`
- **Form:** Scope and size: ~80 lemmas from menus and shops, coastal and continental dishes. Each entry carries: gender, mass/count flag (drives genitive singular vs plural after quantities). Rank band: drawn first from the A1 band, ranks 1–1,000 (plus pinned hand lists) (`frequency/hr.md` (Targets and bands)); items outside the band are pinned by hand and flagged.
- **Use:** Foods, drinks and meals on menus and shop signs, with everyday dishes from the coast and the continent [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Gender of food nouns transferred from the native language (es, pt-BR, fr); mass nouns given the plural after quantity words instead of the genitive singular. [I; written in the STANDARD migration]
- **Teach and prove:** menu reading; café roleplay; mass/count checked through `quantifiers-and-genitive`. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** CEFR. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `home-vocab`
- **Form:** Scope and size: rooms, furniture, objects, ~50 lemmas, with *u*/*na* choice per noun. Each entry carries: gender, *u*/*na* choice for rooms and places, plural-only flag; rank band 1–2,000.
- **Use:** Rooms, furniture and household objects, with their genders [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Choosing u or na for a room or place by translation instead of learning it with the noun; gender transfer from cognates. [I; written in the STANDARD migration]
- **Teach and prove:** picture labelling; "where is" with locative. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** CEFR. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `colors-vocab`
- **Form:** Scope and size: ~12 colour adjectives, agreeing forms. Each entry carries: masculine, feminine, neuter forms; band 1–1,000 for the basic eight colours.
- **Use:** Colour words with their agreeing endings [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Leaving the colour adjective in the masculine form whatever the noun; zh-Hans and en speakers skip agreement altogether. [I; written in the STANDARD migration]
- **Teach and prove:** agreement with nouns of three genders; *plav* vs *modar* both shown (regional preference noted) [I]. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** CEFR. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `body-vocab`
- **Form:** Scope and size: ~35 lemmas; irregular plurals *oči*, *uši*, *ruke* (with old dual-like forms). Each entry carries: gender, irregular plural, dative pain frame link (`health-vocab`); band 1–2,000.
- **Use:** Parts of the body, with the irregular plurals of eye, ear and hand [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Regular plural endings forced onto oko and uho (plurals oči, uši), and the irregular genitive plural of ruka (ruku) built regularly; pain said with the learner as nominative subject instead of the accusative experiencer of the boli me type. [I; written in the STANDARD migration; corrected in the post-migration check]
- **Teach and prove:** labelling; health dialogues at A2 reuse them. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** CEFR; HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `clothing-vocab`
- **Form:** Scope and size: ~30 lemmas; plural-only nouns (*hlače*, *naočale*) flagged. Each entry carries: gender, plural-only flag, the verb pair for putting on and taking off; band 1–2,000.
- **Use:** Everyday clothes, sizes and colours when shopping [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Plural-only nouns (hlače, naočale) used with singular verbs and adjectives; size and colour words left unagreed. [I; written in the STANDARD migration]
- **Teach and prove:** shop roleplay with sizes; plural-only agreement tested. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** CEFR. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `weather-vocab`
- **Form:** Scope and size: ~30 lemmas; impersonal weather frames; *bura* and *jugo* as culture items. Each entry carries: impersonal frame label (neuter *je* + adjective / verb), regional tag for wind names; band 1–2,000.
- **Use:** Weather words, impersonal weather sentences, and the bura and jugo winds of the coast [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Adding a subject pronoun to impersonal weather sentences (en it, fr il); bura and jugo glossed with a generic wind word that loses the meaning. [I; written in the STANDARD migration]
- **Teach and prove:** forecast listening; mastery = describe today's weather in three clauses.
- **Sources:** CEFR; cultural note [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `places-town-vocab`
- **Form:** Scope and size: ~45 lemmas as on signs (*ljekarna*, *pošta*, *kolodvor*), each with *u*/*na*. Each entry carries: gender, *u*/*na* choice, locative form, sign spelling; band 1–1,000.
- **Use:** Shops, services, stations and places in town as written on signs (ljekarna, pošta, kolodvor) [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** u against na with places chosen by translation (na pošti, u ljekarni are learnt per noun); neighbour-standard words for station and pharmacy picked up from media. [I; written in the STANDARD migration]
- **Teach and prove:** sign reading; directions tasks. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** CEFR. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `directions-vocab`
- **Form:** Scope and size: ~20 items: *lijevo*, *desno*, *ravno*, position adverbs. Each entry carries: adverb vs preposition flag and the case a preposition takes; band 1–1,000.
- **Use:** Left, right, straight on and position words inside instructions [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Confusing the adverb (lijevo) with the preposition use; forgetting the case a position preposition governs. [I; written in the STANDARD migration]
- **Teach and prove:** route listening; map tasks. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** CEFR. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `jobs-vocab`
- **Form:** Scope and size: ~40 job titles with feminine pairs (-*ica*, -*ka*). Each entry carries: masculine and feminine forms, the place of work with *u*/*na*; band 1–2,000.
- **Use:** Job titles with their feminine forms (učitelj and učiteljica) [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Using the masculine title for a woman where the feminine form (-ica, -ka) is normal; assuming every title has a feminine form in the same suffix. [I; written in the STANDARD migration]
- **Teach and prove:** self-description; feminine forms required when the learner is female *(judgement)*. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** CEFR; HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `days-months-seasons`
- **Form:** Scope and size: 7 days, 12 Croatian month names (*siječanj*, *veljača* …), 4 seasons; lower-case. Size: ~30 lemmas *(judgement)*. Each entry carries: genitive form for dates (*siječnja*). Rank band: drawn first from the A1 band, ranks 1–1,000 (plus pinned hand lists) (`frequency/hr.md` (Targets and bands)); items outside the band are pinned by hand and flagged.
- **Use:** Days and seasons, and the Croatian month names, which are Slavic words (siječanj, veljača ...) rather than the Latin names used in neighbouring standards; dates with an ordinal and a full stop [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Using the Latin month names of the neighbouring standards (januar type) instead of the Croatian Slavic names; capitalising days and months as in en; dropping the full stop after an ordinal in dates. [I; written in the STANDARD migration]
- **Teach and prove:** dates in writing with ordinal full stop; Latin month names (neighbour standards) recognised only. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** Pravopis [I]; HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `common-adjectives`
- **Form:** Scope and size: ~80 most frequent adjectives (rank band from `frequency/hr.md`), each with three gender forms and comparative. Each entry carries: short and long masculine forms (recognition), comparative, opposite; band 1–1,000.
- **Use:** The most frequent adjectives with their agreeing forms [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Learning only the masculine form; irregular comparatives (bolji, gori, veći) built regularly. [I; written in the STANDARD migration]
- **Teach and prove:** opposites pairs; agreement in description tasks. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** frequency list (map §3). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `common-verbs`
- **Form:** Scope and size: ~120 most frequent verbs; each card: infinitive, 1sg and 3pl present, l-participle, aspect partner. Each entry carries: stress syllable, government (case of the object), audio for 1sg and l-participle; band 1–1,000.
- **Use:** The most frequent verbs in speech, each with its present stem and l-participle [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Guessing the present stem and l-participle from the infinitive; learning a verb without its aspect partner. [I; written in the STANDARD migration]
- **Teach and prove:** conjugation recall; frequency-ordered. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** frequency list (map §3). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `letters-and-diacritics`
- **Form:** Contrast: 30 letters; *č ć dž đ š ž*, digraphs *lj nj dž* as single letters. Families: sibilant vs hushing pairs (*s*/*š*, *z*/*ž*, *c*/*č*); *l*/*lj*, *n*/*nj*.
- **Use:** The 30 letters of the Latin alphabet (gajica), including č, ć, dž, đ, š, ž, and the two-letter units lj and nj, each one sound [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Reading lj and nj as two sounds; dropping diacritics in typed answers; en speakers reading c as k and j as the English j. [I; written in the STANDARD migration]
- **Teach and prove:** letter-sound audio grid; dictation of single words. Scoring: transcript-only today (did ASR return the right letters?); phoneme scoring later. Mastery: outside level-up (D8); lessons: 8/10 listen-and-choose items on the contrast; feed: 3 graded clip items; speaking is scored only where `phonology/hr.md` says the contrast is scored.
- **Sources:** ZHJ [V]; Pravopis (letter count: 27 single letters and 3 digraphs) [V Hrvatski pravopis §2 Slova, pravopis.hr/slova/, read 2026-12-09]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `one-letter-one-sound`
- **Form:** Contrast: spelling = sound, including written assimilation.
- **Use:** Spelling is close to one letter for one sound, with assimilated consonants also written, so a learner can read aloud from day one [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Reading with native-language spelling habits (en vowel reduction, fr silent finals, pt-BR final vowel raising); un-assimilating written forms on reading aloud. [I; written in the STANDARD migration]
- **Teach and prove:** read unseen words aloud from day one; mastery = ASR transcript matches 90% of target words. Scoring: reading-aloud transcripts compared to the target word.
- **Sources:** Pravopis [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `c-and-c-pairs`
- **Form:** Contrast: *č*/*ć* and *dž*/*đ* (retroflex-like vs alveolo-palatal) [I]. Families: minimal-pair family of the type -*ći* infinitive vs -*či* stems, described by label only.
- **Use:** The harder č and dž against the softer ć and đ; many speakers merge them, so the pairs are taught for spelling and recognition and are not scored in speech [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Learners spend effort on producing a contrast many natives merge, or worry about being scored on it; spelling č for ć (and the reverse) in writing, which is graded. [I; written in the STANDARD migration]
- **Teach and prove:** listening discrimination with standard voices; typing tasks. Scoring: never scored in speech; spelling tested. Mastery: outside level-up (D8); lessons: 8/10 listen-and-choose items on the contrast; feed: 3 graded clip items; speaking is scored only where `phonology/hr.md` says the contrast is scored.
- **Sources:** Pravopis [I]; spoken-usage note [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `syllabic-r`
- **Form:** Contrast: *r* as syllable nucleus between consonants.
- **Use:** r as the vowel of a syllable between consonants (trg, prst, the first syllable of Hrvatska) [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** en, fr, es, pt-BR insert a vowel; zh-Hans uses a retroflex approximant.
- **Teach and prove:** short words with syllabic *r*; clap syllables. Scoring: transcript check; later phoneme scoring flags inserted schwa-like vowels. Mastery: outside level-up (D8); lessons: 8/10 listen-and-choose items on the contrast; feed: 3 graded clip items; speaking is scored only where `phonology/hr.md` says the contrast is scored.
- **Sources:** HG (phonology) [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `vowels-and-length`
- **Form:** Contrast: five vowels, short and long, length unwritten.
- **Use:** Five pure vowels; length is meaningful but not written, so it is learnt with each word by ear [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** en diphthongises *e*, *o*; pt-BR reduces and nasalises.
- **Teach and prove:** vowel audio; mimicry with feedback only. Scoring: not scored at A1; length listening at A2. Mastery: outside level-up (D8); lessons: 8/10 listen-and-choose items on the contrast; feed: 3 graded clip items; speaking is scored only where `phonology/hr.md` says the contrast is scored.
- **Sources:** HG (phonology) [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `ije-je-spelling`
- **Form:** Contrast: *ije* (long; one syllable is the orthoepic norm, two syllables are widespread, especially in the south: feedback only, never scored) vs *je* (short). The alternation of the two inside one word's forms is taught in `sound-changes-in-endings` (A2).
- **Use:** Words such as dijete and mlijeko: long ije and short je, both said with a y-sound; ije is one long syllable in the orthoepic norm, and two syllables are widespread in speech and accepted (feedback only); how ije becomes je inside one word's forms is in sound-changes-in-endings [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** reading *ije* as two full syllables (en, es); writing *je* for *ije* and vice versa.
- **Teach and prove:** spelling pairs by label (long reflex vs short reflex); ekavian and ikavian forms recognised later. Scoring: transcript-only; ASR usually returns the standard spelling regardless. Mastery: outside level-up (D8); lessons: 8/10 listen-and-choose items on the contrast; feed: 3 graded clip items; speaking is scored only where `phonology/hr.md` says the contrast is scored.
- **Sources:** Pravopis [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `stress-placement`
- **Form:** Contrast: free stress, rarely on the last syllable of polysyllables in the standard. Reading aid: at A1–A2 new words carry a neutral stress mark (bold or underline) and a macron on long vowels, faded at B1; the four dictionary accent diacritics, which encode pitch accent, appear only from `pitch-accent-recognition` (B1) *(judgement)*. Distribution: falling accents only on the first syllable or a one-syllable word; rising accents never on the last syllable; hence "never final" [I].
- **Use:** Stress is free and unwritten and in the standard rarely falls on the last syllable of a longer word (falling accents generally only on the first syllable or a one-syllable word, rising accents generally on any syllable except the last); learnt with each word. Reading aid at A1-A2: new words carry a neutral stress mark and a macron on long vowels, faded at B1; the four dictionary accent marks come only with pitch-accent-recognition [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** fr final stress; es and pt-BR penultimate habit.
- **Teach and prove:** stress shown with each new word; mimicry. Scoring: stress position on known words (with care, MMS-based later). Mastery: outside level-up (D8); lessons: 8/10 listen-and-choose items on the contrast; feed: 3 graded clip items; speaking is scored only where `phonology/hr.md` says the contrast is scored.
- **Sources:** HG (phonology) [I]; placement *(judgement)*. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `high-frequency-spoken-forms`
- **Form:** Contrast: standard vs spoken short forms (*jel*, *oćeš*, *oću*, *di*, *ko*, *fala*, *ajde*, dropped *h*).
- **Use:** The short forms natives use all the time: jel, oćeš and oću, di for gdje, ko for tko, fala for hvala, ajde, the dropped h, recognised from day one, accepted in speech and in chat-style answers, and corrected with the standard form shown in formal-writing tasks [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Writing the spoken forms (jel, di, oćeš) in formal-writing tasks; failing to recognise them in clips because only the standard form was learnt. [I; written in the STANDARD migration]
- **Teach and prove:** listening first; learner sees both forms on the word card; recognition test in clips. Scoring: accepted in speech and in chat-style and Talk/Text scene answers; in formal-writing tasks corrected, with the standard form shown (the one grading rule, also in `informal-messages` and map frequency-first rule 4). Mastery: outside level-up (D8); lessons: 8/10 listen-and-choose items on the contrast; feed: 3 graded clip items; speaking is scored only where `phonology/hr.md` says the contrast is scored.
- **Sources:** spoken-usage note [I]; spoken corpus check (map §3) *(judgement)*. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `alphabet-and-spelling-aloud`
- **Form:** Contrast: letter names (*a, be, ce, če, će* …) and the symbols of an email address (the @ sign commonly called *et* [I]).
- **Use:** Letter names including the diacritic letters, and the symbols needed for an email address [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Spelling with English letter names; not knowing how to name the diacritic letters or the email symbols aloud. [I; written in the STANDARD migration]
- **Teach and prove:** spell your name and email; dictation. Scoring: transcript of spelled names. Mastery: outside level-up (D8); lessons: 8/10 listen-and-choose items on the contrast; feed: 3 graded clip items; speaking is scored only where `phonology/hr.md` says the contrast is scored.
- **Sources:** Pravopis [I]; CEFR. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `question-intonation`
- **Form:** Contrast: rising final melody for intonation-only yes/no questions.
- **Use:** A rising melody turns a statement into a yes/no question when no li or je li is used [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Rising intonation added to li questions as well (not needed); fr and en speakers using a statement rise that sounds unsure. [I; written in the STANDARD migration]
- **Teach and prove:** listen-and-choose statement vs question. Scoring: feedback only (never scored). Mastery: outside level-up (D8); lessons: 8/10 listen-and-choose items on the contrast; feed: 3 graded clip items; speaking is scored only where `phonology/hr.md` says the contrast is scored.
- **Sources:** HG (prosody) [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `typing-croatian-letters`
- **Form:** *č ć đ š ž* via long-press (iOS) or the Croatian keyboard layout; *dž*, *lj*, *nj* typed as two letters.
- **Use:** graded answers need diacritics; the app's key row helps.
- **Pitfalls:** typing *dj* for *đ* (accepted with a note only where the target word has *đ*; *dj* is a correct sequence in *gdje*, *djeca*, *djevojka*, *vidjeti*), *c* for *č*/*ć*; using the single-codepoint ligatures (normalised).
- **Teach and prove:** onboarding exercise with the key row; mastery = diacritics present in 95% of typed answers by end of A1.
- **Sources:** Pravopis [I]; input note [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `introducing-yourself`
- **Form:** Frame by label: name frame with *zvati se*, origin with *iz* + genitive, residence with *u* + locative, age with *imati* + years, languages with *govoriti*.
- **Use:** Situation: first meeting, class, online profile. Register boundary: *ti* among peers, *Vi* with strangers and officials.
- **Pitfalls:** Nominative after iz and u in the chunk (case slot left unmarked); using the wrong ti or Vi form with strangers; relying only on a literal my name is frame (possible in Croatian, but less usual) instead of the everyday zvati se chunk. [I; written in the STANDARD migration; corrected in the post-migration check]
- **Teach and prove:** model dialogue by label, then roleplay. The case slots (*iz* + genitive, *u* + locative, *imati* + years) are taught here as fixed chunks; the prerequisites `locative-place`, `genitive-in-chunks`, `imati-and-nema` and `numbers-time` come first; mastery = six facts given with the chunk forms, graded on meaning first and on the chunk ending second.
- **Sources:** CEFR (shared id); Croaticum A1 [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `likes-and-dislikes`
- **Form:** Frame by label: *volim* + accusative/infinitive; *sviđa mi se*; agreement with *i ja* / *ni ja*.
- **Use:** Situation: small talk about food, music, sport.
- **Pitfalls:** Making the liker the subject of sviđati se (en, es, pt-BR, fr transfer the subject); using volim for a mild like where natives say sviđa mi se. [I; written in the STANDARD migration]
- **Teach and prove:** opinion polls in the app; mastery = both frames correct.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `everyday-transactions`
- **Form:** Frame by label: request with *molim* / *molim vas*; offer with *izvolite*; *može* as yes; asking the price with *koliko*; *račun*.
- **Use:** Situation: café, bakery, market, kiosk. Register boundary: *Vi* to staff; *ti* among young people in cafés is common [I].
- **Pitfalls:** Too-blunt requests without molim or the conditional; not recognising može as yes and izvolite as an offer; wrong noun form after the price numeral. [I; written in the STANDARD migration]
- **Teach and prove:** roleplay with an agent; mastery = complete order and payment.
- **Sources:** CEFR (shared id); spoken-usage note [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `simple-online-posts`
- **Form:** Frame by label: perfect-tense one-liners; emoji conventions.
- **Use:** Situation: short post, reaction, web form (*ime*, *prezime*, *OIB*).
- **Pitfalls:** Clitic placed first in short post sentences; past participle not agreeing with the writer's gender. [I; written in the STANDARD migration]
- **Teach and prove:** write a three-line post; fill a form. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `relaying-simple-information`
- **Form:** Frame by label: bare facts with numbers and locatives.
- **Use:** Situation: passing on a time, price or place from a sign or announcement.
- **Pitfalls:** Numbers relayed with the wrong noun form; place relayed in the nominative instead of u or na with the locative. [I; written in the STANDARD migration]
- **Teach and prove:** mediation item: read a sign (described), tell a friend in Croatian or the native language. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `greetings-politeness`
- **Form:** as described in the map row: Greetings by time of day, bok for hi and bye among friends (Zagreb and widely), ćao, kako si, thanks and simple apologies [V-doc: `docs/curriculum/hr.md`].
- **Use:** Situation: greetings by time of day (*dobro jutro*, *dobar dan*, *dobra večer*, *laku noć*), *bok*, *ćao*, *hvala*, *oprosti*/*oprostite*. Register boundary: *bok* and *ćao* informal; *dobar dan* in shops and with strangers; *doviđenja* on leaving.
- **Pitfalls:** Using bok or ćao with strangers or officials; en speakers answering kako si with a ritual reply only; no vocative in greetings to named people. [I; written in the STANDARD migration]
- **Teach and prove:** situation-match items; agent roleplay. Mastery: lessons: 8/10 register choices (which form fits this reader or listener); feed: 3 graded clip items (pick the register or address form heard); productive use: one Talk/Text scene turn or typed answer in the right register, on 2 different days.
- **Sources:** CEFR; spoken-usage note [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `ti-and-vi`
- **Form:** *Vi* + 2pl verb; l-participle plural (masculine plural for a man or woman in polite address, with some speakers using singular-gender agreement) [I].
- **Use:** strangers, elders, officials, service; capital *V* in writing to one person.
- **Pitfalls:** en lacks T/V; fr and es transfer the idea; switching mid-conversation.
- **Teach and prove:** choose *ti*/*Vi* by situation; agreement check in polite past forms. Mastery: lessons: 8/10 register choices (which form fits this reader or listener); feed: 3 graded clip items (pick the register or address form heard); productive use: one Talk/Text scene turn or typed answer in the right register, on 2 different days.
- **Sources:** Pravopis [I]; cultural note [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.


## A2

### `perfekt-full`
- **Form:** all l-participle types (-*ao* from -*al*, -*io*, -*ekao*, -*šao* from *ići*); questions *jesi li* + participle; negative *nisam* + participle.
- **Use:** the general past; aspect chosen by meaning.
- **Pitfalls:** auxiliary dropped in questions; *bio sam* vs *sam bio* order with clitic rules.
- **Teach and prove:** paradigm by type; narration of yesterday; mastery = 85% correct auxiliary placement in questions and negatives.
- **Sources:** HG [I]; Croaticum A2 [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `verbal-aspect-pairs`
- **Form:** pairs by prefix (*pisati*/*napisati*), by suffix or stem change (*kupovati*/*kupiti*, *uzimati*/*uzeti*), suppletive (the *govoriti*/*reći* type).
- **Use:** perfective = one completed whole; imperfective = process, habit, repetition, general fact.
- **Pitfalls:** en maps aspect to progressive; es and pt-BR to preterite/imperfect; zh-Hans to *le*.
- **Teach and prove:** pairs learnt together on cards; choose-the-aspect with context described in English; mastery = 80% in timeline items.
- **Sources:** HG [I]; Croaticum A2 [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `aspect-in-tenses`
- **Form:** perfective present after *da*, *ako*, *kad*, *čim*; both aspects in perfect and future.
- **Use:** perfective present is not a real present.
- **Pitfalls:** perfective present used for "now".
- **Teach and prove:** contrast items; error-spotting. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `genitive-case`
- **Form:** singular -*a*/-*e*; plural -*a* (long, with mobile *a* in many masculines), -*i*, -*iju*, -*ova*; partitive.
- **Use:** quantity, possession, after many prepositions, negation of existence.
- **Pitfalls:** genitive plural shapes; partitive vs accusative choice (some vs the).
- **Teach and prove:** paradigm tables by type; partitive contrast items; mastery = correct genitive after numerals 5+.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `dative-case`
- **Form:** -*u* masculine/neuter, -*i* feminine (with sibilarisation); plural -*ima*/-*ama*; *k(a)*, *prema*.
- **Use:** recipient, beneficiary, direction towards people.
- **Pitfalls:** en uses *za* + accusative for "for/to"; feminine -*ci*/-*zi*/-*si* changes missed (the rule card of `sound-changes-in-endings`, now a prerequisite, is shown with the first dative forms).
- **Teach and prove:** give/tell/write frames; mastery = dative recipients in a message.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `dative-experiencer`
- **Form:** dative clitic + impersonal predicate (the types *hladno mi je*, *žao mi je*, *dosadno mi je*); the possessive dative: a dative clitic (*mi*, *ti*, *mu*) marking the owner of a body part, relative or thing, very frequent in speech [I].
- **Use:** feelings and states with the experiencer in the dative.
- **Pitfalls:** nominative experiencer from en, fr; es and pt-BR *me gusta* intuition helps.
- **Teach and prove:** feelings frames; mastery = experiencer form in health and feelings dialogues.
- **Sources:** HG [I]; spoken-usage note [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `locative-instrumental-full`
- **Form:** singular and plural; *o* + locative (about); shared plural -*ima*/-*ama* for D, L, I.
- **Use:** location, topic, instrument, company.
- **Pitfalls:** *o* + accusative; plural endings guessed.
- **Teach and prove:** "talk about" frames; DLI plural syncretism shown as one cell. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `pronoun-case-forms`
- **Form:** full vs clitic pairs (*mene*/*me*, *meni*/*mi*, *njega*/*ga*, *njemu*/*mu*, *nju*/*je*/*ju*); full after prepositions; *ju* is required before the auxiliary *je* (the *ju je* type), met at once with the perfekt [I].
- **Use:** clitic by default; full for emphasis, contrast, after prepositions, at clause start.
- **Pitfalls:** clitic after a preposition; full form everywhere (en).
- **Teach and prove:** emphasis contrast items; tile placement. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]; Pravopis [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `plurals-and-cases`
- **Form:** nominative/accusative plural; -*ovi*/-*evi* insertion for short masculines; irregulars *ljudi*, *djeca*, *braća*.
- **Use:** collective nouns *djeca*, *braća* take singular feminine adjective agreement but plural verbs [I].
- **Pitfalls:** -*ovi* insertion missed or over-applied; agreement with *djeca*.
- **Teach and prove:** plural recall; agreement check with irregulars. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `adjective-declension`
- **Form:** -*og(a)*, -*om(u)*, -*im(a)* etc.; short and long variants.
- **Use:** agreement in every case; long variants more formal or rhythmic.
- **Pitfalls:** endings of the noun copied to the adjective (feminine -*e* vs -*oj*).
- **Teach and prove:** table fill; agreement in noun phrases inside sentences described by label. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]; Pravopis [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `comparative-superlative`
- **Form:** -*iji*, -*ji* (with jotation), -*ši*; irregular *bolji*, *gori*, *veći*, *manji*; *naj-*; *od* + genitive or *nego*; equality *kao*, *isto kao*, *jednako*, *toliko … koliko* (re-described today).
- **Use:** comparison of adjectives and adverbs (*bolje*, *više*).
- **Pitfalls:** jotation forms (*mlađi*, *skuplji*) guessed; *od* followed by nominative.
- **Teach and prove:** comparison tasks; mastery = correct jotated comparatives for 20 frequent adjectives.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `adverbs-from-adjectives`
- **Form:** the neuter singular of the adjective in -*o*/-*e* (the *dobar* → *dobro*, *loš* → *loše* type); -*ski*/-*čki* adjectives give adverbs in -*ski*/-*čki* (the *hrvatski* type); comparative adverbs from the comparative (*bolje*, *više*, *brže*), superlative with *naj*-; a small set of underived adverbs (*sad*, *tu*, *već*) [I].
- **Use:** manner, degree and evaluation of an action; the same -*o*/-*e* form is the predicate of impersonal sentences (the *hladno je* type) and the everyday reaction word (*dobro*) [I].
- **Pitfalls:** the agreeing adjective used where the adverb is needed (en, zh-Hans: the masculine form for well); es, pt-BR and fr speakers look for a suffix like -mente or -ment; adjective comparative *bolji* used for adverb *bolje* [I].
- **Teach and prove:** adjective or adverb by slot (next to a noun or to a verb), transform adjective → adverb, typed fill-blank with the comparative adverb. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]; added in the STANDARD migration (g-adverbs) *(judgement)*. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `numerals-and-case`
- **Form:** 1 agrees; 2–4 + "paucal" form (genitive-singular-like noun, adjective -*a*/-*e*); 5+ + genitive plural; compounds follow the last digit; verb agreement neuter singular after 5+ [I].
- **Use:** every price, age and count.
- **Pitfalls:** plural after 2–4; teens treated like 2–4.
- **Teach and prove:** price and age generation; mastery = 90% on mixed numerals.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `future-ii-in-clauses`
- **Form:** *budem*, *budeš* … + l-participle; or perfective present.
- **Use:** future in *ako*/*kad*/*čim* clauses; *ću* future not used there.
- **Pitfalls:** *ću* in the conditional clause (en "will" transfer is rare, es subjunctive transfer common).
- **Teach and prove:** if/when frames; recognition of both forms; production of perfective present accepted. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]; spoken-usage note [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `conditional-polite`
- **Form:** *bih, bi, bi, bismo, biste, bi* + l-participle.
- **Use:** polite wishes and requests.
- **Pitfalls:** *bi* for every person (colloquial, accepted in speech) [I]; clitic placement.
- **Teach and prove:** café and request frames; written forms graded for person. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `relative-koji`
- **Form:** *koji*/*koja*/*koje* agreeing in gender and number; invariable *što*.
- **Use:** restrictive relatives (narrowing the noun) take no comma; non-restrictive relatives (adding information) are set off by commas [V: pravopis.hr §8.7, read 9 Dec 2026]. *što* is the standard relative after *sve*, *ono*, *nešto* and after a whole clause, and is also frequent in speech after nouns [I].
- **Pitfalls:** *što* after a noun in formal writing where *koji* is expected; *koji* after *sve*/*nešto* where *što* is standard; commas around every relative clause (en, de-style habits); agreement with the antecedent missed.
- **Teach and prove:** joining two clauses described by label; nominative and accusative relatives. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `subordinators`
- **Form:** *da*, *jer*, *kad*, *ako*, *dok*, *iako* (B2 detail).
- **Use:** clause linking with clitic second in each clause.
- **Pitfalls:** clitic placed after the verb rather than after the subordinator.
- **Teach and prove:** combining tasks; clitic placement checks. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `reflexive-svoj`
- **Form:** *svoj*, *svoja*, *svoje*.
- **Use:** possession by the clause subject, all persons.
- **Pitfalls:** *njegov* for own (en, fr, es); *svoj* with first person over-corrected to *moj* (both accepted for 1st/2nd person in speech) [I].
- **Teach and prove:** ambiguity items (his own vs someone else's); mastery = third-person *svoj* correct.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `imperative-full`
- **Form:** 1pl -*mo*/-*jmo*; *nemoj*/*nemojte* + infinitive.
- **Use:** suggestions; prohibitions (the negative imperative of perfective verbs is avoided).
- **Pitfalls:** *ne* + perfective imperative.
- **Teach and prove:** suggestion and warning frames. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]; spoken-usage note [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `time-expressions`
- **Form:** *prije* + genitive, *nakon* + genitive, *za* + accusative, *od … do*, *u* + accusative with days, *kroz*; frequency adverbs (*uvijek*, *često*, *ponekad*, *nikad*).
- **Use:** ago vs in vs for; frequency.
- **Pitfalls:** *prije* vs *za* confusion; days without *u*.
- **Teach and prove:** timeline items; diary tasks. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `prefixed-motion-verbs`
- **Form:** *doći*, *otići*, *ući*, *izaći*, *prijeći*, *proći* with presents -*đem*, and the spoken clipped infinitives (*ić*, *doć*) recognised.
- **Use:** direction by prefix; perfectives of *ići*.
- **Pitfalls:** present stems (*dođem*) unknown; prefix meaning guessed.
- **Teach and prove:** picture direction tasks; conjugation recall. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]; spoken-usage note [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `reflexive-pronoun-sebe`
- **Form:** *sebe*, *sebi*, *sobom*; clitic *se*/*si* (*si* is the dative clitic of *sebi*, standard and more frequent in the north; accepted in writing [I]); reciprocal *jedan drugoga*.
- **Use:** reflexive for all persons; full form after prepositions and for emphasis.
- **Pitfalls:** *mene*/*tebe* where *sebe* is needed; reciprocal expressed only with *se* (ambiguous) or calqued.
- **Teach and prove:** preposition frames (for oneself, with oneself); recognition first, then production. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `zar-and-tag-questions`
- **Form:** *zar*; tags *zar ne*, *je li tako*, final *ne*; *nije li*.
- **Use:** surprise or negative expectation; seeking confirmation.
- **Pitfalls:** *zar* read as a plain question word; tags over-used.
- **Teach and prove:** listening for attitude; choose-the-tag items. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]; spoken-usage note [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `quantifiers-and-genitive`
- **Form:** *puno*, *mnogo*, *malo*, *nekoliko*, *dosta*, *previše* + genitive; *svaki*; *sav*/*sva*/*sve*; *cijeli*.
- **Use:** genitive plural for countables, singular for mass nouns; verb neuter singular after quantifiers.
- **Pitfalls:** nominative after quantifiers; plural verb.
- **Teach and prove:** shopping quantity items; mass/count flags from `food-drink-vocab`. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `spatial-prepositions`
- **Form:** genitive prepositions (*ispred*, *iza*, *pored*, *blizu*, *iznad*, *ispod*, *oko*, *između*); two-way *za*, *pred*, *nad*, *pod*, *među* (instrumental = where, accusative = where to); posture and placement verbs by label (the *stajati*/*stati*/*staviti*, *sjediti*/*sjesti*, *ležati*/*leći* types): the state verb goes with where, the change verb with where to.
- **Use:** location and placement.
- **Pitfalls:** one case for both static and directed uses; none of the six native groups has a case switch for where vs where to.
- **Teach and prove:** picture tasks with static vs movement verbs, then posture-verb pairs; *između* drilled with the genitive (learners transfer the instrumental of *među*); mastery = 80% case choice.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `possessive-adjectives-ov-in`
- **Form:** -*ov*/-*ev* (after soft stems), -*in*; declined like adjectives.
- **Use:** single-person owner (names, family nouns); *od* + genitive as the colloquial alternative.
- **Pitfalls:** genitive used for everything (correct in speech, less natural in writing); -*ov* on feminine owners.
- **Teach and prove:** "whose" with names; mastery = correct -*ov*/-*in* on family and names.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `names-and-their-cases`
- **Form:** men's names and surnames decline; women's surnames in a consonant do not; foreign names take endings (hyphen use per Pravopis for some vowel-final foreign names [I]).
- **Use:** reading news, invitations, signatures.
- **Pitfalls:** declining women's surnames; not recognising a declined name.
- **Teach and prove:** recognition in headlines; production with friends' names. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]; Pravopis [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `sound-changes-in-endings`
- **Form:** sibilarisation k/g/h → c/z/s before -*i* (feminine D/L, masculine plural); palatalisation k/g/h → č/ž/š (vocative, verbs); jotation in comparatives and some verbs; mobile *a*; final *l* → *o*; the jat alternation inside one word's forms: long *ije* → short *je* (the *vrijeme*/*vremena*, *dijete*/*djeca*, *lijep*/*ljepši* types), short jat after consonant + *r* written *re* (the *vremena* type; the root of *pogreška*/*pogrješka*), *l*/*n* + short jat → *lj*/*nj* by jotation [I; Pravopis].
- **Use:** explains "irregular" forms as regular rules; the spelling shows them.
- **Pitfalls:** forms left unchanged (*ruki* for *ruci* type).
- **Teach and prove:** rule cards with stem → form, each introduced with the case form that triggers it (co-taught with the dative, locative and plural, which now list this concept as a prerequisite); recognition first, production in high-frequency words; no rule names in the learner UI beyond plain labels *(judgement)*. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]; Pravopis [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `capitals-and-punctuation`
- **Form:** lower-case days, months, nationality adjectives; capital only on the first word of many multi-word proper names; ordinal full stop; comma rules [V: pravopis.hr §8.7, read 9 Dec 2026]: no comma when a dependent clause (*da*, *ako*, *kad*, *jer*, restrictive *koji*) follows the main clause; a comma after a dependent clause that comes first; commas around non-restrictive relatives; a comma before adversative *a*, *ali*, *nego*, *no*, *već*.
- **Use:** writing for others.
- **Pitfalls:** en capitalises days, months, languages; ordinal full stop omitted; a comma before every *da* or *koji* clause (transfer from German- or Russian-style comma habits).
- **Teach and prove:** proofreading items; graded leniently in chat-style tasks, strictly in formal writing *(judgement)*. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** Pravopis [I]; comma rules Pravopis 8.7 [V, pravopis.hr, 9 Dec 2026]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `shopping-money-vocab`
- **Form:** Scope and size: ~60 lemmas (quantities, sizes, payment, receipt, return). Each entry carries: gender; mass/count; case after quantity. Rank band: drawn first from the A2 band, ranks 1,001–2,000 (`frequency/hr.md` (Targets and bands)); items outside the band are pinned by hand and flagged.
- **Use:** Shops, quantities, sizes, prices, payment, receipts and returns [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** The 1 / 2–4 / 5+ noun forms wrong in prices; quantities with the nominative instead of the genitive. [I; written in the STANDARD migration]
- **Teach and prove:** shopping roleplay. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `travel-transport-vocab`
- **Form:** Scope and size: ~70 lemmas (ferry, catamaran, bus station, accommodation, beach). Each entry carries: gender, *u*/*na* choice, instrumental of means of transport; band 1,000–2,000.
- **Use:** Trains, buses, ferries and catamarans, tickets, stations, accommodation and the coast in summer [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Means of transport with s plus instrumental instead of the bare instrumental (by bus); neighbour-standard words (voz) for train. [I; written in the STANDARD migration]
- **Teach and prove:** timetable reading; booking dialogue. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** CEFR (shared id); cultural note [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `health-vocab`
- **Form:** Scope and size: ~50 lemmas; pain frame with dative (*boli me*, labels only). Each entry carries: gender, dative-experiencer frame tag, pharmacy sign spelling; band 1,000–2,000.
- **Use:** Symptoms with the dative (my head hurts), the doctor and the pharmacy [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Pain said with the body part as object instead of the boli me frame; symptoms with the wrong experiencer case. [I; written in the STANDARD migration]
- **Teach and prove:** doctor and pharmacy roleplay. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `daily-routine-vocab`
- **Form:** Scope and size: ~40 lemmas, mostly *se*-verbs with aspect pairs; the coffee break. Each entry carries: aspect partner, *se* flag, present stem; band 1–2,000.
- **Use:** The reflexive verbs and time words of a typical day, including the coffee break that structures it [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Dropping se from reflexive routine verbs or placing it first in the clause; imperfective and perfective mixed in habit descriptions. [I; written in the STANDARD migration]
- **Teach and prove:** describe a typical day. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** CEFR (shared id); cultural note [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `leisure-sports-vocab`
- **Form:** Scope and size: ~50 lemmas (football, water polo, handball, tennis, going out). Each entry carries: gender, the verb it collocates with (play, go to, train); band 1,000–2,000.
- **Use:** Sport (football, water polo, handball, tennis), going out, music and the beach [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Playing a sport with a preposition by transfer (es jugar a, fr jouer au) instead of the accusative; gender of loan sport names guessed. [I; written in the STANDARD migration]
- **Teach and prove:** talk about weekends; sports clip comprehension. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `describing-people`
- **Form:** Scope and size: ~50 adjectives and nouns for appearance and character. Each entry carries: three gender forms, comparative, register tag for informal descriptors; band 1,000–2,000.
- **Use:** Appearance and character [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Adjectives not agreeing with the described person; character nouns used where Croatian prefers an adjective. [I; written in the STANDARD migration]
- **Teach and prove:** describe a person in a photo. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `feelings-vocab`
- **Form:** Scope and size: ~35 emotion items with adjective and dative frames. Each entry carries: adjective vs dative-frame flag, noun of the emotion; band 1,000–2,000.
- **Use:** Emotions with adjectives and the dative pattern [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Feelings said with a nominative subject where Croatian uses the dative frame (the žao mi je type); adjective gender not matching the speaker. [I; written in the STANDARD migration]
- **Teach and prove:** feelings check-in tasks. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `nature-and-animals-vocab`
- **Form:** Scope and size: ~60 lemmas (sea, island, lake, national parks, animals). Each entry carries: gender, *u*/*na* choice for places, irregular plurals; band 1,000–2,000.
- **Use:** Sea, islands, mountains, lakes, national parks and animals [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** u against na with islands and mountains (na otoku, na planini) chosen by translation; animal gender assumed from natural sex. [I; written in the STANDARD migration]
- **Teach and prove:** picture and clip tasks. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `croatian-standard-lexicon`
- **Form:** Scope and size: ~60 high-frequency pairs where Croatian differs (bread, thousand, train, coffee, week, university, month names), Croatian form produced, neighbouring form recognised. Rank band: drawn first from the A2 band, ranks 1,001–2,000 (`frequency/hr.md` (Targets and bands)); items outside the band are pinned by hand and flagged.
- **Use:** avoiding drift; respectful framing ("in Croatian we say").
- **Pitfalls:** Producing the neighbour-standard form learnt from media or other courses; treating the neighbour forms as mistakes rather than other standards (wording rule in the map header). [I; written in the STANDARD migration]
- **Teach and prove:** recognition of both; production of Croatian; never "wrong" labels [V-doc: map header]. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** HJP [I]; ZHJ [V]; *(judgement)*. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `holidays-and-customs-vocab`
- **Form:** Scope and size: ~40 items (Christmas, Easter, name day *imendan*, Advent, Sveti Nikola, carnival, local feast days), each with its greeting formula by label. Rank band: drawn first from the A2 band, ranks 1,001–2,000 (`frequency/hr.md` (Targets and bands)); items outside the band are pinned by hand and flagged.
- **Use:** culture-bound; mostly Catholic calendar with secular celebrations [I].
- **Pitfalls:** Greeting formulas mixed between holidays; name day (imendan) confused with birthday; capitalisation of feast names. [I; written in the STANDARD migration]
- **Teach and prove:** match greeting to occasion; cultural cards; sensitive-topic rules apply (no politics). Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** cultural note [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `frequent-words-a2`
- **Form:** Scope and size: the lemmas of ranks 1,001–2,000 (`frequency/hr.md` (Targets and bands)) that no themed A2 set covers; ~500 lemmas (themed A2 sets add ~515; the exact number is fixed when the filtered list is lemmatised) *(judgement)*. Each entry carries: lemma, gender (nouns), aspect partner (verbs), genitive singular where the stem changes, stress syllable, written-only flag, audio. Rank band: 1,001–2,000, from the filtered FrequencyWords list checked against ParlaSpeech-HR (`frequency/hr.md` (Sources, Checks)).
- **Use:** The frequent words of ranks 1,001-2,000 that no themed set of this level covers, ranked from the filtered subtitle list and checked against spoken data (`frequency/hr.md`), each noun with its gender and each verb with its aspect partner [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Learning band words without gender or aspect partner; neighbour-standard residue in the list taken as Croatian (the filter in frequency/hr.md is imperfect). [I; written in the STANDARD migration]
- **Teach and prove:** spaced recall in frequency order, inside the level's lessons; listening recognition in feed clips. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear or in text; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** frequency list (`frequency/hr.md`); *(judgement)*. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `voicing-assimilation`
- **Form:** Contrast: regressive voicing written in spelling (adjective type *sladak*/*slatka*).
- **Use:** Consonants agree in voicing and the spelling shows it (sladak and slatka), with the exceptions the spelling keeps [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Spelling the underlying form instead of the assimilated one (and the reverse for the kept exceptions); pronouncing unassimilated clusters in reading. [I; written in the STANDARD migration]
- **Teach and prove:** spelling-from-sound items; exceptions the spelling keeps (*d* before *s*/*š* in some words) flagged [I]. Scoring: transcript; phoneme scoring later. Mastery: outside level-up (D8); lessons: 8/10 listen-and-choose items on the contrast; feed: 3 graded clip items; speaking is scored only where `phonology/hr.md` says the contrast is scored.
- **Sources:** Pravopis [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `consonant-clusters`
- **Form:** Contrast: initial clusters; mobile *a* breaking clusters in some forms.
- **Use:** Clusters at the start of words and the inserted a that breaks some of them in certain forms [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** zh-Hans, es, pt-BR insert vowels.
- **Teach and prove:** cluster audio drills. Scoring: transcript; inserted vowels flagged later. Mastery: outside level-up (D8); lessons: 8/10 listen-and-choose items on the contrast; feed: 3 graded clip items; speaking is scored only where `phonology/hr.md` says the contrast is scored.
- **Sources:** HG (phonology) [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `long-and-short-vowels-listening`
- **Form:** Contrast: long vs short vowels in endings (genitive plural long -*a*).
- **Use:** Telling long from short vowels in endings, where length can be the only clue to the case [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Ignoring length, so case endings that differ only by length are misheard; en speakers hearing length as stress. [I; written in the STANDARD migration]
- **Teach and prove:** case identification by ear in pairs described by label. Scoring: listening only. Mastery: outside level-up (D8); lessons: 8/10 listen-and-choose items on the contrast; feed: 3 graded clip items; speaking is scored only where `phonology/hr.md` says the contrast is scored.
- **Sources:** HG (phonology) [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `everyday-connectors`
- **Form:** Frame by label: *i, ali, a, jer, pa, onda, poslije, zato*.
- **Use:** Situation: linking simple sentences.
- **Pitfalls:** Using ali where a marks a light contrast or a topic change; overusing i for every link. [I; written in the STANDARD migration]
- **Teach and prove:** story-joining items. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `invitations-and-arrangements`
- **Form:** Frame by label: *može*, *ajmo*, future and modal frames.
- **Use:** Situation: coffee invitation (*na kavu* frame), accepting, declining, fixing time and place. Register boundary: informal with friends; *Vi* with colleagues as appropriate.
- **Pitfalls:** Declining too bluntly with ne alone; the meeting place left in the nominative after u or na instead of the locative; the clock-time noun after u in the wrong form (sat, sata, sati by the numeral). [I; written in the STANDARD migration; corrected in the post-migration check]
- **Teach and prove:** agent roleplay. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id); spoken-usage note [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `online-transactions`
- **Form:** Frame by label: web-form vocabulary; imperatives on websites (2pl).
- **Use:** Situation: booking, ordering, delivery tracking.
- **Pitfalls:** Not recognising the 2pl imperatives and impersonal forms of websites; form fields left without diacritics. [I; written in the STANDARD migration]
- **Teach and prove:** follow website instructions (described). Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `relaying-the-main-point`
- **Form:** Frame by label: *piše da*, *kažu da* (reporting frames by label).
- **Use:** Situation: telling the main point of a short notice.
- **Pitfalls:** Tense shifted in the reported clause by transfer (en, fr); kaže da and piše da replaced by a literal quote. [I; written in the STANDARD migration]
- **Teach and prove:** mediation items. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `group-task-language`
- **Form:** Frame by label: *što misliš*, suggestions with 1pl imperative.
- **Use:** Situation: planning together.
- **Pitfalls:** ti and Vi mixed inside one group; suggestions made with the infinitive instead of the 1pl imperative. [I; written in the STANDARD migration]
- **Teach and prove:** collaborative task with agents. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `everyday-particles`
- **Form:** Frame by label: *evo* (here it is / presenting), *eto* (there, resignation), *ajde* (come on, OK), *daj* (come on, give), *ma* (dismissive), *baš* (really, just), *pa* (well, so), *e* (attention).
- **Use:** Situation: conversation flow. Register boundary: spoken and informal online.
- **Pitfalls:** Using ajde, daj or ma in formal settings where they sound rude; treating evo and eto as interchangeable; translating particles word for word. [I; written in the STANDARD migration]
- **Teach and prove:** clip-based function identification; mastery = choose the particle's function in 8 of 10 clips.
- **Sources:** spoken-usage note [I]; frequency-first *(judgement)*. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `polite-requests`
- **Form:** Frame by label: *molim*, *molim vas*, *biste li*, *mogu li dobiti*.
- **Use:** Situation: service and strangers. Register boundary: imperative alone sounds abrupt to strangers.
- **Pitfalls:** Imperative requests to strangers that sound abrupt; biste li used with ti; molim placed where natives would not use it. [I; written in the STANDARD migration]
- **Teach and prove:** transform blunt requests to polite ones. Mastery: lessons: 8/10 register choices (which form fits this reader or listener); feed: 3 graded clip items (pick the register or address form heard); productive use: one Talk/Text scene turn or typed answer in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `informal-messages`
- **Form:** Frame by label: diacritic-less writing (*c* for *č*/*ć*, *s* for *š*), abbreviations, emoji.
- **Use:** Situation: chats and texts. Register boundary: recognised, not produced; learners keep diacritics. Spoken forms (*jel*, *di*) are accepted in chat-style answers (rule in `high-frequency-spoken-forms`).
- **Pitfalls:** Producing diacritic-less spelling in graded writing (read but not produced); misreading c as č or ć in chats. [I; written in the STANDARD migration]
- **Teach and prove:** reading chat screenshots (described or generated without sentences in the notes). Mastery: lessons: 8/10 register choices (which form fits this reader or listener); feed: 3 graded clip items (pick the register or address form heard); productive use: one Talk/Text scene turn or typed answer in the right register, on 2 different days.
- **Sources:** CEFR (shared id); spoken-usage note [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `titles-and-address`
- **Form:** Frame by label: vocatives *gospodine*, *gospođo*, *profesore*, *doktore*; first name + *Vi*.
- **Use:** Situation: colleagues, doctors, teachers. Register boundary: age and region shift the defaults.
- **Pitfalls:** Titles left in the nominative when addressing someone; first name with ti assumed among colleagues who use Vi. [I; written in the STANDARD migration]
- **Teach and prove:** address choice items. Mastery: lessons: 8/10 register choices (which form fits this reader or listener); feed: 3 graded clip items (pick the register or address form heard); productive use: one Talk/Text scene turn or typed answer in the right register, on 2 different days.
- **Sources:** HG [I]; cultural note [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.


## B1

### `conditional-full`
- **Form:** *ako* + present/future II (real); *kad bi* / *da* + present / *ako bi* (unreal present) with *bih* in the main clause.
- **Use:** real vs unreal conditions.
- **Pitfalls:** es and pt-BR look for a subjunctive; en "would" in both clauses.
- **Teach and prove:** sort real/unreal; produce both. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]; Croaticum B1 [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `purpose-da-bi`
- **Form:** *da bi*, *kako bi* + l-participle (conditional); infinitive with same subject; *da* + present after wanting with subject change.
- **Use:** purpose and desired outcomes.
- **Pitfalls:** *za* + infinitive (es *para*, fr *pour* calque).
- **Teach and prove:** purpose frames; error-spotting. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `passive-participle`
- **Form:** -*n*, -*en*, -*jen*, -*t*; *biti* + participle.
- **Use:** states and passives in notices and news.
- **Pitfalls:** participle agreement; jotation in -*jen*.
- **Teach and prove:** sign reading (closed, built, sold). Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `se-passive-impersonal`
- **Form:** *se* + 3rd person verb.
- **Use:** impersonal "one/people" and passive meaning; most frequent passive in speech.
- **Pitfalls:** es and fr learners transfer well; en over-uses *biti* passive.
- **Teach and prove:** rules and notices; transform items. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `indirect-speech`
- **Form:** *da* (statements), *li* / *je li* (yes/no), question words (wh-); no tense backshift.
- **Use:** reporting speech and thought.
- **Pitfalls:** en and fr backshift; *ako* for "whether" (en "if").
- **Teach and prove:** report-what-they-said tasks. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `indefinite-negative-pronouns`
- **Form:** *ne-* (some-), *ni-* (no-), *i-* (any-), *sva-* (every-); preposition inside (*ni od koga* type).
- **Use:** with negative concord.
- **Pitfalls:** preposition before the negative pronoun; *itko* vs *nitko* scope.
- **Teach and prove:** paradigm by prefix; insertion items. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]; Pravopis [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `aspect-in-narrative`
- **Form:** perfective for the sequence of events, imperfective for background and repetition.
- **Use:** storytelling.
- **Pitfalls:** all imperfective (en) or all perfective (es preterite transfer).
- **Teach and prove:** retell a story from pictures; aspect choice scored. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `prefixed-verbs-meaning`
- **Form:** *na-*, *po-*, *pre-*, *pri-*, *raz-*, *za-*, *od-*, *do-*, *iz-*, *u-*, *s(a)-*, *pro-*.
- **Use:** prefix adds meaning and (usually) perfectivity.
- **Pitfalls:** prefix read as pure perfective marker.
- **Teach and prove:** family cards around a root; meaning-guess tasks. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `verbal-nouns`
- **Form:** -*nje*, -*će* (neuter).
- **Use:** activities and processes; signs, instructions, news.
- **Pitfalls:** using the infinitive where a noun is required (es, pt-BR).
- **Teach and prove:** sign reading; nominalisation items. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `relative-koji-cases`
- **Form:** *koji* in all cases with prepositions; *kojeg(a)*; *čiji*.
- **Use:** written relative clauses.
- **Pitfalls:** stranded prepositions (en); *što* + resumptive pronoun in writing.
- **Teach and prove:** combining items with prepositions. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `word-order-and-emphasis`
- **Form:** topic–focus ordering; clitics stay second.
- **Use:** new information last; contrastive fronting.
- **Pitfalls:** rigid SVO; clitic moved with the verb.
- **Teach and prove:** choose the order that answers a given question. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `verb-government`
- **Form:** dative verbs (*pomoći*, *vjerovati*), genitive verbs (*bojati se*, *sjećati se*), instrumental verbs (*baviti se*), fixed prepositions (*čekati* + accusative).
- **Use:** valency learnt with the verb.
- **Pitfalls:** calqued prepositions (en "wait for" → *za*).
- **Teach and prove:** verb cards carry case; gap-fill. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `collective-numerals`
- **Form:** *dvoje*, *troje* (mixed or children) + genitive plural; *dvojica*, *trojica* (men) + genitive plural.
- **Use:** counting people in news and speech.
- **Pitfalls:** using *dva* for mixed groups.
- **Teach and prove:** news-headline recognition; production with family members. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `ordinals-and-dates`
- **Form:** ordinals as adjectives; date in genitive; full stop after figures.
- **Use:** dates, floors, centuries.
- **Pitfalls:** missing full stop; nominative month in dates.
- **Teach and prove:** writing dates; reading birthdays. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** Pravopis [I]; HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `aorist-recognition`
- **Form:** endings -*h*, -*Ø*, -*Ø*, -*smo*, -*ste*, -*še*.
- **Use:** narrative writing; spoken chunks for vividness. **Recognition only** (except chunks).
- **Pitfalls:** aorist 2/3sg mistaken for the present.
- **Teach and prove:** recognition in texts and songs. **Recognition only.** Mastery: lessons: 7/10 comprehension or identification items; feed: 3 graded clip or text items (identify the form, its meaning or its variety) on 2 different days; no recall or productive use is required (needs the FE-21 exemption, §1).
- **Sources:** HG [I]; spoken-usage note [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `pluperfect-recognition`
- **Form:** perfect of *biti* + l-participle.
- **Use:** past before past in writing. **Recognition only.**
- **Pitfalls:** none in recognition; production not required.
- **Teach and prove:** timeline ordering in reading. **Recognition only.** Mastery: lessons: 7/10 comprehension or identification items; feed: 3 graded clip or text items (identify the form, its meaning or its variety) on 2 different days; no recall or productive use is required (needs the FE-21 exemption, §1).
- **Sources:** HG [I]; frequency-first *(judgement)*. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `secondary-imperfectives`
- **Form:** -*ava-*, -*iva-*, -*a-* derivation from prefixed perfectives (the *prepisati*/*prepisivati* and *prodati*/*prodavati* types); the unprefixed *dati*/*davati* pair is a primary pair, not a secondary imperfective.
- **Use:** each prefixed perfective has an imperfective partner.
- **Pitfalls:** using the perfective for habits because the imperfective is unknown.
- **Teach and prove:** derive-the-partner tasks; recognition in reading; mastery = produce the imperfective for 20 frequent prefixed verbs.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `neka-and-wishes`
- **Form:** *neka* + present; optative l-participle in fixed wishes (*živio*, *živjeli*).
- **Use:** let him / let them, permission, resignation; toasts and wishes.
- **Pitfalls:** *neka* + infinitive; treating *živjeli* as a plain past.
- **Teach and prove:** situation items (toast, letting someone do something); chunks only for the optative. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]; spoken-usage note [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `trebati-and-epistemic-modals`
- **Form:** personal *trebam* + infinitive; impersonal *treba* + infinitive; *treba mi* + nominative noun; *mora da*, *sigurno*, *vjerojatno*, *valjda*, *možda*.
- **Use:** need and obligation; degrees of certainty. Reference works differ on the personal use of *trebati*; both accepted *(judgement)*.
- **Pitfalls:** *treba* + *da* + present (neighbour form) produced; certainty levels flattened.
- **Teach and prove:** sort by certainty; transform need statements. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]; Pravopis [I]; *(judgement)*. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `work-and-study-vocab`
- **Form:** Scope and size: ~120 lemmas (contracts, applications, education system terms). Each entry carries: gender, feminine job pair, collocations; band 2,000–3,000. Rank band: drawn first from the B1 band, ranks 2,001–3,000 (`frequency/hr.md` (Targets and bands)); items outside the band are pinned by hand and flagged.
- **Use:** Workplaces, contracts, applications and the education system [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Education-system terms mapped one-to-one from the learner's country; feminine job forms avoided in formal texts. [I; written in the STANDARD migration]
- **Teach and prove:** CV and interview tasks. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `technology-internet-vocab`
- **Form:** Scope and size: ~80 lemmas, Croatian terms beside English loans. Each entry carries: native term, loan term, which one is more frequent in speech [I]; band 2,000–3,000. Rank band: drawn first from the B1 band, ranks 2,001–3,000 (`frequency/hr.md` (Targets and bands)); items outside the band are pinned by hand and flagged.
- **Use:** Devices, apps and online life, with the Croatian terms and the English loans used beside them [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Only the English loan known, so the Croatian term in official texts is missed (or the reverse in speech); loan nouns given a guessed gender. [I; written in the STANDARD migration]
- **Teach and prove:** app-settings reading; loan vs native term recognition. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `housing-vocab`
- **Form:** Scope and size: ~70 lemmas (rent, utilities, shared building costs, repairs). Each entry carries: gender, collocations (pay, rent, repair); band 2,000–3,000. Rank band: drawn first from the B1 band, ranks 2,001–3,000 (`frequency/hr.md` (Targets and bands)); items outside the band are pinned by hand and flagged.
- **Use:** Renting, neighbours, repairs, utilities and the building's shared costs [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Utilities and shared-cost terms mapped to the learner's own system; u against na with flat, house and floor chosen by translation. [I; written in the STANDARD migration]
- **Teach and prove:** rental ad reading; complaint roleplay. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `everyday-admin-vocab`
- **Form:** Scope and size: ~70 lemmas (bank, OIB, insurance, appointments). Each entry carries: gender, form-label spelling, abbreviation (*OIB*, *HZZO* as labels); band 2,000–3,000. Rank band: drawn first from the B1 band, ranks 2,001–3,000 (`frequency/hr.md` (Targets and bands)); items outside the band are pinned by hand and flagged.
- **Use:** Banks, forms, the OIB number, appointments, health insurance and official letters [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** OIB and insurance terms mistaken for equivalents in the learner's country; formal letter vocabulary used in speech. [I; written in the STANDARD migration]
- **Teach and prove:** form filling; official letter gist. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `false-friends`
- **Form:** Scope and size: ~20 per native language, keyed by native language. Each entry carries: the native-language look-alike, the real meaning, and the right Croatian word for the look-alike's meaning. Rank band: drawn first from the B1 band, ranks 2,001–3,000 (`frequency/hr.md` (Targets and bands)); items outside the band are pinned by hand and flagged.
- **Use:** Words that look like the learner's own but mean something else, keyed by native language (map §5) [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Trusting cognates across es, pt-BR, fr and en; the specific pairs are keyed per native language and must come from a dictionary, not guesses. [I; written in the STANDARD migration]
- **Teach and prove:** contrast cards; recognition traps. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `everyday-slang-and-loans`
- **Form:** Scope and size: ~80 recognition items: German loans (north), Italian/Venetian loans (coast), English loans, mild youth slang. Rank band: drawn first from the B1 band, ranks 2,001–3,000 (`frequency/hr.md` (Targets and bands)); items outside the band are pinned by hand and flagged.
- **Use:** recognition only; regional tags on each item.
- **Pitfalls:** Producing regional loans (German in the north, Italian on the coast) outside their region or in formal writing; recognition only, so production is not expected. [I; written in the STANDARD migration]
- **Teach and prove:** clip-based recognition. **Recognition only.** Mastery: lessons: 7/10 comprehension or identification items; feed: 3 graded clip or text items (identify the form, its meaning or its variety) on 2 different days; no recall or productive use is required (needs the FE-21 exemption, §1).
- **Sources:** spoken-usage note [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `kinship-terms`
- **Form:** Scope and size: ~30 lemmas: *stric*/*ujak*/*tetak*, *strina*/*ujna*/*teta*, *svekar*, *svekrva*, *punac*, *punica*, *zet*, *snaha*, the standard affinal set *šurjak*, *djever*, *zaova*, *svastika*, *svak*, *jetrva*; *šogor* and *šogorica* tagged colloquial and widespread, for recognition; *kum*, *kuma*; with possessive adjectives (-*in*/-*ov*) [I]. Rank band: drawn first from the B1 band, ranks 2,001–3,000 (`frequency/hr.md` (Targets and bands)); items outside the band are pinned by hand and flagged.
- **Use:** side-specific terms; *kum* as a strong social tie; regional variants recognised.
- **Pitfalls:** en, es, pt-BR and fr speakers expect one word for uncle and one for aunt; stric (father's brother) against ujak (mother's brother) and the in-law set confused; colloquial šogor produced in formal contexts. [I; written in the STANDARD migration]
- **Teach and prove:** family-tree tasks; address terms in roleplay. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** HG [I]; cultural note [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `frequent-words-b1`
- **Form:** Scope and size: the lemmas of ranks 2,001–3,000 (`frequency/hr.md` (Targets and bands)) that no themed B1 set covers; ~550 lemmas (themed B1 sets add ~465; the exact number is fixed when the filtered list is lemmatised) *(judgement)*. Each entry carries: lemma, gender (nouns), aspect partner (verbs), genitive singular where the stem changes, stress syllable, written-only flag, audio. Rank band: 2,001–3,000, from the filtered FrequencyWords list checked against ParlaSpeech-HR (`frequency/hr.md` (Sources, Checks)).
- **Use:** The frequent words of ranks 2,001-3,000 that no themed set of this level covers, ranked from the filtered subtitle list and checked against spoken data (`frequency/hr.md`), each noun with its gender and each verb with its aspect partner [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Band words learnt without aspect partner or case government; written-only words used in speech. [I; written in the STANDARD migration]
- **Teach and prove:** spaced recall in frequency order, inside the level's lessons; listening recognition in feed clips. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear or in text; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** frequency list (`frequency/hr.md`); *(judgement)*. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `pitch-accent-recognition`
- **Form:** Contrast: four accents (short/long, falling/rising) plus post-accent length; distribution: falling accents generally only on the first syllable or a one-syllable word, rising accents generally on any syllable except the last [V Wikipedia Serbo-Croatian phonology (tabulating Landau et al. 1999), en.wikipedia.org/wiki/Serbo-Croatian_phonology, read 2026-12-09]. Reading aid: the four dictionary accent marks are introduced here, not before (A1–A2 cards use a neutral stress mark and a macron for length) *(judgement)*.
- **Use:** The four accents of the standard (short and long, falling and rising) heard in broadcasting, and the many speakers, including in Zagreb, who use stress without tone; the four dictionary accent marks are introduced here; never scored; recognition only [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Over-investing in producing tones that many natives, including much of Zagreb, do not use; zh-Hans speakers mapping pitch accent onto lexical tone. [I; written in the STANDARD migration]
- **Teach and prove:** listening exposure with standard broadcast audio; awareness only. Scoring: never scored. **Recognition only.** Mastery: lessons: 7/10 comprehension or identification items; feed: 3 graded clip or text items (identify the form, its meaning or its variety) on 2 different days; no recall or productive use is required (needs the FE-21 exemption, §1).
- **Sources:** HG (phonology) [I]; *(judgement)*. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `intonation-patterns`
- **Form:** Contrast: statements, questions with/without *li*, lists, contrast.
- **Use:** Statements, questions with and without li, lists and contrast [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Rising at the end of li questions as if they were intonation questions; flat list intonation that hides list structure. [I; written in the STANDARD migration]
- **Teach and prove:** listen-and-label. Scoring: feedback only. Mastery: outside level-up (D8); lessons: 8/10 listen-and-choose items on the contrast; feed: 3 graded clip items; speaking is scored only where `phonology/hr.md` says the contrast is scored.
- **Sources:** HG (prosody) [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `connected-speech-reductions`
- **Form:** Contrast: dropped vowels, merged clitics, fast forms (*jel*, Zagreb *nemre*).
- **Use:** Dropped vowels, merged clitics and the fast forms of conversation (jel, nemre in Zagreb speech) [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Failing to parse jel, nemre or merged clitics in clips; producing reductions in formal speech. [I; written in the STANDARD migration]
- **Teach and prove:** dictation of fast clips. Scoring: recognition (transcription tasks), not scored in production. Mastery: outside level-up (D8); lessons: 8/10 listen-and-choose items on the contrast; feed: 3 graded clip items; speaking is scored only where `phonology/hr.md` says the contrast is scored.
- **Sources:** spoken-usage note [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `proclitic-stress-shift`
- **Form:** Contrast: stress moving to a preposition or *ne* in careful standard speech.
- **Use:** In careful standard speech the stress can move onto a preposition or ne before a word, so the two are said as one stressed unit (the types u grad, na more, ne znam); many speakers keep the stress on the word; never scored; recognition only [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Expecting the stress to move in all speech (it is a careful-standard feature, recognition only); missing the word boundary when a preposition carries the stress. [I; written in the STANDARD migration]
- **Teach and prove:** listening to broadcast speech; awareness that speakers differ. Scoring: never scored; recognition. **Recognition only.** Mastery: lessons: 7/10 comprehension or identification items; feed: 3 graded clip or text items (identify the form, its meaning or its variety) on 2 different days; no recall or productive use is required (needs the FE-21 exemption, §1).
- **Sources:** HG (phonology) [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `spoken-fillers`
- **Form:** Frame by label: *znači*, *kao*, *ono*, *mislim*, *ovaj*, *dakle*.
- **Use:** Situation: gaining time. Register boundary: spoken; some regional.
- **Pitfalls:** Using regional words such as Kajkavian kaj (for što) outside their region; overusing ono and znači in formal speech; translating en like as kao everywhere. [I; written in the STANDARD migration; corrected in the post-migration check]
- **Teach and prove:** clip identification; use in agent conversation. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id); spoken-usage note [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `idioms`
- **Form:** Frame by label: idioms stored as units with literal gloss and meaning, sourced from dictionaries, not invented.
- **Use:** Situation: everyday idioms.
- **Pitfalls:** Literal translation of native idioms into Croatian; idioms used in the wrong register. [I; written in the STANDARD migration]
- **Teach and prove:** match idiom and meaning. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `sequencing-a-story`
- **Form:** Frame by label: *prvo*, *zatim*, *onda*, *nakon toga*, *na kraju*.
- **Use:** Situation: telling what happened, in speech and writing, with aspect choice from `aspect-in-narrative`.
- **Pitfalls:** Imperfective verbs for each completed step of the story; onda repeated for every step. [I; written in the STANDARD migration]
- **Teach and prove:** retell with sequence markers. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `expressing-opinion`
- **Form:** Frame by label: *mislim da*, *po meni*, the verb *slagati se* and its negation (labels).
- **Use:** Situation: discussions, reviews, comments; *mislim da* + clause with clitic second inside it.
- **Pitfalls:** After a negated opinion verb (the ne mislim da type), es, pt-BR and fr speakers, whose languages use the subjunctive there, may reach for the conditional, where Croatian keeps the indicative; slagati se without its reflexive se or with the wrong case for the person agreed with. [I; written in the STANDARD migration; corrected in the post-migration check]
- **Teach and prove:** opinion tasks. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `cause-and-consequence`
- **Form:** Frame by label: *jer*, *zato što*, *budući da*, *pa*, *zato*.
- **Use:** Situation: explaining reasons; *budući da* more formal, *jer* everyday.
- **Pitfalls:** zato (so, therefore) confused with zato što (because); budući da and jer used interchangeably although budući da typically opens the sentence. [I; written in the STANDARD migration]
- **Teach and prove:** cause-effect joining. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `complaints-and-problems`
- **Form:** Frame by label: conditional of courtesy; *se*-passive for problems.
- **Use:** Situation: faulty goods, service problems. Register boundary: *Vi*.
- **Pitfalls:** Complaints too blunt without the conditional of courtesy; problems stated with an active subject where Croatian uses the se passive. [I; written in the STANDARD migration]
- **Teach and prove:** complaint roleplay. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `hopes-plans-ambitions`
- **Form:** Frame by label: *nadam se da*, *volio*/*voljela bih*, *planiram*.
- **Use:** Situation: future plans, wishes, interviews; gendered *volio*/*voljela* by speaker.
- **Pitfalls:** volio bih not agreeing with the speaker's gender (voljela bih); nadam se without da before a clause. [I; written in the STANDARD migration]
- **Teach and prove:** talk about plans. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `online-comments-and-replies`
- **Form:** Frame by label: agreement and disagreement markers, *@* mentions, clarification questions.
- **Use:** Situation: comments, replies, clarification.
- **Pitfalls:** ti used with strangers in comment threads where Vi is expected; clarification questions too blunt. [I; written in the STANDARD migration]
- **Teach and prove:** reply to a described post. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `summarising-a-short-text`
- **Form:** Frame by label: *u tekstu piše da*, *ukratko* (labels), reporting verbs + *da*.
- **Use:** Situation: summary of a clear text.
- **Pitfalls:** Copying sentences instead of summarising; tense shift in reported clauses by transfer. [I; written in the STANDARD migration]
- **Teach and prove:** three-sentence summaries graded for content. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `checking-understanding`
- **Form:** Frame by label: *molim?*, *kako?*, and a *li* question with the l-participle of *shvatiti* (label).
- **Use:** Situation: conversations with natives speaking fast; asking without losing face.
- **Pitfalls:** Asking for repetition with a bare što or the imperative, which can sound rude; a bare molim without the rising melody natives use for pardon. [I; written in the STANDARD migration]
- **Teach and prove:** clarification requests in agent talk. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `informal-go-between`
- **Form:** Frame by label: *kaže da*, *pita je li*.
- **Use:** Situation: relaying between two people.
- **Pitfalls:** Changing person and tense wrongly when relaying (kaže da keeps the original tense); forgetting je li for relayed yes/no questions. [I; written in the STANDARD migration]
- **Teach and prove:** three-party mediation tasks. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `formal-register`
- **Form:** Frame by label: *Poštovani* / *Poštovana*, *S poštovanjem*; *Vi* throughout; conditional of courtesy.
- **Use:** Vi throughout, formal openings and closings (Poštovani, S poštovanjem), and the conditional of courtesy [V-doc: map row]. Register boundary: emails to institutions.
- **Pitfalls:** Switching from Vi to ti in the middle of a formal text; lower-case Vi in a letter to one person; closing formulas mixed (Lijep pozdrav, common in work emails, closing a letter to an institution where S poštovanjem is expected). [I; written in the STANDARD migration; corrected in the post-migration check]
- **Teach and prove:** formal email writing. Mastery: lessons: 8/10 register choices (which form fits this reader or listener); feed: 3 graded clip items (pick the register or address form heard); productive use: one Talk/Text scene turn or typed answer in the right register, on 2 different days.
- **Sources:** CEFR (shared id); Pravopis [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `spoken-vs-standard`
- **Form:** Frame by label: *šta*/*što*, *di*/*gdje*, *kaj* (Kajkavian), dropped *h*.
- **Use:** What is standard and what is regional colloquial (šta, di, kaj, the dropped h), when each is fine, and why written Croatian keeps to the standard [V-doc: map row]. Register boundary: fine in speech; written answers standard.
- **Pitfalls:** Writing šta, di or kaj in formal texts; judging regional speech as wrong Croatian. [I; written in the STANDARD migration]
- **Teach and prove:** classify forms as standard or colloquial. Mastery: lessons: 8/10 register choices (which form fits this reader or listener); feed: 3 graded clip items (pick the register or address form heard); productive use: one Talk/Text scene turn or typed answer in the right register, on 2 different days.
- **Sources:** ZHJ [V]; spoken-usage note [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `diminutives-and-endearments`
- **Form:** -*ić*, -*ica*, -*ko*, -*če* (labels).
- **Use:** smallness, affection, softening (diminutive of coffee as politeness [I]).
- **Pitfalls:** Diminutives in formal or professional settings; diminutive suffixes applied by analogy to nouns that do not take them. [I; written in the STANDARD migration]
- **Teach and prove:** recognition; production with family words. Mastery: lessons: 8/10 register choices (which form fits this reader or listener); feed: 3 graded clip items (pick the register or address form heard); productive use: one Talk/Text scene turn or typed answer in the right register, on 2 different days.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.


## B2

### `adverbial-participles`
- **Form:** present -*ći* (from imperfectives, built on the 3pl present stem), past -*vši* / -*avši* (from perfectives); invariable.
- **Use:** simultaneous or prior action with the same subject; news, instructions and formal writing, rare in conversation.
- **Pitfalls:** -*ći* participle confused with -*ći* infinitives (*ići*, *doći*); subject mismatch (dangling participle) from en.
- **Teach and prove:** recognition in news first; unpack into a *dok* / *nakon što* clause; production only in formal writing tasks. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `past-conditional`
- **Form:** *bio*/*bila bih* + l-participle; condition *da sam* + l-participle; speech often uses the plain conditional for past meaning.
- **Use:** counterfactual past, regret, reproach.
- **Pitfalls:** es and pt-BR look for a pluperfect subjunctive; double *bih* in both clauses.
- **Teach and prove:** regret tasks from described situations; recognition of both the full and the plain form; full form required only in formal writing. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `concessive-clauses`
- **Form:** *iako*, *premda*, *makar* (+ present or conditional); *unatoč* / *usprkos* + dative (noun phrases).
- **Use:** concession in argument; *premda* more formal, *makar* also "even if".
- **Pitfalls:** *unatoč* + genitive (seen in usage, the norm prefers dative) [I]; *ali* added after *iako* (calque).
- **Teach and prove:** joining items; case after *unatoč*; register choice between *iako* and *premda*. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `definite-and-indefinite-adjectives`
- **Form:** short (*nov*) vs long (*novi*) masculine singular nominative/accusative inanimate; short-form declension recognised.
- **Use:** short = indefinite / predicative; long = definite, after demonstratives and possessives; speech mostly long.
- **Pitfalls:** short forms used after *taj* (en has no cue); over-correction in speech.
- **Teach and prove:** recognition in writing; formal-writing proofreading; never penalised in speech *(judgement)*. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `nominal-style-and-passive`
- **Form:** verbal nouns + genitive chains, passive participles, *se*-passive, *vršiti* + noun type constructions.
- **Use:** official, legal and news style; knowing how to unpack it into plain verbs.
- **Pitfalls:** stacking genitives incorrectly; translating literally into the native language.
- **Teach and prove:** paraphrase official notices (described) into everyday style and back; mastery = meaning-preserving paraphrase.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `clitic-cluster-order`
- **Form:** *li* > auxiliary (except *je*) > dative > accusative/genitive > *se* > *je*; *je* may drop after *se* (both occur; *se je* is common in Croatian, the dropped form more typical of the neighbouring standards) [I]; the accusative clitic *je* becomes *ju* before the auxiliary *je* (the *ju je* type) [I].
- **Use:** fixed regardless of speaker; errors are very noticeable.
- **Pitfalls:** *je* placed first; dative after accusative (en, fr order transfer).
- **Teach and prove:** tile ordering with three or four clitics; mastery = 90% correct clusters in writing.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `infinitive-vs-da-construction`
- **Form:** modal + infinitive (Croatian norm) vs modal + *da* + present (neighbour standards and some Croatian speech).
- **Use:** recognised in listening and accepted for meaning; Croatian form produced in writing.
- **Pitfalls:** *da*-construction learnt from Serbian-language materials or media.
- **Teach and prove:** tag clips by variety (never by "right/wrong"); written production graded towards the infinitive with a neutral note. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]; Pravopis [I]; *(judgement)*. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `standard-doublets`
- **Form:** two groups. True standard doublets: *njezin*/*njen*, -*oga*/-*og*, some jat-related pairs. Standard vs colloquial: *tko*/*ko*, *što*/*šta*, *je li*/*da li* (*ko* and *šta* are colloquial in Croatian and standard in the neighbouring standards) [I].
- **Use:** which form formal writing expects; all accepted in speech and in chat-style answers.
- **Pitfalls:** colloquial forms in formal writing; over-formal forms in chat.
- **Teach and prove:** proofreading for register; choose the formal form for a named reader. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** Pravopis [I]; HJP [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `news-and-media-vocab`
- **Form:** Scope and size: ~200 lemmas of news and headlines, rank band 3,000–5,000 (`frequency/hr.md`). Each entry carries: gender, aspect partner, register tag (headline style).
- **Use:** The language of news, headlines and current affairs [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Nominal-style words used in conversation; headline abbreviations misread. [I; written in the STANDARD migration]
- **Teach and prove:** headline gist; HRT clip comprehension. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `society-politics-vocab`
- **Form:** Scope and size: ~150 lemmas (Sabor, government, counties, elections, institutions). Each entry carries: neutral gloss; no partisan examples (sensitive-topic rules). Rank band: drawn first from the B2 band, ranks 3,001–5,000 (`frequency/hr.md` (Targets and bands)); items outside the band are pinned by hand and flagged.
- **Use:** Government, the Sabor, elections, counties and institutions [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Institutions mapped to the learner's own system (Sabor is not a two-chamber parliament); county (županija) confused with municipality. [I; written in the STANDARD migration]
- **Teach and prove:** news reading and summary. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `business-and-economy-vocab`
- **Form:** Scope and size: ~150 lemmas (companies, markets, prices, tourism, employment). Each entry carries: collocation partners (verb–noun). Rank band: drawn first from the B2 band, ranks 3,001–5,000 (`frequency/hr.md` (Targets and bands)); items outside the band are pinned by hand and flagged.
- **Use:** Companies, markets, prices, tourism economy and employment [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** English business loans where formal Croatian uses a native term; false friends in finance words. [I; written in the STANDARD migration]
- **Teach and prove:** business news gist; job-market texts. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `science-environment-vocab`
- **Form:** Scope and size: ~150 lemmas (climate, energy, Adriatic protection, research). Each entry carries: international vs native term pair where both exist (`croatian-neologisms`). Rank band: drawn first from the B2 band, ranks 3,001–5,000 (`frequency/hr.md` (Targets and bands)); items outside the band are pinned by hand and flagged.
- **Use:** Climate, energy, the sea and its protection, and research [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** International terms given an en or fr pronunciation; Croatian native terms not recognised in official texts. [I; written in the STANDARD migration]
- **Teach and prove:** explainer video comprehension. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `arts-culture-vocab`
- **Form:** Scope and size: ~150 lemmas (film, literature, music, theatre, reviews). Each entry carries: gender and evaluative collocations. Rank band: drawn first from the B2 band, ranks 3,001–5,000 (`frequency/hr.md` (Targets and bands)); items outside the band are pinned by hand and flagged.
- **Use:** Film, literature, music and theatre, and talking about a work [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Genre and review words used with transferred meanings; titles of works left undeclined in the sentence. [I; written in the STANDARD migration]
- **Teach and prove:** write a short review; read a review. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `word-building`
- **Form:** Scope: suffixes -*ost*, -*nje*, -*telj*, -*ač*, -*ica*, -*ski*, -*ni*, -*ov*; prefixes on nouns and verbs; word families. Size: ~40 affixes, ~200 derived lemmas *(judgement)*. Each entry carries: root, family members, meaning of the affix. Rank band: drawn first from the B2 band, ranks 3,001–5,000 (`frequency/hr.md` (Targets and bands)); items outside the band are pinned by hand and flagged.
- **Use:** Suffixes and prefixes for nouns, adjectives and verbs, and word families [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Coining words with native-language suffixes by analogy (en -ness, -ity); missing the sound changes a suffix brings (sound-changes-in-endings). [I; written in the STANDARD migration; corrected in the post-migration check]
- **Teach and prove:** derive-the-word and guess-the-meaning items; mastery = 70% correct guesses on unseen derived words.
- **Sources:** CEFR (shared id); HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `regional-lexical-variation`
- **Form:** Scope and size: ~100 recognition items tagged by region (Zagreb and north, Dalmatia, Istria and Kvarner, Slavonia). Rank band: drawn first from the B2 band, ranks 3,001–5,000 (`frequency/hr.md` (Targets and bands)); items outside the band are pinned by hand and flagged.
- **Use:** recognition only; standard form produced.
- **Pitfalls:** Mixing regional words from different regions in one text; producing regional words where the standard is expected; recognition only. [I; written in the STANDARD migration]
- **Teach and prove:** clip-based recognition with region tags; mastery = identify the standard equivalent. **Recognition only.** Mastery: lessons: 7/10 comprehension or identification items; feed: 3 graded clip or text items (identify the form, its meaning or its variety) on 2 different days; no recall or productive use is required (needs the FE-21 exemption, §1).
- **Sources:** spoken-usage note [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `frequent-words-b2`
- **Form:** Scope and size: the lemmas of ranks 3,001–5,000 (`frequency/hr.md` (Targets and bands)) that no themed B2 set covers; ~1,100 lemmas (themed B2 sets add ~900; the exact number is fixed when the filtered list is lemmatised) *(judgement)*. Each entry carries: lemma, gender (nouns), aspect partner (verbs), genitive singular where the stem changes, stress syllable, written-only flag, audio. Rank band: 3,001–5,000, from the filtered FrequencyWords list checked against ParlaSpeech-HR (`frequency/hr.md` (Sources, Checks)).
- **Use:** The frequent words of ranks 3,001-5,000 that no themed set of this level covers, ranked from the filtered subtitle list and checked against spoken data (`frequency/hr.md`), each noun with its gender and each verb with its aspect partner [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Written-only and news words used in conversation; neighbour-standard residue from the list taken as Croatian. [I; written in the STANDARD migration]
- **Teach and prove:** spaced recall in frequency order, inside the level's lessons; listening recognition in feed clips. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear or in text; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** frequency list (`frequency/hr.md`); *(judgement)*. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `pitch-accent-and-meaning`
- **Form:** Contrast: forms distinguished only by accent or vowel length (families by label: for neuters the genitive singular vs the genitive plural, the *sela* type; for feminines in -*a* the nominative singular vs the genitive plural, the *žena* type; some noun–noun pairs) [I].
- **Use:** The few word pairs told apart only by accent or length (for neuters the genitive singular against the genitive plural, the sela type; for feminines in -a the nominative singular against the genitive plural, the žena type), heard in context; never scored; recognition only [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Expecting accent to separate many words (only a few pairs, mostly case forms); trying to produce the distinctions, which are recognition only. [I; written in the STANDARD migration]
- **Teach and prove:** pick the meaning from context in broadcast audio. Scoring: never scored; context listening only. **Recognition only.** Mastery: lessons: 7/10 comprehension or identification items; feed: 3 graded clip or text items (identify the form, its meaning or its variety) on 2 different days; no recall or productive use is required (needs the FE-21 exemption, §1).
- **Sources:** HG (phonology) [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `reading-aloud-standard`
- **Form:** Contrast: careful *ije* (one syllable is the orthoepic norm; two syllables are widespread), pronounced *h*, standard stress, no clipped forms.
- **Use:** The careful pronunciation of news reading and formal speech: ije (one syllable as the orthoepic norm, feedback only), h, standard stress [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Reading ije always as two syllables where careful reading uses one (feedback only); dropping h in news reading; stress on the last syllable (fr). [I; written in the STANDARD migration]
- **Teach and prove:** read a news paragraph aloud; compare with a broadcast model. Scoring: transcript accuracy against the text; *ije* syllable count and prosody feedback only. Mastery: outside level-up (D8); lessons: 8/10 listen-and-choose items on the contrast; feed: 3 graded clip items; speaking is scored only where `phonology/hr.md` says the contrast is scored.
- **Sources:** HG (phonology) [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `argument-connectors`
- **Form:** Frame by label: *osim toga*, *međutim*, *dakle*, *na primjer*, *tako da*, *s jedne strane … s druge strane*.
- **Use:** Situation: essays, presentations, discussions.
- **Pitfalls:** Using međutim and ali interchangeably in one sentence; dakle as a filler in writing; tako da confused with purpose da bi. [I; written in the STANDARD migration]
- **Teach and prove:** outline-to-paragraph tasks; connector choice items. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `concession-and-opposition`
- **Form:** Frame by label: *iako*, *ipak*, *unatoč tome*, *s druge strane*.
- **Use:** Situation: weighing arguments.
- **Pitfalls:** unatoč and usprkos used as clause openers instead of with the dative (unatoč tome što for clauses); iako with a comma error. [I; written in the STANDARD migration]
- **Teach and prove:** pros-and-cons writing; spoken rebuttal with an agent. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `facilitating-a-discussion`
- **Form:** Frame by label: inviting others (*misliti* with *Vi*, label), building on ideas, keeping the floor moving.
- **Use:** Situation: meetings, study groups.
- **Pitfalls:** Inviting others with ti in a formal group; overusing imperatives when inviting turns. [I; written in the STANDARD migration]
- **Teach and prove:** agent group discussion; scored on turns that invite or build. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `hedging-and-nuance`
- **Form:** Frame by label: conditional, *valjda*, *možda*, *čini mi se*, *koliko znam*.
- **Use:** Situation: careful claims.
- **Pitfalls:** Stacking hedges (valjda možda) that sound unsure; conditional softeners with the wrong participle gender. [I; written in the STANDARD migration]
- **Teach and prove:** soften-the-claim transformations. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `online-collaboration`
- **Form:** Frame by label: linking to others' points, clarifying misunderstandings, *Vi*/*ti* choice online.
- **Use:** Situation: shared documents, group chats, forums.
- **Pitfalls:** ti and Vi mixed in group threads; clarifications that sound like corrections. [I; written in the STANDARD migration]
- **Teach and prove:** comment on a shared plan (described). Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `polite-disagreement`
- **Form:** Frame by label: acknowledge then contrast (*razumijem*, *ali* by label), conditional softeners.
- **Use:** Situation: work and social disagreement. Register boundary: blunt disagreement among friends is common and not rude [I].
- **Pitfalls:** Starting with a flat ne; translating en I'm afraid or fr je crains literally; conceding without a contrast marker. [I; written in the STANDARD migration]
- **Teach and prove:** disagreement roleplay graded for softening. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `reformulating`
- **Form:** Frame by label: *odnosno*, *tj.*, *drugim riječima*, *mislim*.
- **Use:** Situation: not being understood.
- **Pitfalls:** tj. and odnosno read with the wrong meaning (odnosno can mean or rather and also respectively); repeating instead of rephrasing. [I; written in the STANDARD migration]
- **Teach and prove:** paraphrase tasks under time limits. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `relaying-detailed-arguments`
- **Form:** Frame by label: reporting verbs (*tvrdi*, *navodi*, *ističe*) + *da*.
- **Use:** Situation: passing on a complex text in your field.
- **Pitfalls:** Reporting verbs chosen without regard to stance (tvrdi suggests doubt); tense shifted in reported clauses. [I; written in the STANDARD migration]
- **Teach and prove:** mediation of an article into the native language or Croatian. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `structuring-an-argument`
- **Form:** Frame by label: introduction, development, conclusion markers (*prvo*, *nadalje*, *zaključno*).
- **Use:** Situation: essays and talks.
- **Pitfalls:** Paragraph markers translated from en (firstly, secondly) with no Croatian equivalents chosen; conclusions without zaključno or a summary marker. [I; written in the STANDARD migration]
- **Teach and prove:** structured opinion essay with a rubric. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `verb-noun-collocations`
- **Form:** Scope: collocations that differ from the learner's language (decide, pay attention, take part, make a mistake), keyed by native language. Frame by label: verb + noun pairs (*donijeti odluku* type).
- **Use:** Which verb goes with which noun (make a decision, pay attention) where Croatian differs from the learner's language [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Literal transfer of the native verb (make a decision, pay attention) instead of the Croatian collocation; collocations must come from a dictionary, not guesses. [I; written in the STANDARD migration]
- **Teach and prove:** collocation matching; error-spotting of calques. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `professional-writing-register`
- **Form:** Frame by label: *Poštovani*, *S poštovanjem*, impersonal *se*, conditional of courtesy.
- **Use:** Situation: emails, reports, formal letters. Register boundary: no colloquial forms or particles.
- **Pitfalls:** Bok or ćao in work emails; ti in professional emails; missing capital Vi; Lijep pozdrav, common in work emails, used to close an official letter where S poštovanjem is expected. [I; written in the STANDARD migration; corrected in the post-migration check]
- **Teach and prove:** write a formal email; graded on register markers. Mastery: lessons: 8/10 register choices (which form fits this reader or listener); feed: 3 graded clip items (pick the register or address form heard); productive use: one Talk/Text scene turn or typed answer in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `media-register`
- **Form:** Frame by label: standard pronunciation and nominal style vs colloquial particles.
- **Use:** Situation: news anchors vs talk shows, sport commentary and web portals.
- **Pitfalls:** Imitating talk-show colloquial speech in formal speaking tasks; nominal news style used in conversation. [I; written in the STANDARD migration]
- **Teach and prove:** register identification in clips. Mastery: lessons: 8/10 register choices (which form fits this reader or listener); feed: 3 graded clip items (pick the register or address form heard); productive use: one Talk/Text scene turn or typed answer in the right register, on 2 different days.
- **Sources:** spoken-usage note [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.


## C1

### `literary-tenses-recognition`
- **Form:** imperfect (-*ah*/-*jah*, 3sg -*aše*/-*jaše*), full aorist paradigm.
- **Use:** literature, folk songs, older texts. **Recognition only.**
- **Pitfalls:** reading imperfect as conditional or present.
- **Teach and prove:** public-domain excerpts (e.g. *Priče iz davnine*, V-doc content sources) with tense identification. **Recognition only.** Mastery: lessons: 7/10 comprehension or identification items; feed: 3 graded clip or text items (identify the form, its meaning or its variety) on 2 different days; no recall or productive use is required (needs the FE-21 exemption, §1).
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `complex-sentence-architecture`
- **Form:** several subordinate and relative clauses; clitic second inside each clause.
- **Use:** essays, legal and academic texts.
- **Pitfalls:** clitic drifts to the main clause; agreement lost across distance.
- **Teach and prove:** sentence-combining; error-spotting in long sentences. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `colloquial-syntax`
- **Form:** verb drop, fronting, repetition, expressive reduplication, afterthoughts.
- **Use:** fast conversation; mostly recognition.
- **Pitfalls:** misparsing fragments.
- **Teach and prove:** clip comprehension with fast speech. **Recognition only.** Mastery: lessons: 7/10 comprehension or identification items; feed: 3 graded clip or text items (identify the form, its meaning or its variety) on 2 different days; no recall or productive use is required (needs the FE-21 exemption, §1).
- **Sources:** spoken-usage note [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `participial-adjectives`
- **Form:** adjectives from present (-*ći* + adjective endings) and passive participles.
- **Use:** technical and formal writing.
- **Pitfalls:** declension of participial adjectives left as invariable -*ći*.
- **Teach and prove:** technical text reading; production in formal writing. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `academic-lexicon`
- **Form:** Scope and size: ~300 lemmas (reporting verbs, abstract nouns, hedges), rank band 5,000–8,000 plus written-only items. Each entry carries: register tag, collocations.
- **Use:** Hedges, reporting verbs and abstract nouns of academic and specialised texts [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Reporting verbs used without their stance meaning; neighbour-standard academic terms produced instead of the Croatian ones. [I; written in the STANDARD migration]
- **Teach and prove:** academic abstract reading; summary writing. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `proverbs-and-references`
- **Form:** Scope: sayings and references taken from dictionaries and public-domain sources, never invented, with usage notes. Size: ~80 items *(judgement)*. Each entry carries: literal gloss, meaning, when it is used. Rank band: drawn first from the C1 band, ranks 5,001–8,000 (`frequency/hr.md` (Targets and bands)); items outside the band are pinned by hand and flagged.
- **Use:** Common sayings and shared cultural references, with where they are used [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Translating native proverbs literally; using a proverb without knowing its register or slant; any proverb shown must come from a cited source. [I; written in the STANDARD migration]
- **Teach and prove:** match proverb and situation. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `synonym-precision`
- **Form:** Scope: near-synonym sets differentiated by meaning, register and collocation. Size: ~150 lemmas *(judgement)*. Each entry carries: register and collocation tags. Rank band: drawn first from the C1 band, ranks 5,001–8,000 (`frequency/hr.md` (Targets and bands)); items outside the band are pinned by hand and flagged.
- **Use:** Choosing between near-synonyms by meaning, register and collocation [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Choosing a near-synonym by the gloss alone without register or collocation; neighbour-standard synonyms produced as Croatian. [I; written in the STANDARD migration]
- **Teach and prove:** choose-the-best-word items. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `colloquial-lexicon`
- **Form:** Scope and size: ~150 recognition items (Zagreb, Split, youth speech), rude items flagged. Rank band: drawn first from the C1 band, ranks 5,001–8,000 (`frequency/hr.md` (Targets and bands)); items outside the band are pinned by hand and flagged.
- **Use:** recognition; rude items never produced by Okiri.
- **Pitfalls:** Producing rude items without knowing their strength; recognition only, never produced by Okiri content. [I; written in the STANDARD migration]
- **Teach and prove:** clip recognition; strength rating. **Recognition only.** Mastery: lessons: 7/10 comprehension or identification items; feed: 3 graded clip or text items (identify the form, its meaning or its variety) on 2 different days; no recall or productive use is required (needs the FE-21 exemption, §1).
- **Sources:** spoken-usage note [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `croatian-neologisms`
- **Form:** Scope: native coinages beside international words; which readers expect which. Size: ~60 pairs *(judgement)*. Each entry carries: both forms, register and frequency note. Rank band: drawn first from the C1 band, ranks 5,001–8,000 (`frequency/hr.md` (Targets and bands)); items outside the band are pinned by hand and flagged.
- **Use:** Native coinages proposed by language advisers next to the international words most people use, and how to read the choice [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Treating native coinages as the only correct form, or as wrong; using coinages in casual speech where natives use the international word. [I; written in the STANDARD migration]
- **Teach and prove:** register choice items. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** HJP [I]; ZHJ [V]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `frequent-words-c1`
- **Form:** Scope and size: the lemmas of ranks 5,001–8,000 (`frequency/hr.md` (Targets and bands)) that no themed C1 set covers; ~2,500 lemmas (themed C1 sets add ~450; the exact number is fixed when the filtered list is lemmatised) *(judgement)*. Each entry carries: lemma, gender (nouns), aspect partner (verbs), genitive singular where the stem changes, stress syllable, written-only flag, audio. Rank band: 5,001–8,000, from the filtered FrequencyWords list checked against ParlaSpeech-HR (`frequency/hr.md` (Sources, Checks)); from C1, `hr_full.txt` supplies the ranks.
- **Use:** The frequent words of ranks 5,001-8,000 that no themed set of this level covers, ranked from the filtered subtitle list and checked against spoken data (`frequency/hr.md`), each noun with its gender and each verb with its aspect partner; words frequent only in writing are flagged as reading targets [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Written-only items used in speech; long-tail neighbour or regional forms taken as standard. [I; written in the STANDARD migration]
- **Teach and prove:** spaced recall in frequency order, inside the level's lessons; listening recognition in feed clips. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear or in text; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** frequency list (`frequency/hr.md`); *(judgement)*. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `expressive-intonation`
- **Form:** Contrast: surprise, irony, insistence, politeness.
- **Use:** Intonation for surprise, irony, insistence and politeness [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Irony missed because only the words are read; politeness contours transferred from the native language. [I; written in the STANDARD migration]
- **Teach and prove:** identify attitude in clips; imitation with feedback. Scoring: feedback only, never scored. Mastery: outside level-up (D8); lessons: 8/10 listen-and-choose items on the contrast; feed: 3 graded clip items; speaking is scored only where `phonology/hr.md` says the contrast is scored.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `dialect-pronunciation`
- **Form:** Contrast: Kajkavian, Čakavian and Dalmatian Štokavian features; ikavian reflexes; Slavonian and Istrian accents.
- **Use:** Recognising Kajkavian, Čakavian and Dalmatian Štokavian speech, ikavian forms (mliko, dite) and the accents of Slavonia and Istria; recognition only [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Judging dialect speech as wrong or uneducated; ikavian forms (mliko, dite) taken as errors; recognition only. [I; written in the STANDARD migration]
- **Teach and prove:** clip recognition with region tags. Scoring: never scored. **Recognition only.** Mastery: lessons: 7/10 comprehension or identification items; feed: 3 graded clip or text items (identify the form, its meaning or its variety) on 2 different days; no recall or productive use is required (needs the FE-21 exemption, §1).
- **Sources:** ZHJ [V]; dialectology [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `debate-and-persuasion`
- **Form:** Frame by label: rebuttal markers, rhetorical questions with *zar*.
- **Use:** Situation: debates, persuasive talks.
- **Pitfalls:** Rhetorical zar questions read as real questions; persuasion too direct for the setting. [I; written in the STANDARD migration]
- **Teach and prove:** debate with an agent; rubric for argument and register. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `explaining-cultural-references`
- **Form:** Frame by label: definitions and comparisons.
- **Use:** Situation: explaining a custom or allusion to an outsider.
- **Pitfalls:** Explanations that rank neighbours or regions; references explained without a source. [I; written in the STANDARD migration]
- **Teach and prove:** explain a cultural card to a described listener. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `idiomatic-fluency`
- **Form:** Frame by label: idioms from `idioms` used in context.
- **Use:** Situation: natural speech at speed.
- **Pitfalls:** Overusing idioms in neutral contexts; mixing two idioms into one. [I; written in the STANDARD migration]
- **Teach and prove:** follow idioms in fast clips; use two in free speech. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `irony-and-understatement`
- **Form:** Frame by label: intonation plus particles (*baš*, *ma*) for irony.
- **Use:** Situation: comedy, banter, columns.
- **Pitfalls:** Taking ironic baš or ma at face value; using irony in formal writing. [I; written in the STANDARD migration]
- **Teach and prove:** detect irony in clips; explain it. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `steering-a-discussion`
- **Form:** Frame by label: open questions, summarising, weighing.
- **Use:** Situation: chairing.
- **Pitfalls:** Closing others down with imperatives; summaries that change the speaker's position. [I; written in the STANDARD migration]
- **Teach and prove:** lead an agent group task. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `storytelling-and-anecdote`
- **Form:** Frame by label: aorist chunks for vividness, historical present.
- **Use:** Situation: anecdotes in conversation.
- **Pitfalls:** Producing the aorist beyond the few lively chunks natives use; tense switches without the historical present cue. [I; written in the STANDARD migration]
- **Teach and prove:** tell an anecdote; rubric for timing and tense effect. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `synthesis-of-sources`
- **Form:** Frame by label: reporting verbs, contrast markers.
- **Use:** Situation: reports from several sources.
- **Pitfalls:** Copying one source's structure; not signalling which source a claim comes from. [I; written in the STANDARD migration]
- **Teach and prove:** combine two articles into one account. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `wordplay-and-humour`
- **Form:** Frame by label: puns explained after the fact.
- **Use:** Situation: ads, headlines, comedy.
- **Pitfalls:** Explaining puns too early (spoils them) or not at all; humour about neighbours or regions that the wording rule forbids. [I; written in the STANDARD migration]
- **Teach and prove:** explain a real headline pun (sourced, not invented). Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `written-cohesion`
- **Form:** Frame by label: referential pro-drop, demonstratives, connectors across paragraphs.
- **Use:** Situation: long texts.
- **Pitfalls:** Repeating full noun phrases where pro-drop or a demonstrative would link; ambiguous on and ona reference across paragraphs. [I; written in the STANDARD migration]
- **Teach and prove:** paragraph linking in essays. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `register-switching`
- **Form:** as described in the map row: Moving between standard, colloquial and regional speech as a situation changes [V-doc: `docs/curriculum/hr.md`].
- **Use:** Situation: standard ↔ colloquial ↔ regional as the setting changes. Register boundary: what each listener expects.
- **Pitfalls:** Switching register mid-sentence by accident; colloquial forms in formal turns after a casual exchange. [I; written in the STANDARD migration]
- **Teach and prove:** rewrite a message for a different listener. Mastery: lessons: 8/10 register choices (which form fits this reader or listener); feed: 3 graded clip items (pick the register or address form heard); productive use: one Talk/Text scene turn or typed answer in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `online-tone-and-register`
- **Form:** as described in the map row: Adapting tone and register in comments, chats and posts [V-doc: `docs/curriculum/hr.md`].
- **Use:** Situation: comments, chats, posts. Register boundary: diacritic-less informal writing vs standard posts.
- **Pitfalls:** Diacritic-less writing in formal online contexts; ti with strangers in public replies. [I; written in the STANDARD migration]
- **Teach and prove:** adapt a comment's tone. Mastery: lessons: 8/10 register choices (which form fits this reader or listener); feed: 3 graded clip items (pick the register or address form heard); productive use: one Talk/Text scene turn or typed answer in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `strong-language-awareness`
- **Form:** Scope: recognition of swearing, its strength and where it is acceptable.
- **Use:** Recognising swearing, its strength and where it is acceptable; never produced by Okiri content; recognition only [V-doc: map row]. Register boundary: never produced by Okiri content.
- **Pitfalls:** Underestimating the strength of a swear word because it is frequent in clips; recognition only, never produced. [I; written in the STANDARD migration]
- **Teach and prove:** rate strength in described clips. **Recognition only.** Mastery: lessons: 7/10 comprehension or identification items; feed: 3 graded clip or text items (identify the form, its meaning or its variety) on 2 different days; no recall or productive use is required (needs the FE-21 exemption, §1).
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `literary-and-journalistic-register`
- **Form:** as described in the map row: The styles of literature, columns and long-form journalism [V-doc: `docs/curriculum/hr.md`].
- **Use:** Situation: literature, columns, long-form journalism. Register boundary: stylistic word order, nominal style.
- **Pitfalls:** Imitating column style in neutral writing; literary word order taken as an error. [I; written in the STANDARD migration]
- **Teach and prove:** compare a column and a news piece. Mastery: lessons: 8/10 register choices (which form fits this reader or listener); feed: 3 graded clip items (pick the register or address form heard); productive use: one Talk/Text scene turn or typed answer in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `dialect-awareness`
- **Form:** Scope: Kajkavian, Čakavian and Štokavian as equal parts of Croatian (Croatian Language Act 2024) [V-doc: map, ZHJ read 8 Dec 2026].
- **Use:** Kajkavian, Čakavian and Štokavian as equal parts of Croatian (as the 2024 language law states), where each is spoken, and their place in song, literature and comedy; recognition only [V-doc: map row]. Register boundary: respectful; dialect is not "bad Croatian".
- **Pitfalls:** Calling Kajkavian or Čakavian dialects of another language or wrong Croatian (the 2024 Act names all three as part of Croatian); recognition only. [I; written in the STANDARD migration]
- **Teach and prove:** cultural cards; song and literature recognition. **Recognition only.** Mastery: lessons: 7/10 comprehension or identification items; feed: 3 graded clip or text items (identify the form, its meaning or its variety) on 2 different days; no recall or productive use is required (needs the FE-21 exemption, §1).
- **Sources:** ZHJ [V]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `neighbouring-standards`
- **Form:** Scope: understanding Bosnian, Montenegrin and Serbian speakers; ekavian forms; Cyrillic recognition.
- **Use:** Understanding speakers of the neighbouring standards, with ekavian forms, Cyrillic in Serbian texts and the frequent word differences, described respectfully and without ranking; recognition only [V-doc: map row]. Register boundary: respectful, no ranking; each labelled with its own language.
- **Pitfalls:** Calling Bosnian, Montenegrin or Serbian forms wrong Croatian; producing their forms as Croatian; recognition only. [I; written in the STANDARD migration]
- **Teach and prove:** labelled clips with comprehension questions. **Recognition only.** Mastery: lessons: 7/10 comprehension or identification items; feed: 3 graded clip or text items (identify the form, its meaning or its variety) on 2 different days; no recall or productive use is required (needs the FE-21 exemption, §1).
- **Sources:** dialectology and sociolinguistics [I]; *(judgement)*. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.


## C2

### `literary-and-archaic-forms`
- **Form:** older case endings, archaic word order and forms in classic literature and liturgy.
- **Use:** **Recognition only.**
- **Pitfalls:** Taking archaic case endings for errors; producing them in modern writing; recognition only. [I; written in the STANDARD migration]
- **Teach and prove:** public-domain classics with glossing. **Recognition only.** Mastery: lessons: 7/10 comprehension or identification items; feed: 3 graded clip or text items (identify the form, its meaning or its variety) on 2 different days; no recall or productive use is required (needs the FE-21 exemption, §1).
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `stylistic-word-order`
- **Form:** marked orders and clitic placement for rhythm and emphasis.
- **Use:** literature, speeches, columns.
- **Pitfalls:** Using marked literary order in neutral texts; moving clitics out of second place in imitation of verse. [I; written in the STANDARD migration]
- **Teach and prove:** analyse the effect of order in sourced texts. Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** HG [I]. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `orthography-and-norm-points`
- **Form:** *neću*/*ne ću*, *pogreška*/*pogrješka* (turns on the short-jat-after-consonant-plus-*r* rule of `sound-changes-in-endings`), some capitals.
- **Use:** choose consciously for a reader; both accepted in grading.
- **Pitfalls:** Marking one of two accepted spellings wrong (neću and ne ću); mixing variants of one point inside the same text. [I; written in the STANDARD migration]
- **Teach and prove:** choose for a named reader (school, newspaper, institution). Mastery: lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.
- **Sources:** Pravopis [I]; *(judgement)*. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `connotation-and-nuance`
- **Form:** Scope: connotation in word choice. Size: ~150 lemmas *(judgement)*. Each entry carries: connotation tag. Rank band: drawn first from the C2 band, ranks 8,001–12,000+ (`frequency/hr.md` (Targets and bands)); items outside the band are pinned by hand and flagged.
- **Use:** Connotation and nuance in word choice [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Choosing words by the gloss without their connotation; slang connotations of neutral-looking words missed. [I; written in the STANDARD migration]
- **Teach and prove:** rate connotation; rewrite for a different effect. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `rare-and-literary-lexicon`
- **Form:** Scope: rare, literary, archaic words, Kajkavian and Čakavian literary words; recognition. Size: ~400 lemmas *(judgement)*. Each entry carries: source and period. Rank band: drawn first from the C2 band, ranks 8,001–12,000+ (`frequency/hr.md` (Targets and bands)); items outside the band are pinned by hand and flagged.
- **Use:** Rare, literary and archaic words, including Kajkavian and Čakavian words of literature [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Producing rare or archaic words in neutral writing; Kajkavian or Čakavian literary words taken for errors. [I; written in the STANDARD migration]
- **Teach and prove:** literary reading. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `frequent-words-c2`
- **Form:** Scope and size: the lemmas of ranks 8,001–12,000+ (`frequency/hr.md` (Targets and bands)) that no themed C2 set covers; ~4,000 lemmas (themed C2 sets are small; the exact number is fixed when the filtered list is lemmatised) *(judgement)*. Each entry carries: lemma, gender (nouns), aspect partner (verbs), genitive singular where the stem changes, stress syllable, written-only flag, audio. Rank band: 8,001–12,000+, from the filtered FrequencyWords list checked against ParlaSpeech-HR (`frequency/hr.md` (Sources, Checks)); from C1, `hr_full.txt` supplies the ranks.
- **Use:** The frequent words of ranks 8,001-12,000 and beyond that no themed set of this level covers, ranked from the filtered subtitle list and checked against spoken data (`frequency/hr.md`), each noun with its gender and each verb with its aspect partner; words frequent only in writing are flagged as reading targets [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Long-tail items taken from the list without checking register; neighbour-standard residue in the tail. [I; written in the STANDARD migration]
- **Teach and prove:** spaced recall in frequency order, inside the level's lessons; listening recognition in feed clips. Mastery: lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear or in text; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.
- **Sources:** frequency list (`frequency/hr.md`); *(judgement)*. Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `prosody-for-precision`
- **Form:** Contrast: contrastive emphasis and phrasing.
- **Use:** Using prosody so that finer points of meaning are clear [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Stress or contour placed by native habit so that the contrast is lost; overstressing clitics. [I; written in the STANDARD migration]
- **Teach and prove:** contrastive emphasis tasks. Scoring: feedback only. Mastery: outside level-up (D8); lessons: 8/10 listen-and-choose items on the contrast; feed: 3 graded clip items; speaking is scored only where `phonology/hr.md` says the contrast is scored.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `regional-accents`
- **Form:** Contrast: any regional accent at speed (island, Zagorje speech).
- **Use:** Following any regional accent at speed, including island and Zagorje speech; recognition only [V-doc: map row, `docs/curriculum/hr.md`].
- **Pitfalls:** Treating island or Zagorje accents as less correct; recognition only. [I; written in the STANDARD migration]
- **Teach and prove:** comprehension of regional clips. Scoring: never scored. **Recognition only.** Mastery: lessons: 7/10 comprehension or identification items; feed: 3 graded clip or text items (identify the form, its meaning or its variety) on 2 different days; no recall or productive use is required (needs the FE-21 exemption, §1).
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `allusion-and-wordplay`
- **Form:** Frame by label: sourced allusions only.
- **Use:** Situation: allusion to literature, songs, film.
- **Pitfalls:** Using allusions the listener cannot share; any quoted allusion must be sourced, never invented. [I; written in the STANDARD migration]
- **Teach and prove:** explain allusions in sourced texts. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `building-consensus`
- **Form:** Frame by label: summarising, proposing compromise.
- **Use:** Situation: complex group decisions.
- **Pitfalls:** Summaries that take sides; compromise proposals phrased as commands. [I; written in the STANDARD migration]
- **Teach and prove:** guide an agent group to agreement. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `explaining-how-a-text-works`
- **Form:** Frame by label: analytical vocabulary.
- **Use:** Situation: analysing slant and irony.
- **Pitfalls:** Describing content instead of how the text works; missing slant carried by word choice. [I; written in the STANDARD migration]
- **Teach and prove:** analyse a sourced article. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `fine-modification`
- **Form:** Frame by label: degree adverbs, particles.
- **Use:** Situation: fine degree and certainty.
- **Pitfalls:** Stacking degree words; particles with the wrong nuance (baš against sasvim). [I; written in the STANDARD migration]
- **Teach and prove:** nuance rewriting. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `genre-conventions`
- **Form:** Frame by label: genre templates by label.
- **Use:** Situation: reports, reviews, articles, official letters.
- **Pitfalls:** Using one template for every genre; formal letter conventions in a review. [I; written in the STANDARD migration]
- **Teach and prove:** write in a named genre. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `managing-online-friction`
- **Form:** Frame by label: de-escalation moves.
- **Use:** Situation: heated threads.
- **Pitfalls:** Replying in kind to hostile comments; ti when de-escalating with strangers. [I; written in the STANDARD migration]
- **Teach and prove:** de-escalate a described thread. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `self-repair-and-restructuring`
- **Form:** Frame by label: smooth restructuring.
- **Use:** Situation: difficulty mid-utterance.
- **Pitfalls:** Restarting a whole sentence instead of restructuring; repairs that switch register. [I; written in the STANDARD migration]
- **Teach and prove:** reformulate under time pressure. Mastery: lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `social-meaning-of-variation`
- **Form:** as described in the map row: What regional, urban and standard forms signal about a speaker, and how to talk about it respectfully [V-doc: `docs/curriculum/hr.md`].
- **Use:** Situation: what regional, urban and standard forms signal. Register boundary: respectful discussion only.
- **Pitfalls:** Describing regional forms with value words (better, purer); stereotyping speakers by accent. [I; written in the STANDARD migration]
- **Teach and prove:** discuss described speakers. Mastery: lessons: 8/10 register choices (which form fits this reader or listener); feed: 3 graded clip items (pick the register or address form heard); productive use: one Talk/Text scene turn or typed answer in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `institutional-and-diplomatic-register`
- **Form:** as described in the map row: The language of institutions, diplomacy and the law [V-doc: `docs/curriculum/hr.md`].
- **Use:** Situation: institutions, diplomacy, law. Register boundary: formal, impersonal.
- **Pitfalls:** Colloquial forms in institutional writing; neighbour-standard legal terms produced as Croatian. [I; written in the STANDARD migration]
- **Teach and prove:** read legal and institutional texts. Mastery: lessons: 8/10 register choices (which form fits this reader or listener); feed: 3 graded clip items (pick the register or address form heard); productive use: one Talk/Text scene turn or typed answer in the right register, on 2 different days.
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.

### `cross-cultural-mediation`
- **Form:** as described in the map row: Mediating between Croatian speakers and people of other communities, including across the region [V-doc: `docs/curriculum/hr.md`].
- **Use:** Situation: mediating across communities in the region and beyond. Register boundary: neutral, no ranking of languages.
- **Pitfalls:** Taking sides in the neighbour question; wording that ranks languages or peoples (forbidden by the map header). [I; written in the STANDARD migration]
- **Teach and prove:** mediation tasks between described parties. Mastery: lessons: 8/10 register choices (which form fits this reader or listener); feed: 3 graded clip items (pick the register or address form heard); productive use: one Talk/Text scene turn or typed answer in the right register, on 2 different days. ---
- **Sources:** CEFR (shared id). Notes text: author and resolver, 9 Dec 2026, reviewed in `reviews/hr.md`; Croatian forms are labels and [I] unless tagged.


## Open questions (kept from the interim notes §5)

Each is now an owner row in `docs/curriculum/reviews/hr.md` (Disagreement log) or an item in the map's
"Judgement calls to verify".

1. **Neighbour contamination (~10%) in the subtitle list** [V computed, 50k and full files]: rebuild
   per file from OPUS with the marker filter (cleaner data; no licence, counts-only basis), or accept
   the subtracted aggregate FrequencyWords list for v1 (CC BY-SA 4.0 declared by the compiler)? The
   licence basis of each option is in 4.6. *(owner)*
2. **CLASSLA model licence:** confirm the CLARIN.SI entry for the Croatian standard and non-standard
   lemmatisation models (expected CC BY-SA 4.0) before the build.
3. **Shipped vs server-side ranks:** if ranks ship in the app, the CC BY-SA release of the rank file
   and a credits entry are required (4.6). *(owner)*
4. **New A2 grammar load:** A2 grammar grew from 20 to 28 concepts today. Resolved: both stay at A2
   (reviewer B: the A2 writing and online can-dos need the punctuation; names are recognition first,
   with `locative-instrumental-full` now a prerequisite). `future-ii-in-clauses` stays at A2 pending
   the B1 reference description (some course practice puts it at B1 [I]).
5. **Polite *Vi* agreement** for a single woman (masculine plural participle vs singular feminine in
   some speech): which does the grader accept? [I] Accept both, produce the standard *(judgement)*.
6. **`trebati` norm:** reference works differ on personal *trebam* + infinitive; both accepted
   (`trebati-and-epistemic-modals`). Confirm against the Pravopis/IHJJ advice pages.
7. **Counts elsewhere:** `docs/curriculum/README.md` index and the brief `docs/languages/hr.md` still
   say 211 concepts; outside this session's files, to be updated by the resolver or owner.
8. **Pitch accent and TTS:** no native listener exists; two AI checks plus vendor comparison stand
   in. Accent errors in TTS cannot be caught reliably and are an accepted risk.
9. All open judgement calls of the map §6 remain open (spoken-forms policy, neighbour wording,
   orthography reference, Croaticum placements, *č*/*ć* not scored), each with what would settle it;
   no native-speaker check is assumed.
10. **Reference inventory not read:** *Hrvatski B1: opisni okvir referentne razine B1* (Grgić,
    Gulešić Machata, Novak Milić, c. 2012) [I] and Croaticum level contents; until read, all
    placements are [I].
11. **Recognition-only exemption:** the five grammar ids in the recognition-only list need the FE-21 owner exemption
    and an entry in `ConceptTaxonomy.recognitionOnlyIds` (Swift, outside this file).
12. **Category of typing concepts** (`typing-croatian-letters`) and of `high-frequency-spoken-forms`
    (pronunciation today): settle one category for typing concepts across all maps (cs, pl, sk, tr and
    vi use pronunciation, ha grammar); a session-wide owner decision.
13. **Lemma yield of `hr_full.txt`:** how many forms the C2 band (12,000+ lemmas) needs is computed
    when CLASSLA runs.
14. **Seven grammar and register points checked only from memory [I]:** *se je* vs dropped *je*, *si*
    as standard, the possessive dative, *ko*/*šta* status, phone-number grouping, the affinal
    kinship set, the *sela*/*žena* length families. A source read (HG, HJP) would settle each.

## Sources

Read today (9 December 2026):
- FrequencyWords README and LICENSE; Croatian list `content/2018/hr/hr_50k.txt`.
  https://github.com/hermitdave/FrequencyWords ;
  https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md ;
  https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/LICENSE ;
  https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/hr/hr_50k.txt [V; V computed]
- wordfreq README. https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md [V]
- CLASSLA README and LICENSE. https://github.com/clarinsi/classla ;
  https://raw.githubusercontent.com/clarinsi/classla/master/LICENSE ; PyPI
  https://pypi.org/pypi/classla/json [V]
- ParlaSpeech-HR 2.0. http://hdl.handle.net/11356/1914 [V: CC BY-SA 4.0 link]
- UD_Croatian-SET LICENSE.txt.
  https://raw.githubusercontent.com/UniversalDependencies/UD_Croatian-SET/master/LICENSE.txt [V]
- Resolver: `content/2018/hr/hr_full.txt`,
  https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/hr/hr_full.txt
  [V computed]; *Hrvatski pravopis* §8.7 *Zarez*, https://pravopis.hr/pravilo/zarez/60/ [V].
- Tried, not reachable: Leipzig Corpora Collection https://wortschatz.uni-leipzig.de/en/download/Croatian
  (anti-bot page); CLARIN.SI repository search (HTTP 429); `hr_full.txt` (HTTP 429 for the author;
  fetched by the resolver).

Okiri documents [V-doc]:
- `docs/curriculum/hr.md` (the map, revised today), `docs/curriculum/can-do.md`,
  `docs/curriculum/notes/README.md`, `docs/curriculum/README.md`.
- `docs/languages/hr.md` (readiness brief: speech vendors, frequency plan, engine notes).
- `docs/content-sources/by-language/slavic-greek-turkish.md` (Croatian section).
- `docs/vocabulary-frequency-plan.md` §1 (licence reasoning, CC BY-SA clauses).
- `ios/Okiri/Models/ConceptTaxonomy.swift` (ids permanent; re-levelling refreshes stored concepts).

Reference works cited from knowledge [I]: Barić et al., *Hrvatska gramatika*; IHJJ, *Hrvatski
pravopis* (2013); Hrvatski jezični portal; Croaticum course levels; *Zakon o hrvatskom jeziku*
(2024; read 8 Dec 2026 per the map). Lison, P. & Tiedemann, J. (2016), OpenSubtitles2016, LREC.
- Migration, 9 December 2026: `docs/languages/STANDARD.md` (session 7) [V-doc].
