```gate
language: sk
concepts: 229
written_by: session 8 author agent (languages B) 2026-12-09; resolver 2026-12-09; migrated to STANDARD.md §2.2 by the session 8 migration agent 2026-12-09
```

# Slovak (sk): grammar and usage notes

**Status:** author draft, session 8 (languages B), 9 December 2026, revised by the resolver the
same day after two independent AI reviews (`docs/curriculum/reviews/sk.md`), and **migrated the
same day to the shared standard** (`docs/languages/STANDARD.md` §2.2). AI-drafted only: no native
speaker or Slovak linguist has reviewed it, and none is assumed or promised.

**What the migration changed.** The interim blocks (`notes/README.md`) are now one entry per
concept with the five standard fields, in map order under `## A1` … `## C2`. Grammar fields map
one to one (Form; Meaning and use → Use; Typical errors → Pitfalls; Teach and test → Teach and
prove). Vocabulary: Scope, Frequency band and Each entry carries → Form. Pronunciation: Contrast
and Families → Form, Scoring → Teach and prove. Phrasing and register: Frame by label → Form,
Situation and Register boundary → Use. **Added at the migration, not seen by the reviewers**
(logged in `reviews/sk.md`, "Post-review changes (migration)"): the Use line of every vocabulary
and pronunciation entry, the Pitfalls line of every vocabulary (except `telling-the-time`),
pronunciation, phrasing and register entry, every Sources line (built from the map's Source column,
with tags), and the entry for the new concept `vediet-and-poznat`. The completeness table moved into
the map (`## Completeness checklist`), the pronunciation section to
`docs/curriculum/phonology/sk.md`, and the frequency plan to `docs/curriculum/frequency/sk.md`. The
interim open questions are now `owner` rows of the review file's disagreement log and the map's
judgement calls 10–19.

**Variety taught:** Standard Slovak (*spisovná slovenčina*) in its real spoken form, to the norm of
the Ľudovít Štúr Institute of Linguistics (JÚĽŠ SAV); accepted spoken variants (*l* for *ľ*, *e* for
*ä*) are not marked wrong in speech; Czech is recognised from B1 and never taught as Slovak [V-doc:
`docs/curriculum/sk.md`, "Variety and orthography"].

**What was verified today (9 December 2026).**
- The map `docs/curriculum/sk.md` after this session's revisions (author, then resolver): 228 concepts (205 counted for
  level-up; 229 and 206 after the migration), `validate.py` OK; all 103 shared ids of `can-do.md` §2 present [V computed: `python3
  docs/curriculum/validate.py docs/curriculum/sk.md`, and an id-by-id check against `can-do.md` §2].
- FrequencyWords: the repository `README.md` ("MIT License for code. CC-by-sa-4.0 for content.") and
  `LICENSE` (MIT), and the file `content/2018/sk/sk_full.txt`, downloaded and counted [V; V computed]; README quote re-read [V FrequencyWords README, raw.githubusercontent.com, read 2026-12-09].
- The Slovak National Corpus (SNK) frequency-list page and the spoken-corpus page: the lists are
  openly downloadable, but **no licence or terms of use are stated** on the list page; the
  downloaded spoken lemma list `s-hovor-6.0-lemma_frequency.txt` has no licence header [V; V
  computed]. The corpora page states that use for research purposes is free and that search access follows registration [V SNK corpora page, korpus.sk, read 2026-12-09].
- UD_Slovak-SNK `LICENSE.txt` (CC BY-SA 4.0; the treebank page confirms the licence [V UD_Slovak-SNK page, universaldependencies.org, read 2026-12-09]) and Stanza 1.15.1 on PyPI (Apache License 2.0 [V Stanza PyPI JSON, pypi.org, read 2026-12-09]).
- wordfreq README: Slovak is supported from three sources, data under CC BY-SA 4.0, and the data is
  "unlikely to be updated again" [V wordfreq README, raw.githubusercontent.com, read 2026-12-09].
- The CC BY-SA 4.0 legal code, §3(b) ShareAlike [V CC BY-SA 4.0 legal code, creativecommons.org, read 2026-12-09].
- The Leipzig Corpora Collection Slovak download page could **not** be read: it returned an
  anti-bot ("Making sure you're not a bot!") page to the script. Leipzig is not cleared here.

**Evidence tags.** [V] opened today at a URL named in this file or its sister files; [V computed]
computed today from a named file; [V-doc] from another Okiri document (named); [I] my own
knowledge, unchecked; *(judgement)* a placement or policy choice. **Every Slovak form in this file
is a label** (morpheme, ending, particle, function word or single citation form) and is [I] unless
tagged: there are no example sentences (`can-do.md` §3). Every entry's Sources line repeats this.

---

## How entries are proven

**Evidence convention** (added on review, B2; applies to every block) [V-doc:
`ios/Okiri/Services/MasteryRule.swift`, `missingProof`]. The engine counts three kinds of evidence:
**recognition**, **recall** and, for grammar and phrasing, one **productive use**, on at least
`Tuning.masteryProofMinDays` distinct days; a recognition-only concept (`productive == false`, map
header list) needs recognition on those days only. The short words in the "Mastery" lines map onto
it as follows:
- **Recognition** = a multiple-choice or true/false item, a sort or tile choice, or a feed card that
  asks what a tapped form means or does in a real clip (lesson path and feed path both count).
- **Recall** = a fill-blank or translation item typed by the learner on a form or word not shown on
  the same screen (an unseen noun, verb or frame slot).
- **One productive use** = a typed or spoken reply in a scene or Text task in which the target form
  or frame appears, correct, and is credited by the scene's grader (scene target for A1–B1, the AI
  rubric for B2–C2). "Production", "uses", "in role-play", "in writing" in a block mean this.
- **Pronunciation** concepts are proven by discrimination and choice items (recognition) and
  transcript-checked recall; Say it and read-aloud give feedback and prove nothing on their own;
  they never count for level-up (D8).
- **Vocabulary** blocks: recognition in a clip or card, then typed recall in context; themed sets
  are mastered per lemma through spaced recall, and the concept on the share of its pinned lemmas
  recalled. Every vocabulary entry at every level carries the base fields lemma, gender and
  animacy for nouns, aspect partner for verbs and long-vowel marking (B5); a block's "Each entry
  carries" line lists only what it adds.
- **Percentages** in a block are content-QA targets, never the mastery threshold.

**Native-language contrasts.** The map's "Contrast notes per native language" (§5) are keyed to
the same ids and apply to the entries below even where an entry names no native language
(en, es, zh-Hans, hi, pt-BR, fr).

---

## A1

### `noun-gender-and-animacy`
- **Form:** masculine mostly in a consonant; feminine mostly in *-a*, some in a soft consonant (*-osť*, *-eň*); neuter in *-o*, *-e*, *-ie*, *-a* (*-a* after a soft stem, *dievča* type); masculine split into animate (people, animals) and inanimate.
- **Use:** gender drives every adjective, pronoun and past-tense ending; animacy changes the accusative singular and the nominative plural.
- **Pitfalls:** en, zh-Hans, hi-less-so: no gender intuition; es, pt-BR, fr: transfer the gender of the cognate (wrong for many words); everyone treats *-a* masculines (*hrdina*, *kolega*) as feminine.
- **Teach and prove:** every noun arrives with a gender colour and an animacy tag; sort-by-ending recognition first, then agreement in pairs with *ten*, *tá*, *to*. Mastery: correct agreement on unseen nouns in tiles and typed answers.
- **Sources:** MSJ [I]; Pauliny [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `no-articles`
- **Form:** none; definiteness through context, word order and *ten*, *tá*, *to*; *jeden* only for "a certain".
- **Use:** new information goes late in the clause, known information early (`word-order-and-emphasis`).
- **Pitfalls:** en, es, pt-BR, fr: inserting *ten* everywhere as "the" or *jeden* as "a"; zh-Hans and hi learners transfer well.
- **Teach and prove:** one short explanation, then items where an inserted demonstrative is flagged as unnatural, not wrong. Mastery: no spurious *ten* or *jeden* across production items.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `personal-pronouns-and-drop`
- **Form:** *ja, ty, on, ona, ono, my, vy, oni, ony*; *oni* for groups with a man, *ony* for all other groups.
- **Use:** the verb ending carries person; an overt pronoun signals contrast or emphasis.
- **Pitfalls:** en, fr, zh-Hans: overusing pronouns (grammatical but heavy); everyone: *oni* against *ony*.
- **Teach and prove:** recognition of the person from the ending alone; production with pronoun omitted by default. Mastery: dropped pronouns in neutral answers, kept only for contrast.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `byt-present`
- **Form:** *som, si, je, sme, ste, sú*; negative *nie som, nie si, nie je, nie sme, nie ste, nie sú*, written as two words.
- **Use:** identity, origin, job, location, state; *som* and *si* are also the past auxiliary later.
- **Pitfalls:** es, pt-BR: looking for a second "be"; everyone: writing *nieje*; zh-Hans: omitting the copula before adjectives.
- **Teach and prove:** paradigm in tiles, then the negative as a separate card. Mastery: correct forms in typed and spoken answers, including the separated negative.
- **Sources:** MSJ [I]; PSP [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `present-conjugation-types`
- **Form:** first-person endings *-ám, -ím, -em, -iem*, shortened to *-am, -im* after a long stem syllable (rhythmic law); third plural *-ajú, -ia, -ú/-u, -ejú, -ujú* (*-ia* is a listed exception to the rhythmic law) [I]; the stem is learnt from the first person singular. Frequent irregular presents as chunks: *som* (`byt-present`), *idem*, *jem*, *viem*, *chcem* [I].
- **Use:** covers present and, with perfective verbs, future meaning (`future-and-perfective`).
- **Pitfalls:** guessing the class from the infinitive; long *-ám*/*-ím* kept after a long stem syllable (rhythmic law); *viem* and *idem* regularised from the infinitive; es and pt-BR learners mix up the plural endings.
- **Teach and prove:** learn each verb as infinitive + first person + third plural; the four irregulars as chunks before the patterns; pattern-sort drills (recognition), then fill-blank on unseen verbs of a known type (recall) and a scene reply (productive). Mastery: correct endings on frequent verbs of all four types and the four irregulars.
- **Sources:** MSJ [I]; Slovake.eu A1 [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `mat-and-nemat`
- **Form:** *mám, máš, má, máme, máte, majú*; negative with *ne-* attached (*nemám*).
- **Use:** possession, age (with *rokov*), and the shop question with *máte*; "there is none" through *nie je* or *nemáme* plus genitive in chunks.
- **Pitfalls:** en: using *byť* for age; everyone: accusative missing after *mám*.
- **Teach and prove:** chunk the shop and age frames, then vary the object. Mastery: asks and answers about having in a transaction task.
- **Sources:** MSJ [I]; spoken-usage note [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `negation-ne`
- **Form:** *ne-* written together with the verb; *nie* before non-verbs and in *nie je*; negative concord with *nikto, nič, nikdy, nikde*.
- **Use:** double negation is obligatory, not emphatic.
- **Pitfalls:** en: one negative only; everyone: writing *ne* apart from the verb.
- **Teach and prove:** spelling card for joined *ne-*; concord in tile builds. Mastery: correct spelling and concord in typed answers.
- **Sources:** PSP [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `yes-no-questions`
- **Form:** statement word order with rising intonation; answers *áno*, *hej*, *nie*, and the very frequent *no*.
- **Use:** *hej* and *no* are colloquial yes; *áno* is neutral and written.
- **Pitfalls:** en and fr: inverting or adding a question word; everyone: hearing *no* as English "no".
- **Teach and prove:** audio-first recognition of rise against fall; *no* as a dedicated listening item. Mastery: understands spoken yes-forms; asks with intonation alone.
- **Sources:** MSJ [I]; spoken-usage note [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `question-words`
- **Form:** *čo, kto, kde, kam, odkiaľ, kedy, ako, koľko, prečo, aký, ktorý*.
- **Use:** *kde* for where (place), *kam* for where to, *odkiaľ* for where from; *aký* asks about quality, *ktorý* about choice.
- **Pitfalls:** everyone: *kde* for direction; es and pt-BR: *aký* against *ktorý*.
- **Teach and prove:** match question word to answer type; listening items with *kam*. Mastery: chooses *kde* or *kam* correctly with motion verbs.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `clitic-second-position`
- **Form:** *sa, si, som, si, sme, ste, by, mi, ti, mu, ho, ma, ťa* after the first stressed word or phrase.
- **Use:** governs the shape of almost every past, reflexive and conditional clause.
- **Pitfalls:** es, pt-BR, fr: placing the short word before the verb by habit; everyone: starting a clause with *sa*.
- **Teach and prove:** fixed frames first (name, liking), then tile-ordering with a slot marker. Mastery: correct position in tile builds and typed answers with a fronted element.
- **Sources:** MSJ [I]; placement *(judgement)*; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `accusative-singular`
- **Form:** feminine *-a* to *-u*, soft feminine unchanged; inanimate masculine and neuter unchanged; animate masculine *-a*, with a mobile vowel dropping in frequent nouns (the *pes/psa*, *otec/otca* type, `stem-alternations-and-mobile-vowels`).
- **Use:** direct objects and many prepositions of direction (`motion-to-places`).
- **Pitfalls:** everyone: an animate masculine object left without *-a*; keeping the mobile vowel (the *pesa* type); zh-Hans and en: no ending at all.
- **Teach and prove:** visible ending first (feminine), then the animate masculine contrast; a few mobile-vowel nouns (dog, father, a frequent name type) pinned as chunks at A1, the rule at A2. Mastery: correct object form on unseen nouns without a mobile vowel, plus the pinned chunks.
- **Sources:** MSJ [I]; Slovake.eu A1 [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `locative-place`
- **Form:** *v* or *na* plus locative endings (*-e, -i, -u*); fixed *na* places (post office, station, market, square).
- **Use:** where something is; the commonest prepositional case in the first weeks.
- **Pitfalls:** en, es, fr: one preposition for all places; everyone: wrong locative ending choice.
- **Teach and prove:** chunked place cards (*v meste*, *na pošte* as labels), then rule. Mastery: correct preposition and ending on taught places.
- **Sources:** MSJ [I]; chunk-first *(judgement)*; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `motion-to-places`
- **Form:** *do* plus genitive (towns, buildings); *na* plus accusative (events, open places, *na* places); *k* or *ku* plus dative (people).
- **Use:** pairs with `locative-place`: *v* place ↔ *do* goal; *na* place ↔ *na* goal.
- **Pitfalls:** everyone: *v* plus locative after motion verbs.
- **Teach and prove:** paired cards (where / where to) with the same noun. Mastery: correct goal form after *ísť* in mixed items.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `genitive-in-chunks`
- **Form:** genitive singular after quantities and after *do, z, od, bez, u*.
- **Use:** prices, portions and "at someone's place" from week one.
- **Pitfalls:** using the nominative after a quantity; *u* read as "at" with a locative.
- **Teach and prove:** chunks first, no paradigm; recognition before production. Mastery: produces taught chunks; full case in `genitive-case`.
- **Sources:** MSJ [I]; chunk-first *(judgement)*; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `instrumental-with`
- **Form:** *s* or *so* plus instrumental (*-om, -ou*); bare instrumental for transport.
- **Use:** company and means of transport.
- **Pitfalls:** using *s* for transport; *s* against *so* before clusters.
- **Teach and prove:** two chunk families (with whom; by what). Mastery: correct ending on taught nouns.
- **Sources:** MSJ [I]; PSP (s and so) [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `adjective-agreement`
- **Form:** hard *-ý, -á, -é*, soft *-í, -ia, -ie*; short *-y, -a, -e* after a long syllable (rhythmic law). The type follows the stem's last consonant: hard *d, t, n, l, g, h, ch, k* take *y*; soft consonants take *i*; ambivalent *b, m, p, r, s, v, z* take the adjective's own type (review A1) [I].
- **Use:** adjective before the noun, agreeing in gender, number and case.
- **Pitfalls:** es, pt-BR, fr: adjective after the noun; everyone: long ending after a long stem; *-í* written after a hard stem.
- **Teach and prove:** agreement tiles with gender colours; hard/soft stem sort; rhythmic-law spotting. Mastery: correct nominative and accusative agreement in a typed reply.
- **Sources:** MSJ [I]; PSP (rhythmic law) [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `possessives`
- **Form:** *môj, tvoj, náš, váš* inflect like adjectives; *jeho, jej, ich* never change.
- **Use:** possession; with family words from day one.
- **Pitfalls:** es, fr: making *jeho* agree with the possessed noun; en: *jej* against *jeho* by the possessor.
- **Teach and prove:** contrast cards (changing against fixed). Mastery: correct forms with family nouns.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `demonstratives`
- **Form:** *ten, tá, to*; *tento, táto, toto*; *tamten*; the frame *to je*.
- **Use:** pointing, and the closest thing Slovak has to "the".
- **Pitfalls:** *to je* made to agree (it does not); overuse as an article.
- **Teach and prove:** pointing tasks with pictures. Mastery: agreement in noun phrases; invariable *to je*.
- **Sources:** MSJ [I]; spoken-usage note [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `modals-and-infinitive`
- **Form:** *chcieť, môcť, musieť, smieť, vedieť* plus infinitive in *-ť*.
- **Use:** *vedieť* for skill, *môcť* for possibility and permission, *smieť* for permission (formal).
- **Pitfalls:** en, fr: *môcť* for learnt skills; es: *vedieť* against *poznať*.
- **Teach and prove:** skill/possibility sorting; transaction frames. Mastery: correct modal choice in context items.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `liking-mat-rad-pacit-sa`
- **Form:** *mám rád* (male speaker) and *mám rada* (female speaker); *páči sa mi*; *chutí mi*.
- **Use:** *mať rád* for lasting liking, *páčiť sa* for what pleases now, *chutiť* for taste.
- **Pitfalls:** en: subject and object reversed with *páčiť sa*; everyone: *rád* not agreeing with the speaker.
- **Teach and prove:** three frames as chunks, then the thing liked varies. Mastery: picks the right frame for food, people and things.
- **Sources:** MSJ [I]; spoken-usage note [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `reflexive-sa-si`
- **Form:** *sa* (accusative) and *si* (dative) as second-position words with fixed verbs.
- **Use:** many everyday verbs are lexically reflexive; *si* adds "for oneself".
- **Pitfalls:** clause-initial *sa*; omitting *sa*; *sa* against *si*.
- **Teach and prove:** learn the verb with its *sa* or *si*; placement drills. Mastery: correct reflexive in daily-routine items.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `past-tense-l-participle`
- **Form:** *-l, -la, -lo, -li*; auxiliary *som, si, sme, ste* in first and second person; none in third person.
- **Use:** the one past tense for all stories.
- **Pitfalls:** adding *je* in the third person; participle not agreeing with a female speaker.
- **Teach and prove:** speaker-gender toggle in the app; frequent verbs first. Mastery: correct agreement and auxiliary in production.
- **Sources:** MSJ [I]; frequency-first *(judgement)*; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `future-and-perfective`
- **Form:** *budem, budeš, bude, budeme, budete, budú*; *budem* plus imperfective infinitive; perfective present for future.
- **Use:** *byť* itself has its own future; motion verbs often use *pôjdem* type forms [I].
- **Pitfalls:** *budem* with a perfective verb; reading perfective present as present.
- **Teach and prove:** A1 uses a pinned, reviewed set of about ten frequent perfective verbs taught as chunks (the buy, do, see, call, come type), with *budem* + imperfective; mastery is scored only on that set, and open aspect choice is first graded in `verbal-aspect-pairs` (A2) (review B10). Mastery: talks about tomorrow with both patterns, on the pinned set.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `imperative-basic`
- **Form:** singular and plural (*-0/-i* and *-te*) of frequent verbs; *nech sa páči* as a fixed offer.
- **Use:** commands, instructions, offers.
- **Pitfalls:** using the infinitive as a command; missing *-te* when addressing *vy*.
- **Teach and prove:** recognition from instructions; production of a handful. Mastery: understands classroom and service imperatives.
- **Sources:** MSJ [I]; spoken-usage note [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `conjunctions-a-ale-alebo`
- **Form:** *a*, *ale*, *alebo*; *aj* for also.
- **Use:** joining words and clauses.
- **Pitfalls:** comma before *a* (not needed in simple joining).
- **Teach and prove:** joining tiles. Mastery: correct choice in writing tasks.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `everyday-vocab`
- **Form:** the top spoken lemmas not taught by a themed set; target about 300 within the A1 ~1,000. Frequency band: ranks 1–1,000 of the frequency list (`docs/curriculum/frequency/sk.md`); function words pinned by hand. Entry data: lemma, gender and animacy for nouns, aspect partner for verbs, long-vowel marking, any frequent spoken form.
- **Use:** naming people, things and everyday actions in the first conversations and clips; the core of every A1 scene.
- **Pitfalls:** gender guessed from the meaning rather than the ending; masculine nouns in *-a* (*hrdina* type) treated as feminine; Czech forms from mixed subtitles taken as Slovak.
- **Teach and prove:** tap-to-learn in clips and spaced recall. Mastery: recognition in audio and recall in typing.
- **Sources:** frequency plan [V-doc: `docs/curriculum/frequency/sk.md`]; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `numbers-time`
- **Form:** 0–1,000, euro and cent, the 24-hour clock as read in timetables, phone numbers in pairs; conversational clock time is `telling-the-time`. Frequency band: pinned; numbers are hand-listed, not ranked. Entry data: long vowels (*dvanásť*), the *-násť* and *-desiat* families.
- **Use:** prices, phone numbers, timetables and quantities in shops, stations and appointments.
- **Pitfalls:** long vowels dropped in typing; the teens in *-násť* and the tens in *-desiat* confused by ear; the timetable form used where conversation counts forward (`telling-the-time`).
- **Teach and prove:** listening first (prices, times), then typing. Mastery: correct numbers from audio at natural speed (recognition), then typed (recall).
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; currency [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `numbers-and-noun-forms`
- **Form:** *jeden/jedna/jedno*, *dva/dve*, two-to-four plus nominative plural, five and up plus genitive plural, in price chunks. Frequency band: pinned chunks. Entry data: noun gender and the three forms (one, two-to-four, five).
- **Use:** paying, ordering, giving ages and counting things in every shop and café scene.
- **Pitfalls:** the nominative plural kept after five (the genitive plural is needed); *dva* against *dve* by gender; en, zh-Hans, hi: one noun form kept whatever the number.
- **Teach and prove:** price and age chunks; the full rule waits for `numerals-and-case`. Mastery: correct euro forms.
- **Sources:** MSJ [I]; chunk-first *(judgement)*; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `telling-the-time`
- **Form:** *hodina*, *hodiny*, *hodín* after one, two to four, five and up, with *je* or *sú*; *o* + locative of the feminine ordinal for "at"; *pol* + genitive ordinal of the **next** hour, *štvrť na*, *trištvrte na* (counted forward); the 24-hour form of timetables beside it; asking with *koľko* (added on review, A3) [I]. Frequency band: pinned chunks for the hours 1–12 and the half and quarter frames. Entry data: the feminine ordinal in the locative and genitive (*piatej* type), the counted-noun form of *hodina*.
- **Use:** asking and telling the time, arranging when to meet, catching times in announcements.
- **Pitfalls:** en, es, fr, pt-BR: reading *pol* + next hour as half past the next hour (an hour late); *o* + accusative (in) for clock time; *hodiny* after five.
- **Teach and prove:** clock-face recognition with audio first; then typed recall of the time from a clock; a scene reply arranging a meeting time (productive). Mastery: correct clock time from audio and in a typed reply, including the forward-counted halves.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; MSJ [I]; added on review (A3); map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line added at the migration [I]

### `family-vocab`
- **Form:** ~30 words incl. partners and in-laws basics; colloquial *mama, mamka, oco, ocino*. Frequency band: mostly top 2,000; pinned. Entry data: gender, animacy, colloquial forms and their address forms (*mami*, *oci*).
- **Use:** talking about one's family, introductions, photos and family events.
- **Pitfalls:** colloquial *mamka*, *oco* in formal writing; the address forms *mami*, *oci* used as subjects; in-law words mapped one to one from the native language.
- **Teach and prove:** family tree tasks. Mastery: describes own family.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; spoken-usage note [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `food-drink-vocab`
- **Form:** ~60 words; menus and shop signs; everyday dishes by name. Frequency band: mixed; dish names pinned as culture items. Entry data: gender, countability, the genitive used after quantities.
- **Use:** ordering in cafés and restaurants, reading menus and shop signs, shopping lists and meals at home.
- **Pitfalls:** accusative against genitive after quantities; mass nouns counted like countable ones; dish names translated word for word.
- **Teach and prove:** menu reading, ordering. Mastery: reads a simple menu and orders.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `home-vocab`
- **Form:** ~40 rooms, furniture and objects. Frequency band: top 3,000 mostly. Entry data: gender, the *v*/*na* preposition it takes.
- **Use:** describing one's flat or house, finding things, renting and visiting.
- **Pitfalls:** the wrong preposition of the *v*/*na* pair for a room or part of the home (learnt per word); gender of loan nouns guessed.
- **Teach and prove:** picture labelling, locative tasks. Mastery: describes where things are.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `colors-vocab`
- **Form:** ~12 colour adjectives. Frequency band: top 3,000. Entry data: hard or soft type and the short form after a long syllable.
- **Use:** describing clothes, objects and people; shopping.
- **Pitfalls:** the long ending kept after a long syllable (*biely*, *čierny* take the short ending); the colour left without agreement; the ~12 core colour words are hard-type adjectives, so a soft-type error is not a typical colour pitfall [I; corrected in the post-migration check, reviewer C].
- **Teach and prove:** agreement with clothing and objects. Mastery: correct agreement.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `body-vocab`
- **Form:** ~30 parts; the irregular plurals *oči* and *uši* (eye, ear); hand has the regular plural [I]. Frequency band: top 3,000. Entry data: gender and any irregular plural.
- **Use:** describing people, saying what hurts, the doctor (with `health-vocab`).
- **Pitfalls:** *oči* and *uši* given regular plurals; the Czech plural for hands carried into Slovak; a possessive added where Slovak names the person with a dative or nothing.
- **Teach and prove:** pictures, then `health-vocab` frames. Mastery: names parts (recall) and the two irregular plurals.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `clothing-vocab`
- **Form:** ~30 items, sizes. Frequency band: top 5,000. Entry data: gender; plural-only nouns (trousers) flagged.
- **Use:** shopping for clothes, sizes, describing what someone wears, packing.
- **Pitfalls:** plural-only nouns (trousers type) given singular agreement; one verb used for putting on every item.
- **Teach and prove:** shopping scenes. Mastery: asks for an item in a size and colour.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `weather-vocab`
- **Form:** ~20 words and impersonal frames (*prší*, *sneží*, *je teplo*). Frequency band: top 3,000. Entry data: whether it is an impersonal verb or adverb-plus-*je*.
- **Use:** small talk, forecasts and planning outings.
- **Pitfalls:** a subject pronoun added to impersonal weather verbs; the adjective used where *je* plus an adverb is needed.
- **Teach and prove:** forecast listening. Mastery: understands a simple forecast.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `places-town-vocab`
- **Form:** ~40 shops, services, stations as on signs. Frequency band: top 3,000; signs pinned. Entry data: gender and *v* or *na* in both location and direction.
- **Use:** finding one's way, reading signs, saying where one is and where one is going.
- **Pitfalls:** *v* against *na* for a place (*na* for the post office and the station, learnt per word); the location form used for direction.
- **Teach and prove:** sign reading and directions. Mastery: names and locates places.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `directions-vocab`
- **Form:** *vľavo, vpravo, rovno*, *hore, dole*, position words. Frequency band: top 2,000. Entry data: location against direction form (*vľavo* and *doľava*).
- **Use:** asking for and following directions on foot, by car and on public transport.
- **Pitfalls:** the location form (*vľavo*) used for direction (*doľava*) and the reverse.
- **Teach and prove:** map tasks from audio. Mastery: follows spoken directions.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `jobs-vocab`
- **Form:** ~30 jobs with feminine forms in *-ka* and *-ička* (*-ová* is a surname suffix, not a job suffix). Frequency band: top 5,000. Entry data: masculine and feminine pair, animacy.
- **Use:** saying what one does, introductions, forms and work talk.
- **Pitfalls:** the masculine form used for a woman; *-ová* taken for a job suffix; animacy of masculine job nouns forgotten in the accusative and plural.
- **Teach and prove:** introductions with job. Mastery: gives own job with the right gender form.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `days-months-seasons`
- **Form:** days, months, seasons; *v* with days (*v pondelok*); dates with ordinal and full stop. Frequency band: pinned. Entry data: lower-case spelling, the form after *v*.
- **Use:** dates, appointments, birthdays, opening hours and plans.
- **Pitfalls:** en: capital letters on days and months; *v* with the accusative left off before days; the full stop after an ordinal written in figures left out.
- **Teach and prove:** calendar tasks. Mastery: says and writes dates.
- **Sources:** PSP [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `common-adjectives`
- **Form:** ~80 most frequent adjectives. Frequency band: ranks 1–1,000 adjectives. Entry data: hard/soft type, irregular comparative where it exists.
- **Use:** describing people, things and places in every early scene.
- **Pitfalls:** hard against soft type; the long ending kept after a long syllable; agreement with the noun's gender skipped.
- **Teach and prove:** opposites, agreement drills. Mastery: describes people and things.
- **Sources:** frequency plan [V-doc: `docs/curriculum/frequency/sk.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `common-verbs`
- **Form:** ~100 most frequent verbs. Frequency band: ranks 1–1,000 verbs. Entry data: first person, third plural, l-participle, aspect partner, *sa* or *si*.
- **Use:** everyday actions in every scene; the verbs that frame most A1 sentences.
- **Pitfalls:** the present type guessed from the infinitive; the aspect partner treated as a synonym; *sa* or *si* left off.
- **Teach and prove:** verb cards with three forms. Mastery: present and past forms in production.
- **Sources:** frequency plan [V-doc: `docs/curriculum/frequency/sk.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `letters-and-diacritics`
- **Form:** acute (*dĺžeň*) marks length; the *mäkčeň* marks softness or the hushing sounds and is printed as an apostrophe-like stroke on *ď, ť, ľ* and *Ľ* (not an apostrophe); *ä* has the *dve bodky* and *ô* the *vokáň*. Minimal-pair families: plain against acute vowel; plain against háček consonant (*s/š, c/č, z/ž, d/ď*).
- **Use:** reading and writing any Slovak word from the first lesson; a mark changes the sound and often the word.
- **Pitfalls:** en, zh-Hans: marks ignored as decoration; the stroke on *ď, ť, ľ* written as an apostrophe; *ä* read as *a* and *ô* as *o*.
- **Teach and prove:** letter cards with audio; dictation of single words. Mastery: reads and writes all diacritic letters. Scoring: transcript-only today: a word with a wrong diacritic that changes the word is wrong; otherwise feedback. Full target, errors and scoring: `docs/curriculum/phonology/sk.md`.
- **Sources:** PSP [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use and Pitfalls lines added at the migration [I], Pitfalls drawn from the hard-contrast table (`docs/curriculum/phonology/sk.md`, Concept notes) [I]

### `vowel-length`
- **Form:** short against long *a, e, i/y, o, u* and long syllabic *ŕ, ĺ*; independent of stress. Minimal-pair families: pairs that differ only in length, taken from a reviewed list (case endings, noun against adjective forms); never invented pairs.
- **Use:** length separates words and endings; hearing and reading case endings depends on it.
- **Pitfalls:** en: stressed vowels lengthened and unstressed ones shortened; es, pt-BR, fr: length ignored; zh-Hans: length heard as tone.
- **Teach and prove:** clap-length listening, then minimal-pair choice. Mastery: hears length in endings. Scoring: transcript-only where length changes the word; duration scoring later (MMS). Full target, errors and scoring: `docs/curriculum/phonology/sk.md`.
- **Sources:** HH 2010 [V HH 2010 JIPA Slovak, cambridge.org, read 2026-12-09: five short and five long vowels, length written with the acute, Eastern dialects without phonemic quantity]; PSP [I]; Kráľ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use and Pitfalls lines added at the migration [I], Pitfalls drawn from the hard-contrast table (`docs/curriculum/phonology/sk.md`, Concept notes) [I]

### `rhythmic-law`
- **Form:** no two long syllables in a row inside a word; endings shorten after a long syllable; listed exceptions (third plural *-ia*, some *-iu* forms, some nouns) [I]. Minimal-pair families: adjective endings after long stems; verb first person *-am*/*-im* after a long syllable; *-ia* as an exception.
- **Use:** choosing the short ending after a long syllable in writing and in careful speech.
- **Pitfalls:** the long ending kept after a long syllable; the law applied to its exceptions (third plural *-ia*).
- **Teach and prove:** spot-the-long-syllable drills (recognition), typed endings on unseen long-stem words (recall). Mastery: correct short endings in typed answers. Scoring: spelling-based in writing; feedback only in speech. Full target, errors and scoring: `docs/curriculum/phonology/sk.md`.
- **Sources:** HH 2010 [V HH 2010 JIPA Slovak, cambridge.org, read 2026-12-09: the law of rhythmical shortening and the biely/malý contrast; the exception lists are named there but not given]; PSP [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use and Pitfalls lines added at the migration [I], Pitfalls drawn from the hard-contrast table (`docs/curriculum/phonology/sk.md`, Concept notes) [I]

### `soft-consonants`
- **Form:** *ď ť ň ľ* against *d t n l*; *de, te, ne, le, di, ti, ni, li* soft in native words, except a short native list (*ten*, *tento*, *jeden*, *teda*, *vtedy*) and the adjective endings *-é, -ého, -ému*, which are hard, and many loans [I; to verify in Kráľ]. Minimal-pair families: soft against hard before *e* and *i*; native rule against the native exception list and loans.
- **Use:** reading *de, te, ne, le, di, ti, ni, li* in native words and the háček letters from the first lesson.
- **Pitfalls:** en, es, fr: plain *d, t, n* before *e* and *i*; softness applied to the native exception list and to loans; hi: *ť, ď* said as the affricates of *č, dž*.
- **Teach and prove:** reading rule with a native exception list plus loans; the softness reading aid never marks the exceptions (`docs/curriculum/phonology/sk.md`, Sound and spelling). Mastery: chooses soft or hard reading of native words and exceptions (recognition) and reads them with softness (feedback). Scoring: *ď ť ň* scored later by phoneme scorer; *ľ* against *l* never scored (western plain *l* accepted). Full target, errors and scoring: `docs/curriculum/phonology/sk.md`.
- **Sources:** HH 2010 [V HH 2010 JIPA Slovak, cambridge.org, read 2026-12-09: l/ľ contrast neutralised before front vowels, and before all vowels in Western dialects; the native exception list is not in this source]; PSP [I]; Kráľ [I]; spoken-usage note [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use and Pitfalls lines added at the migration [I], Pitfalls drawn from the hard-contrast table (`docs/curriculum/phonology/sk.md`, Concept notes) [I]

### `diphthongs-and-a-umlaut`
- **Form:** *ia, ie, iu, ô* as rising diphthongs; *ä* as open vowel or as *e*. Minimal-pair families: *ie* against *é*; *ô* against *ó*.
- **Use:** reading words with *ia, ie, iu, ô* as one syllable, and *ä* in either accepted way.
- **Pitfalls:** a diphthong split into two syllables; *ô* read as *o*; *ä* read as *a*.
- **Teach and prove:** listening and reading aloud. Mastery: reads diphthongs as one syllable. Scoring: diphthongs with care; *ä* never scored. Full target, errors and scoring: `docs/curriculum/phonology/sk.md`.
- **Sources:** HH 2010 [V HH 2010 JIPA Slovak, cambridge.org, read 2026-12-09: four rising diphthongs ia, ie, iu, ô; ä listed but often merged with e]; PSP [I]; Kráľ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use and Pitfalls lines added at the migration [I], Pitfalls drawn from the hard-contrast table (`docs/curriculum/phonology/sk.md`, Concept notes) [I]

### `syllabic-r-l`
- **Form:** *r* and *l* as syllable nuclei; long *ŕ*, *ĺ*. Minimal-pair families: one-syllable words with no vowel letter.
- **Use:** saying and hearing frequent words with no vowel letter.
- **Pitfalls:** zh-Hans, es, pt-BR, hi: a vowel inserted before or after the *r* or *l*; en: a vowel-like *r*.
- **Teach and prove:** syllable counting and repetition. Mastery: says the words without inserted vowels. Scoring: transcript-only (word identity); later syllable count. Full target, errors and scoring: `docs/curriculum/phonology/sk.md`.
- **Sources:** HH 2010 [V HH 2010 JIPA Slovak, cambridge.org, read 2026-12-09: syllabic r, l and long ŕ, ĺ as nuclei (krk, vlk, mŕtvy, mĺkvy)]; Kráľ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use and Pitfalls lines added at the migration [I], Pitfalls drawn from the hard-contrast table (`docs/curriculum/phonology/sk.md`, Concept notes) [I]

### `first-syllable-stress`
- **Form:** fixed initial stress; a one-syllable preposition takes the stress of the phrase. Minimal-pair families: stress against length (a long vowel need not be stressed).
- **Use:** every word and preposition phrase; it makes speech sound Slovak and keeps word boundaries clear.
- **Pitfalls:** fr: final stress; en, es, pt-BR: the stress of a cognate transferred; a long vowel taken for the stressed one.
- **Teach and prove:** tapping the stressed syllable. Mastery: no final or penultimate stress habit. Scoring: feedback only for now. Full target, errors and scoring: `docs/curriculum/phonology/sk.md`.
- **Sources:** HH 2010 [V HH 2010 JIPA Slovak, cambridge.org, read 2026-12-09: primary stress on the first syllable of the phonological word; prepositions with a vowel attract it]; Kráľ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use and Pitfalls lines added at the migration [I], Pitfalls drawn from the hard-contrast table (`docs/curriculum/phonology/sk.md`, Concept notes) [I]

### `high-frequency-spoken-forms`
- **Form:** written forms against what is heard: *hej*, *no*, *jj*, *čau*, *ahoj*, *vďaka*, reduced *dobre*. Minimal-pair families: yes-words; greeting and thanks forms.
- **Use:** understanding real clips and conversation from day one.
- **Pitfalls:** *no* heard as English no (it often means yes); *hej* and reduced forms missed.
- **Teach and prove:** clip-based listening items. Mastery: understands the forms in real clips. Scoring: recognition only at A1; accepted in speech. Full target, errors and scoring: `docs/curriculum/phonology/sk.md`.
- **Sources:** spoken-usage note [I]; spoken corpus check (`docs/curriculum/frequency/sk.md`) *(judgement)*; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use and Pitfalls lines added at the migration [I], Pitfalls drawn from the hard-contrast table (`docs/curriculum/phonology/sk.md`, Concept notes) [I]

### `alphabet-and-spelling-aloud`
- **Form:** letter names incl. *dlhé á*, *mäkké ď* type naming [I]; *ch* as one letter; symbols *zavináč*, *bodka*. Minimal-pair families: letters with and without marks.
- **Use:** spelling names, emails and addresses on the phone and at counters.
- **Pitfalls:** *ch* spelled as *c* plus *h*; marked letters named without the mark; English letter names.
- **Teach and prove:** spelling names and emails aloud. Mastery: spells own name and email. Scoring: transcript-only. Full target, errors and scoring: `docs/curriculum/phonology/sk.md`.
- **Sources:** PSP [I]; CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use and Pitfalls lines added at the migration [I], Pitfalls drawn from the hard-contrast table (`docs/curriculum/phonology/sk.md`, Concept notes) [I]

### `question-intonation`
- **Form:** rising yes/no question against falling statement on the same words. Minimal-pair families: statement/question pairs by label.
- **Use:** asking yes/no questions with no change of word order.
- **Pitfalls:** en: inversion or an auxiliary expected; zh-Hans: a final particle expected; the rise left out, so the question sounds like a statement.
- **Teach and prove:** listening choice. Mastery: hears and produces the rise. Scoring: feedback only; ASR cannot score pitch. Full target, errors and scoring: `docs/curriculum/phonology/sk.md`.
- **Sources:** Kráľ (prosody) [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use and Pitfalls lines added at the migration [I], Pitfalls drawn from the hard-contrast table (`docs/curriculum/phonology/sk.md`, Concept notes) [I]

### `typing-slovak-diacritics`
- **Form:** typing with marks against without; acute and háček dead keys; long-press on phones; the stroke on *ď, ť, ľ* is the *mäkčeň*, never a typed apostrophe. Minimal-pair families: the 17 marked letters.
- **Use:** typing answers, messages and forms correctly on phone and computer.
- **Pitfalls:** an apostrophe typed for the *mäkčeň*; letters typed without marks; Czech letters (*ř*, *ě*, *ů*) offered by the keyboard accepted.
- **Teach and prove:** an onboarding keyboard tip and a key row in answer fields. Mastery: types marked letters unprompted by A2. Scoring: typed answers without marks get a prompt; accepted only where the mark does not change the word (`docs/languages/sk.md` §1) [V-doc]. Full target, errors and scoring: `docs/curriculum/phonology/sk.md`.
- **Sources:** PSP [I]; input note *(judgement)*; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use and Pitfalls lines added at the migration [I], Pitfalls drawn from the hard-contrast table (`docs/curriculum/phonology/sk.md`, Concept notes) [I]

### `introducing-yourself`
- **Form:** *volám sa* chunk, *som z*, *bývam v*, age with *mám ... rokov*, *hovorím*; women's surnames in *-ová* in the nominative as part of a name (oblique forms later, `names-and-surnames`).
- **Use:** First meetings, class, online profiles. Register: *ty* among young people, *vy* with adults; *Teší ma* as the polite closing [I].
- **Pitfalls:** en, fr: *volám sa* split or the name put first without *sa* in second place; women's surnames given without *-ová*; *ty* with adults.
- **Teach and prove:** guided self-introduction; mastery is a spoken and written introduction.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; Slovake.eu A1 [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `likes-and-dislikes`
- **Form:** the three liking frames; *aj ja*, *ani ja*.
- **Use:** Hobbies, food, music. Register: neutral.
- **Pitfalls:** *mám rád* not agreeing with a woman speaker (*mám rada*); the thing liked as object of *páčiť sa*; *aj ja* against *ani ja* after a negative.
- **Teach and prove:** choose-and-say tasks. Mastery: states and asks about likes.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `everyday-transactions`
- **Form:** *prosím si*, *dám si*, *koľko stojí*, *nech sa páči*, *zaplatím*.
- **Use:** Café, market, shop. Register: *vy* with staff.
- **Pitfalls:** bare commands to staff; the wrong case after *prosím si*; *ty* with staff.
- **Teach and prove:** role-play with the agent. Mastery: completes an order and payment.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; spoken-usage note [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `simple-online-posts`
- **Form:** past participle for what you did; field labels *meno, priezvisko*.
- **Use:** Short posts, reactions, forms. Register: informal online; forms formal.
- **Pitfalls:** the past participle in the wrong gender; form labels typed without diacritics.
- **Teach and prove:** guided post. Mastery: writes a short post.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `relaying-simple-information`
- **Form:** numbers, *v*/*na* place, *o* plus time.
- **Use:** Passing on a time, price or place. Register: neutral.
- **Pitfalls:** clock times as plain numbers; the place in the wrong case after *v* or *na*.
- **Teach and prove:** sign-to-message mediation. Mastery: relays details correctly.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `greetings-politeness`
- **Form:** *dobré ráno, dobrý deň, dobrý večer, dobrú noc, ahoj, čau, dovidenia, ďakujem, prosím, prepáčte*.
- **Use:** Daily greetings and leave-takings. Register: *ahoj* and *čau* only with *ty*; *prosím* also means "pardon?" and "you're welcome".
- **Pitfalls:** *ahoj* or *čau* to strangers; *dobrý deň* used as goodbye; *prosím* not recognised as pardon or you're welcome.
- **Teach and prove:** situation-matching. Mastery: picks the right greeting by relationship and time.
- **Sources:** CEFR can-do layer [V-doc: `docs/curriculum/can-do.md`]; spoken-usage note [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `tykanie-and-vykanie`
- **Form:** *vy* plus plural verb, including the plural participle for one person (*boli ste*); capital *V* in letters.
- **Use:** Choosing *ty* or *vy*. Register: offering *ty* is the older or senior person's move [I].
- **Pitfalls:** *vy* with a singular participle (*boli ste* is needed for one person); *ty* offered by the younger person; a small *v* in letters.
- **Teach and prove:** scenario sorting. Mastery: consistent choice through a dialogue.
- **Sources:** PSP [I]; cultural note [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

## A2

### `past-tense-full`
- **Form:** l-participles of all classes (*niesť* to *niesol*, *môcť* to *mohol*, *ísť* to *išiel*); plural *-li*; auxiliary placement in questions and negatives.
- **Use:** every past narrative; agreement with *vy* in the plural.
- **Pitfalls:** irregular participles regularised; auxiliary dropped in the first person; *sa* and *som* in the wrong order (`clitic-cluster-order`).
- **Teach and prove:** participle cards for the 50 most frequent irregular verbs. Mastery: correct participles in a short spoken story.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `verbal-aspect-pairs`
- **Form:** pairs by prefix (*robiť* and *urobiť*), by suffix (*kupovať* and *kúpiť*) or by different roots (*brať* and *vziať*).
- **Use:** perfective for one completed result; imperfective for process, repetition, habit and the general fact.
- **Pitfalls:** en: mapping aspect to the progressive; es, pt-BR, fr: mapping it to preterite and imperfect (closer but not equal); zh-Hans: overusing perfective for any finished event.
- **Teach and prove:** every verb card shows its partner; situation-choice items (one result, many times). Mastery: correct aspect choice in context, not in isolation.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `aspect-in-tenses`
- **Form:** past of both aspects; future = *budem* + imperfective or perfective present; no *budem* + perfective.
- **Use:** planning and narrating with the right aspect.
- **Pitfalls:** *budem urobiť* type forms; perfective present read as present.
- **Teach and prove:** time-line choice tasks. Mastery: no *budem* + perfective across production.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `genitive-case`
- **Form:** singular and plural genitive incl. the lengthened plural stems (*-í-*, *-ie-*, *-ô-* in the stem) and zero endings.
- **Use:** possession, quantity, absence, after many prepositions, after negation in set phrases.
- **Pitfalls:** zero-ending plurals missed; lengthening forgotten; nominative after *veľa*.
- **Teach and prove:** zero-ending recognition first. Mastery: correct genitive plural on frequent nouns.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `dative-case`
- **Form:** singular *-ovi, -u, -e, -i*; plural *-om, -ám, -iam*; *k/ku*, *proti*, *vďaka*, *kvôli*.
- **Use:** recipients and beneficiaries; dative experiencers.
- **Pitfalls:** using *pre* for every "to"; animate masculine *-ovi* missed.
- **Teach and prove:** giving and telling frames. Mastery: correct recipient forms.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `dative-experiencer`
- **Form:** dative pronoun (*mi, ti, mu, jej, nám*) + *je* + a state word (*zima, teplo, dobre, zle, ľúto, smutno*).
- **Use:** feelings and states without a nominative subject.
- **Pitfalls:** en, es, fr: making "I" the subject with *som*; zh-Hans transfers better.
- **Teach and prove:** chunk first, then vary the person. Mastery: correct frame for states in speech.
- **Sources:** MSJ [I]; spoken-usage note [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `locative-instrumental-full`
- **Form:** all locative and instrumental endings; *o, po, pri* + locative; *medzi, nad, pod, pred, za, s* + instrumental.
- **Use:** talking about, after, along, between, above.
- **Pitfalls:** *o* + accusative for "about"; plural instrumental *-mi* against *-ami*.
- **Teach and prove:** preposition-case cards. Mastery: correct forms after each preposition.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `pronoun-case-forms`
- **Form:** long forms (*mňa, teba, jeho, mne, tebe, jemu*) and short forms (*ma, ťa, ho, mi, ti, mu*); *n-* forms after prepositions (*neho, nej, nich*).
- **Use:** short forms in second place by default; long forms for emphasis, after prepositions and at clause start.
- **Pitfalls:** long forms everywhere; *ho* after a preposition.
- **Teach and prove:** two-column cards (neutral, stressed). Mastery: correct short form placement and *n-* forms.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `plural-and-virile-forms`
- **Form:** plural for men (*-i, -ia, -ovia* on nouns; *-í* on adjectives; *-li* on participles is common to all) against the other plural (*-y, -e, -á* on adjectives); the consonant changes *k* to *c*, *h* to *z*, *ch* to *s* before the men's *-i* (`stem-alternations-and-mobile-vowels`); the men's *-i* against the others' *-y* is also the first *i*/*y* spelling rule learners need.
- **Use:** groups with at least one man take the men's forms.
- **Pitfalls:** men's adjective ending on all plurals; *-ovia* overgeneralised; no consonant change before *-i*; *-y* written for men.
- **Teach and prove:** group pictures with mixed gender; sort tasks; typed plurals of unseen men's nouns with a consonant change. Mastery: correct adjective and noun plural for people, spelled right.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `adjective-declension`
- **Form:** hard and soft adjective endings in six cases; possessive adjectives in *-ov* and *-in*.
- **Use:** every noun phrase in the oblique cases.
- **Pitfalls:** soft endings regularised to hard; rhythmic-law shortening missed.
- **Teach and prove:** endings as one table with colour by case; gap fills. Mastery: correct adjective endings in typed answers.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `comparative-superlative`
- **Form:** *-ší, -ejší*; irregular *lepší, horší, väčší, menší*; *naj-*; *ako* or *než*; equality with *taký ... ako*, *rovnako ... ako*, *rovnaký ako* (re-described today).
- **Use:** comparing things, people and prices.
- **Pitfalls:** *viac* + adjective instead of the synthetic form; *naj-* written apart.
- **Teach and prove:** compare-two-pictures tasks. Mastery: correct forms incl. irregulars and equality.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `numerals-and-case`
- **Form:** one / two-to-four / five-plus rule; *dvaja, traja, štyria* for men; verb agreement after numbers (plural for two-to-four, neuter singular for five-plus in the past).
- **Use:** prices, ages, counts of people.
- **Pitfalls:** plural verb after five-plus; *dva* for men.
- **Teach and prove:** counting people against things. Mastery: correct numeral forms and agreement.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `conditional-polite`
- **Form:** l-participle + *by* + person auxiliary (*by som*, *by si*), *by* in second place.
- **Use:** polite wishes and requests.
- **Pitfalls:** *by* at the clause start; auxiliary omitted.
- **Teach and prove:** request chunks first, then free production. Mastery: polite requests in role-play.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `relative-ktory-co`
- **Form:** *ktorý, ktorá, ktoré* agreeing in gender and number; invariable *čo* in speech.
- **Use:** defining relatives; *čo* is colloquial.
- **Pitfalls:** case of *ktorý* copied from the antecedent; missing comma.
- **Teach and prove:** joining two clauses with tiles. Mastery: nominative and accusative *ktorý* correct.
- **Sources:** MSJ [I]; spoken-usage note [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `subordinators`
- **Form:** *že, lebo, pretože, keď, ak, kým*; comma before each.
- **Use:** reasons, conditions, time, reported content.
- **Pitfalls:** omitting the comma; *keď* against *ak*.
- **Teach and prove:** connector choice tasks. Mastery: correct connector and comma in writing.
- **Sources:** MSJ [I]; PSP (comma) [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `reflexive-svoj`
- **Form:** *svoj, svoja, svoje*, agreeing like *môj*.
- **Use:** possession by the clause subject in any person; *jeho* when the owner is someone else.
- **Pitfalls:** en, es, fr: *môj* or *jeho* where *svoj* is required.
- **Teach and prove:** two-owner picture tasks. Mastery: correct *svoj* against *jeho* in third person.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `imperative-full`
- **Form:** first person plural (*-me*); negative commands mostly imperfective.
- **Use:** suggestions, warnings.
- **Pitfalls:** negative perfective commands where a warning is not meant.
- **Teach and prove:** sign and instruction reading. Mastery: correct aspect in negative commands.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `time-expressions`
- **Form:** *pred* + instrumental (ago), *o* + accusative (in) against *o* + locative ordinal (at, clock time; `telling-the-time`), *za* (within), *od ... do*, *cez*, *počas*; duration in the accusative; frequency words *často, vždy, nikdy, každý deň* (re-described by the author; the *o* contrast added on review, A3).
- **Use:** when, how long, how often.
- **Pitfalls:** *o* against *za*; *pred* + genitive; *o* + accusative for clock time.
- **Teach and prove:** time-line items. Mastery: correct preposition and case.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `prefixed-motion-verbs`
- **Form:** *ísť* and *chodiť*; *prísť, odísť, vojsť, vyjsť, prejsť, zísť* with their present forms (*prídem*, *odídem*).
- **Use:** arriving, leaving, entering, crossing.
- **Pitfalls:** *ísť* for repeated going; irregular present forms regularised.
- **Teach and prove:** route-animation tasks. Mastery: correct prefix for direction.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `noun-declension-patterns`
- **Form:** twelve model nouns: masculine *chlap, hrdina, dub, stroj*; feminine *žena, ulica, dlaň, kosť*; neuter *mesto, srdce, vysvedčenie, dievča* [I].
- **Use:** the reference frame Slovak teaching uses; every new noun is tagged with its model.
- **Pitfalls:** *dlaň* and *kosť* types confused; *dievča* type plural (*-tá* or *-ence*) unknown.
- **Teach and prove:** taught after the cases are met in chunks; one model per session; sort-by-model items. Mastery: correct forms on unseen nouns of a known model.
- **Sources:** MSJ [I]; PSP [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `stem-alternations-and-mobile-vowels`
- **Form:** mobile vowels (*-e-*, *-o-*, *-ie-* appearing or dropping); lengthening in the genitive plural; consonant changes *k* to *c*, *h* to *z*, *ch* to *s* in the plural for men; *k* to *č*, *h* to *ž* in verb stems.
- **Use:** explains forms learners otherwise meet as irregular; already visible in the A1 accusative and genitive chunks.
- **Pitfalls:** keeping the mobile vowel in all forms; no consonant change in men's plurals.
- **Teach and prove:** early in A2, after `accusative-singular` and `genitive-case` (review B3), before `plural-and-virile-forms`; recognition first (link form to dictionary form), production on frequent nouns. Mastery: recovers the lemma from an altered form (recognition) and types the oblique form of a frequent noun (recall).
- **Sources:** MSJ [I]; PSP [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `names-and-surnames`
- **Form:** first names decline as common nouns; women's surnames in *-ová* and adjectival *-ská* decline as adjectives in the oblique cases (the nominative is met earlier in `introducing-yourself` and `titles-and-address`); family plural in *-ovci*.
- **Use:** addressing, introducing, reading news about people; foreign women's names often get *-ová* in the press [I].
- **Pitfalls:** leaving names undeclined; dropping *-ová* or treating it as optional.
- **Teach and prove:** name cards in several cases; reading tasks with news names. Mastery: correct case forms of names in typed answers.
- **Sources:** MSJ [I]; PSP [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `reflexive-pronoun-seba-and-reciprocals`
- **Form:** *seba, sebe, sebou*; short *sa, si*; reciprocal *sa* with *navzájom*, *jeden druhého*.
- **Use:** after prepositions and for emphasis the long form is required.
- **Pitfalls:** personal pronoun instead of reflexive after a preposition; reciprocal meaning missed.
- **Teach and prove:** contrast items (to me against to himself). Mastery: correct long forms after prepositions.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `tag-questions`
- **Form:** final *však?*, *nie?*, *že?*, *či nie?*, colloquial *hej?*; initial *či* in some spoken questions (recognition).
- **Use:** seeking agreement or confirmation.
- **Pitfalls:** en: building an English-style tag with a verb.
- **Teach and prove:** listening items in clips; production of *však?* and *nie?*. Mastery: uses one tag naturally in dialogue.
- **Sources:** MSJ [I]; spoken-usage note [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `should-mal-by-and-treba`
- **Form:** *mal by som*, *mala by si* (should); *treba*, *netreba* + infinitive; *potrebovať*; *dá sa* and *nedá sa*.
- **Use:** advice, need, possibility.
- **Pitfalls:** *musieť* for advice; *treba* given a subject.
- **Teach and prove:** advice role-plays. Mastery: gives advice with *mal by*.
- **Sources:** MSJ [I]; spoken-usage note [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `adverbs-from-adjectives`
- **Form:** *-o, -e, -y* (language adverbs *po slovensky*, *anglicky*); comparatives *lepšie, horšie, viac, menej*; *naj-*.
- **Use:** manner, degree, languages with *po* (*po slovensky*).
- **Pitfalls:** adjective form for the adverb; *slovenský* for "in Slovak".
- **Teach and prove:** paired adjective/adverb cards. Mastery: correct adverb in production.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `quantifiers-and-genitive`
- **Form:** *veľa, málo, trochu, pár, niekoľko, koľko, dosť* + genitive; neuter singular verb in the past.
- **Use:** amounts in shops and descriptions.
- **Pitfalls:** nominative after the quantifier; plural verb.
- **Teach and prove:** shopping and description items. Mastery: correct genitive after quantifiers.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `location-vs-direction`
- **Form:** *na, pod, nad, pred, za, medzi* + accusative (direction) or + locative/instrumental (position); paired with *kam* and *kde*.
- **Use:** putting things somewhere against where they are.
- **Pitfalls:** position case after motion verbs.
- **Teach and prove:** drag-and-drop scenes with a verb of placing against a verb of being. Mastery: correct case choice on mixed items.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `focus-particles`
- **Form:** *aj, ani, len, iba, až, už, ešte, ešte nie, práve, hlavne*.
- **Use:** scope depends on position; *až* means "not until" with time and "as many as" with numbers.
- **Pitfalls:** *už nie* against *ešte nie*; *až* read as "until".
- **Teach and prove:** meaning-choice items from clips. Mastery: correct reading of *až* and *už/ešte* in listening.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `capitals-and-commas`
- **Form:** capital for proper names and nationality nouns (*Slovák*); lower case for adjectives and language names (*slovenský*, *slovenčina*), days and months; comma before every subordinate clause and before *ale*.
- **Use:** basic writing correctness for messages and forms.
- **Pitfalls:** en: capitals on languages and days; everyone: missing comma before *že*.
- **Teach and prove:** proofreading items. Mastery: correct capitals and commas in short writing.
- **Sources:** PSP [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `shopping-money-vocab`
- **Form:** ~60 words: quantities, sizes, payment, receipts, returns. Frequency band: top 3,000 plus pinned shop words. Entry data: gender; the genitive form used after quantities.
- **Use:** buying, paying, returning and complaining about goods, in shops and online.
- **Pitfalls:** the genitive after quantities forgotten; euros and cents with the wrong numeral form.
- **Teach and prove:** shop role-plays, receipt reading. Mastery: completes a purchase and a return.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `travel-transport-vocab`
- **Form:** ~70 words: trains, buses, tickets, accommodation, mountain huts. Frequency band: top 5,000 plus pinned travel words. Entry data: gender; transport in the instrumental.
- **Use:** tickets, timetables, stations, accommodation and trips to the mountains.
- **Pitfalls:** *s* added before the bare instrumental of transport (by bus); *ísť* against *chodiť* (one trip against habit).
- **Teach and prove:** timetable and announcement listening. Mastery: buys a ticket and follows an announcement.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `health-vocab`
- **Form:** ~50 words: symptoms, doctor, pharmacy. Frequency band: top 5,000. Entry data: the dative-experiencer or *bolí ma* frame it uses.
- **Use:** the doctor and the pharmacy, describing symptoms, calling in sick.
- **Pitfalls:** the sufferer as nominative subject instead of the *bolí ma* or dative frame; en: the calque have pain in.
- **Teach and prove:** doctor role-play. Mastery: describes symptoms.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `daily-routine-vocab`
- **Form:** ~40 reflexive and routine verbs with time words. Frequency band: top 3,000. Entry data: *sa* or *si*, aspect partner.
- **Use:** describing a typical day, schedules and habits.
- **Pitfalls:** *sa* or *si* left off or swapped; the perfective used for habits.
- **Teach and prove:** describe-your-day tasks. Mastery: narrates a routine.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `leisure-sports-vocab`
- **Form:** ~50 words: ice hockey, football, hiking, skiing, music. Frequency band: top 5,000 plus culture pins. Entry data: the verb that collocates (*hrať* + accusative, *ísť na*).
- **Use:** hobbies, sport talk (ice hockey and football above all), going out and music.
- **Pitfalls:** games against instruments (*hrať* with the accusative against *hrať na* with the locative) [I]; *ísť na* for events forgotten.
- **Teach and prove:** sports-clip listening. Mastery: talks about free time.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; cultural note [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `describing-people`
- **Form:** ~50 adjectives and nouns for appearance and character. Frequency band: top 5,000. Entry data: hard/soft type; men's plural form.
- **Use:** describing the appearance and character of friends, colleagues and people in clips.
- **Pitfalls:** the men's plural forms of adjectives missed; hard against soft type; character adjectives calqued from the native language.
- **Teach and prove:** describe-a-photo tasks. Mastery: describes a person.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `feelings-vocab`
- **Form:** ~40 emotion words. Frequency band: top 5,000. Entry data: which frame it takes (adjective with *som*, dative experiencer, reflexive verb).
- **Use:** saying how one feels and reacting to news and events.
- **Pitfalls:** a nominative subject where the dative experiencer is needed; the adjective (*smutný*) against the adverb with a dative (*smutno*).
- **Teach and prove:** frame-choice items. Mastery: expresses feelings with the right frame.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `nature-and-animals-vocab`
- **Form:** ~60 words: mountains, forests, caves, rivers, animals. Frequency band: top 8,000; Slovak landscape words pinned. Entry data: animacy for animals.
- **Use:** hiking, weather and travel talk, documentaries and children's media.
- **Pitfalls:** animacy of animal nouns forgotten in the accusative and plural; *v* or *na* with mountains and regions learnt per name.
- **Teach and prove:** picture and clip tasks. Mastery: describes a trip in nature.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `diminutives`
- **Form:** suffixes *-ík, -ček, -ka, -ko, -čko* and doubled forms; pet forms of first names (*Janko*, *Zuzka* type). Frequency band: recognition of frequent diminutives within the top 3,000; productive use of ten or so. Entry data: base word link, tone (tender, ironic, neutral lexicalised).
- **Use:** family talk, children, food, affection and irony in conversation; first names in their pet forms.
- **Pitfalls:** a diminutive read as a different word or as small only; produced to strangers in formal settings; the base word's gender changed.
- **Teach and prove:** link-to-base recognition; tone judgement items. Mastery: recognises diminutives in clips and links them to the base lemma.
- **Sources:** MSJ [I]; spoken-usage note [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `holidays-and-customs-vocab`
- **Form:** ~40 words: Christmas Eve, Easter and its Monday customs, name days (*meniny*), All Saints' Day, state holidays. Frequency band: pinned by can-do, not by rank. Entry data: date, greeting label, cultural note.
- **Use:** greetings at holidays and name days, plans, and the cultural clips of the season.
- **Pitfalls:** the wrong greeting for the occasion; name day (*meniny*) confused with birthday; capitals of feast names against customs [I].
- **Teach and prove:** calendar and greeting tasks around the real date. Mastery: gives the right greeting for an occasion.
- **Sources:** cultural note [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `vediet-and-poznat`
- **Form:** *vedieť* (know a fact; know how, with an infinitive), *poznať* (know a person, place or thing; be acquainted with), *môcť* (be able, be allowed); *vedieť* with a clause (*že*, *kde*, *kto*), *poznať* with a noun in the accusative. Frequency band: pinned; forms of all three are in the top 1,000 of FrequencyWords `sk_full` (*viem* 76, *môžem* 117, *poznám* 532) [V computed, 9 Dec 2026, `docs/curriculum/frequency/sk.md`]. Entry data: base fields plus the frame each verb takes.
- **Use:** every conversation that says what someone knows or can do, and who or what someone knows.
- **Pitfalls:** en (and other one-verb languages): one verb for every know, so *vedieť* for people and places; es, fr, pt-BR already split know (*saber*/*conocer*, *savoir*/*connaître*, *saber*/*conhecer*) and transfer the split well, but may use *môcť* where their *poder*/*pouvoir* covers a skill that Slovak gives to *vedieť*; en: *môcť* for a learnt skill where *vedieť* is used; *poznať* with a clause [I; native-language claim corrected in the post-migration check, reviewer C].
- **Teach and prove:** contrast cards in clips (recognition: choose the verb for a frame), then typed fill-blank with an unseen person, place, fact or skill (recall), and a scene reply that says who one knows and what one can do. Mastery: per the evidence convention; vocabulary needs recognition and recall.
- **Sources:** MSJ [I]; added at the migration for the domain `v-confusable-verbs` [V-doc: `docs/languages/STANDARD.md` §3.3]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; entry written at the migration, not seen by the reviewers [I]

### `vowel-length-contrasts`
- **Form:** long against short in endings where length marks case or number. Minimal-pair families: ending pairs from a reviewed list.
- **Use:** hearing case and number in endings where length is the only clue.
- **Pitfalls:** length ignored in endings, so case and number are misheard; en: length heard as stress.
- **Teach and prove:** listening choice of form. Mastery: identifies case from length. Scoring: transcript-only; duration later. Full target, errors and scoring: `docs/curriculum/phonology/sk.md`.
- **Sources:** Kráľ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use and Pitfalls lines added at the migration [I], Pitfalls drawn from the hard-contrast table (`docs/curriculum/phonology/sk.md`, Concept notes) [I]

### `consonant-clusters-and-voicing`
- **Form:** final devoicing; regressive voicing assimilation; *v* as a short *u*-like glide before consonants and finally; voicing carried across words. Minimal-pair families: written voiced said voiceless; cluster onsets.
- **Use:** saying cluster words and reading written voiced consonants that are said voiceless, and the reverse.
- **Pitfalls:** the written letter said at the end of a word; *v* said as a full English *v* before a consonant; a vowel inserted in clusters.
- **Teach and prove:** listen-and-spell items linked to `spelling-s-z-and-voicing`. Mastery: no epenthetic vowels in clusters. Scoring: feedback only; ASR hides voicing. Full target, errors and scoring: `docs/curriculum/phonology/sk.md`.
- **Sources:** HH 2010 [V HH 2010 JIPA Slovak, cambridge.org, read 2026-12-09: final devoicing, regressive voice assimilation, the allophones of v]; Kráľ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use and Pitfalls lines added at the migration [I], Pitfalls drawn from the hard-contrast table (`docs/curriculum/phonology/sk.md`, Concept notes) [I]

### `dz-dz-and-ch`
- **Form:** *dz*, *dž* as single sounds; *ch* as velar fricative and one letter after *h* in the alphabet. Minimal-pair families: *ch* against *h* and *k*.
- **Use:** reading and alphabetising words with *dz*, *dž* and *ch*.
- **Pitfalls:** *dz* read as *d* plus *z*; *ch* read as English *ch* or as *k*; es: *ch* read as Spanish *ch*.
- **Teach and prove:** reading and dictionary-order items. Mastery: correct *ch* and dictionary lookup. Scoring: *ch* scorable; *dz*, *dž* with care. Full target, errors and scoring: `docs/curriculum/phonology/sk.md`.
- **Sources:** HH 2010 [V HH 2010 JIPA Slovak, cambridge.org, read 2026-12-09: dz and dž as affricates, ch as velar x; the alphabetical order of ch is not in this source]; PSP [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use and Pitfalls lines added at the migration [I], Pitfalls drawn from the hard-contrast table (`docs/curriculum/phonology/sk.md`, Concept notes) [I]

### `everyday-connectors`
- **Form:** *a, ale, lebo, potom, tak, preto*.
- **Use:** Linking simple sentences in speech and messages. Register: *lebo* spoken, *pretože* neutral.
- **Pitfalls:** *lebo* in formal writing; a comma before *a* in simple joining.
- **Teach and prove:** story-joining tasks. Mastery: varied connectors in a short text.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `invitations-and-arrangements`
- **Form:** *poďme*, *nechceš*, *môžeme*, *o* + time, *v* + day.
- **Use:** Suggesting, accepting, declining, fixing time and place. Register: *ty* with friends; polite refusal with a reason.
- **Pitfalls:** a blunt refusal with no reason; *o* plus the wrong case for times.
- **Teach and prove:** message exchange tasks. Mastery: arranges a meeting.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `online-transactions`
- **Form:** website imperatives, form labels, confirmation wording.
- **Use:** Booking, ordering, delivery. Register: formal *vy* on websites.
- **Pitfalls:** website imperatives read as rude; formal *vy* forms misread as plural.
- **Teach and prove:** mock booking flows. Mastery: completes a booking.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `relaying-the-main-point`
- **Form:** *povedal, že*, *píšu, že*.
- **Use:** Passing on a message or announcement. Register: neutral.
- **Pitfalls:** word-for-word relaying instead of the main point; tense shifted as in English.
- **Teach and prove:** mediation tasks. Mastery: relays the main point.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `group-task-language`
- **Form:** *čo myslíš*, *môžeme*, *súhlasím*, *dobre*.
- **Use:** Simple shared tasks. Register: *ty* or *vy* by group.
- **Pitfalls:** *ty* and *vy* mixed in one group; *dobre* read as a full agreement when it only acknowledges.
- **Teach and prove:** agent group tasks. Mastery: suggests and agrees.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `everyday-particles`
- **Form:** *no, však, teda, fakt, proste, veď, akože*.
- **Use:** Conversation tone. Register: *akože* and *proste* colloquial; avoid in formal writing.
- **Pitfalls:** particles overused in writing; *no* read as a negation; *akože* produced in formal speech.
- **Teach and prove:** clip listening with function labels; *no*, *teda*, *proste* are frequent in the cleared list (FrequencyWords `sk_full` form ranks *no* 45, *teda* 204, *proste* 348 [V computed, `docs/curriculum/frequency/sk.md`; re-computed by Reviewer B]); the SNK spoken lemma ranks (*no* 10, *teda* 52, *proste* 89) are a reference note only, not a teaching source (review B7). Mastery: recognises functions; uses *no* and *však* in a scene reply.
- **Sources:** spoken-usage note [I]; frequency-first *(judgement)*; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `polite-requests`
- **Form:** *prosím*, *mohli by ste*, *chcel by som*, *bolo by možné*.
- **Use:** Asking strangers and staff. Register: conditional softening with *vy*.
- **Pitfalls:** *chcem* where *chcel by som* is expected; bare imperatives to strangers.
- **Teach and prove:** request upgrades (plain to polite). Mastery: polite request in role-play.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `informal-messages`
- **Form:** *jj, nn, dik*, missing diacritics (read only).
- **Use:** Chats and texts. Register: never produced in formal writing.
- **Pitfalls:** chat abbreviations and missing diacritics produced in formal writing.
- **Teach and prove:** chat reading tasks. Mastery: reads informal chats.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; spoken-usage note [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `titles-and-address`
- **Form:** *pán*, *pani* + surname (women's *-ová* surnames in the nominative) or title; academic titles.
- **Use:** Addressing people at work and in letters. Register: titles expected in formal letters and at universities [I].
- **Pitfalls:** *pán* or *pani* with a first name used in formal letters or with strangers (it is a familiar, semi-formal use among colleagues and neighbours, not an error in itself [I]); titles left out in formal letters; women's surnames without *-ová* [Pitfalls corrected in the post-migration check, reviewer C].
- **Teach and prove:** address-choice items. Mastery: correct address in a formal email.
- **Sources:** cultural note [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

## B1

### `conditional-full`
- **Form:** *ak* + indicative for real conditions; *keby* + l-participle for unreal ones, with *by* in the main clause; person forms *keby som*, *keby si*.
- **Use:** plans, advice, hypotheticals.
- **Pitfalls:** *ak* with the conditional; *keby* + *by* doubled in the same clause.
- **Teach and prove:** real/unreal sorting, then clause building. Mastery: correct pattern in a hypothetical task.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `aby-clauses`
- **Form:** *aby* + l-participle (*aby som*, *aby si*); same-subject purpose with *aby* or infinitive.
- **Use:** purpose; wanting someone else to act.
- **Pitfalls:** *že* after *chcieť* with a different subject; present tense after *aby*.
- **Teach and prove:** want-someone-to frames. Mastery: correct *aby* clause in production.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `passive-participles`
- **Form:** *-ný*, *-tý* (*zatvorený*, *umytý*); *byť* + participle.
- **Use:** states and passives in signs, news and instructions; resultative *mať* + neuter participle in speech [I].
- **Pitfalls:** wrong suffix choice; agreement lost.
- **Teach and prove:** sign reading. Mastery: understands and forms frequent participles.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `reflexive-passive`
- **Form:** *sa* + third person verb.
- **Use:** general and passive meaning; the most frequent passive in speech.
- **Pitfalls:** using *byť* + participle in speech where natives use *sa*.
- **Teach and prove:** sign and recipe reading. Mastery: understands and uses the *sa* passive.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `indirect-speech-and-ci`
- **Form:** *že* for statements, *či* for yes/no questions, question words for wh-questions; no tense backshift.
- **Use:** reporting and asking indirectly.
- **Pitfalls:** en, fr: backshifting tense; *ak* for "whether".
- **Teach and prove:** report-what-they-said tasks. Mastery: correct *či* and no backshift.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `indefinite-negative-pronouns`
- **Form:** *niekto, niečo, niekde, niekedy*; *nikto, nič, nikde, nikdy*; *hocikto, ktokoľvek*; *každý, všetko*.
- **Use:** some-, no-, any- series; double negation.
- **Pitfalls:** *niekto* in negative clauses; *ktokoľvek* overused.
- **Teach and prove:** series tables, then context choice. Mastery: correct series in context.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `aspect-in-narrative`
- **Form:** perfective chain for events, imperfective for background and repetition.
- **Use:** storytelling.
- **Pitfalls:** all-perfective or all-imperfective stories.
- **Teach and prove:** retell a clip story; aspect choice in a narrative gap fill. Mastery: plausible aspect choice across a story.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `prefixed-verbs-meaning`
- **Form:** *na-, po-, pre-, pri-, roz-, za-, vy-, od-, do-, u-, z-/s-* and their typical meanings.
- **Use:** prefixes perfectivise and shift meaning.
- **Pitfalls:** assuming a prefix only perfectivises.
- **Teach and prove:** prefix-family cards around frequent roots. Mastery: infers the meaning of an unseen prefixed verb.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `verbal-nouns`
- **Form:** *-nie*, *-tie* (from verbs).
- **Use:** signs, instructions, news.
- **Pitfalls:** wrong stem; treating as masculine.
- **Teach and prove:** sign reading. Mastery: recognises and forms frequent ones.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `relative-ktory-cases`
- **Form:** *ktorý* in all cases and after prepositions; *čí* for whose.
- **Use:** richer description in writing.
- **Pitfalls:** case of the antecedent copied.
- **Teach and prove:** clause joining with prepositions. Mastery: correct oblique *ktorý*.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `word-order-and-emphasis`
- **Form:** given before new; second-position short words kept.
- **Use:** topic and focus without articles.
- **Pitfalls:** rigid subject-verb-object order; new information placed early.
- **Teach and prove:** "which order answers this question" items. Mastery: natural order in answers.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `verb-government`
- **Form:** verbs with genitive, dative or instrumental objects; fixed prepositions (*čakať na*, *báť sa*, *zaoberať sa*).
- **Use:** learnt per verb.
- **Pitfalls:** accusative everywhere.
- **Teach and prove:** verb cards show the case. Mastery: correct government on frequent verbs.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `ordinals-and-dates`
- **Form:** ordinals as adjectives; date in the genitive; full stop after a written ordinal.
- **Use:** dates, floors, centuries.
- **Pitfalls:** cardinal for dates; missing full stop.
- **Teach and prove:** date reading and writing. Mastery: correct spoken and written dates.
- **Sources:** PSP [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `i-y-spelling`
- **Form:** *i/í* against *y/ý* after the ambivalent consonants *b, m, p, r, s, v, z* (and *f* in loans): the listed words (*vybrané slová*) and their families (review A1: *l* removed; it is a hard consonant in Slovak) [I].
- **Use:** written correctness; no sound difference after the ambivalent consonants (after *d, t, n, l*, *i* marks a soft and *y* a hard consonant, `soft-consonants`).
- **Pitfalls:** spelling by guess; the Czech consonant set carried over.
- **Teach and prove:** the hard/soft rule for endings is already known (A1–A2); here word-family lists, then dictation (recall). Mastery: correct spelling of the listed words in typed writing tasks.
- **Sources:** PSP [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `numeral-groups`
- **Form:** *dvaja, traja, štyria*; *piati* or *päť* + genitive for men; generic numerals *dvoje, troje* (*druhové číslovky*).
- **Use:** counting men; *dvoje, troje* for plural-only nouns and for sets or kinds; children are counted with *dve*, *tri* (review A9) [I].
- **Pitfalls:** *dva* with men; generic numerals with ordinary nouns such as children.
- **Teach and prove:** counting-people tasks; plural-only noun items. Mastery: correct forms for men in typed replies; generic numerals by recognition.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `secondary-imperfectives`
- **Form:** prefixed perfective + *-ovať, -ávať, -ievať, -ať* to make a new imperfective (*prepísať* to *prepisovať* type).
- **Use:** process or repetition of a prefixed meaning.
- **Pitfalls:** using the unprefixed verb and losing the meaning.
- **Teach and prove:** triplet cards (base, prefixed, secondary). Mastery: produces the secondary imperfective of taught verbs.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `determinate-motion-verbs`
- **Form:** *niesť/nosiť, viesť/vodiť, viezť/voziť, letieť/lietať, bežať/behať* and their prefixed forms.
- **Use:** one trip in one direction against repeated or round trips.
- **Pitfalls:** one verb for both; prefixed forms built on the wrong member.
- **Teach and prove:** animation choice items. Mastery: correct member in context.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `nech-and-wishes`
- **Form:** *nech* + present; *kiež*, *kiežby* + l-participle.
- **Use:** third-person commands and permission; set wishes; regret.
- **Pitfalls:** imperative used for third person.
- **Teach and prove:** wish and permission frames. Mastery: understands and uses *nech* frames.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `epistemic-modality-and-vraj`
- **Form:** *musí byť*, *môže byť*; *asi, možno, určite, isto*; reportive *vraj, údajne*.
- **Use:** degrees of certainty; distancing from hearsay, frequent in news and gossip.
- **Pitfalls:** *musieť* read only as obligation; *vraj* misread as "true".
- **Teach and prove:** certainty scale items; news-sentence source tasks. Mastery: picks the right certainty marker.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `time-clauses`
- **Form:** *kým*, *kým nie*, *až*, *odkedy*, *predtým ako*, *potom ako*, *len čo*, *keď*.
- **Use:** ordering events; aspect inside the clause matters.
- **Pitfalls:** *kým* meaning while against until; missing *nie*.
- **Teach and prove:** time-line ordering. Mastery: correct connector and aspect.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `correlatives-ten-kto-to-co`
- **Form:** *ten, kto*; *to, čo*; relative *kde, kam, kedy, aký*; *tak ... ako*, *taký ... že*.
- **Use:** headless relatives, frequent in proverbs and speech.
- **Pitfalls:** *ktorý* where *kto* is natural; case of *ten* forgotten.
- **Teach and prove:** joining tasks. Mastery: correct correlative pairs.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `causative-dat-nechat`
- **Form:** *dať* or *nechať* + infinitive, often with *si*.
- **Use:** having something done; letting something happen.
- **Pitfalls:** en: transferring "make" or "have" with the wrong verb.
- **Teach and prove:** service scenarios. Mastery: uses *dať si* + infinitive.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `spelling-s-z-and-voicing`
- **Form:** etymological spelling of devoiced consonants; prepositions *s/so* + instrumental against *z/zo* + genitive; prefixes *s-, z-, vz-*.
- **Use:** writing by word family, not by sound.
- **Pitfalls:** *z* and *s* swapped (meaning changes with case); spelling by sound.
- **Teach and prove:** dictation and case-cue items. Mastery: correct preposition by case.
- **Sources:** PSP [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `work-and-study-vocab`
- **Form:** ~80 words: workplace, contracts, applications, school system. Frequency band: top 5,000. Entry data: gender, government of verbs.
- **Use:** jobs, applications, contracts, school and university talk.
- **Pitfalls:** verb government (*pracovať ako*, *pracovať v* or *na*); school and university words mapped one to one from the native system.
- **Teach and prove:** job-ad reading. Mastery: talks about work or study.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `technology-internet-vocab`
- **Form:** ~60 words; Slovak terms beside English loans. Frequency band: top 5,000 plus loans. Entry data: loan status and inflection of loans.
- **Use:** devices, apps, online services and talk about online life.
- **Pitfalls:** English loans given English plurals or left undeclined; the Slovak term avoided where formal texts expect it.
- **Teach and prove:** app-instruction reading. Mastery: understands tech instructions.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `housing-vocab`
- **Form:** ~50 words: renting, utilities, repairs. Frequency band: top 8,000. Entry data: gender, countability.
- **Use:** renting, neighbours, repairs, bills and utilities.
- **Pitfalls:** *byt* (flat) and *byť* (to be) confused in reading; mass against countable nouns.
- **Teach and prove:** rental ad and complaint tasks. Mastery: deals with a landlord.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `everyday-admin-vocab`
- **Form:** ~60 words: bank, forms, birth number, insurance, letters. Frequency band: pinned by can-do. Entry data: formal register tag.
- **Use:** banks, offices, forms, insurance and official letters.
- **Pitfalls:** colloquial words in formal requests; field labels translated word for word (*rodné číslo* is the birth number, not a phone number).
- **Teach and prove:** form filling. Mastery: completes an official form.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `false-friends`
- **Form:** lists keyed by native language (map §5). Frequency band: within the top 5,000. Entry data: the misleading native word and the right Slovak equivalent.
- **Use:** reading and listening where a familiar-looking word misleads.
- **Pitfalls:** the native-language meaning carried over; the lists are keyed per native language (map §5).
- **Teach and prove:** meaning-choice traps. Mastery: avoids listed traps.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `everyday-slang-and-loans`
- **Form:** recognition of English, German and Hungarian loans, frequent Czech words, mild youth slang. Frequency band: as heard in the pool captions. Entry data: origin tag (incl. Czech), register.
- **Use:** understanding young speakers, chats and clips; recognition only.
- **Pitfalls:** slang, loans or Czech words produced in standard writing; a Czech word read as Slovak.
- **Teach and prove:** clip recognition. Feed rule (review B8): clips with strong language are kept out of A1–B1 feeds; from B2 they carry a strength label (mild, strong, taboo) taken from `strong-language-awareness`'s scale. Mastery: recognition only.
- **Sources:** spoken-usage note [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `intonation-patterns`
- **Form:** statement, question, list and contrast contours. Minimal-pair families: contour labels, not sentences.
- **Use:** statements, questions, lists and contrast in conversation.
- **Pitfalls:** native contours transferred; wh-questions given a yes/no rise.
- **Teach and prove:** listening choice. Mastery: hears contrast and list contours. Scoring: feedback only. Full target, errors and scoring: `docs/curriculum/phonology/sk.md`.
- **Sources:** Kráľ (prosody) [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use and Pitfalls lines added at the migration [I], Pitfalls drawn from the hard-contrast table (`docs/curriculum/phonology/sk.md`, Concept notes) [I]

### `connected-speech-reductions`
- **Form:** careful against fast forms of frequent words. Minimal-pair families: reduced function words, swallowed syllables.
- **Use:** following fast conversation in clips; recognition only.
- **Pitfalls:** the careful form expected, so reduced words are missed.
- **Teach and prove:** clip dictation. Mastery: transcribes fast speech. Scoring: recognition; ASR normalises them. Full target, errors and scoring: `docs/curriculum/phonology/sk.md`.
- **Sources:** spoken-usage note [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use and Pitfalls lines added at the migration [I], Pitfalls drawn from the hard-contrast table (`docs/curriculum/phonology/sk.md`, Concept notes) [I]

### `assimilation-across-words`
- **Form:** voicing carried over word boundaries before vowels [V HH 2010 JIPA Slovak, cambridge.org, read 2026-12-09] and sonorants [I] (a Slovak feature). Minimal-pair families: final obstruent + vowel-initial word.
- **Use:** hearing word boundaries in fluent speech and linking words naturally.
- **Pitfalls:** each word said in isolation; voicing across the boundary missed in listening.
- **Teach and prove:** listening. Mastery: links phrases naturally. Scoring: feedback only. Full target, errors and scoring: `docs/curriculum/phonology/sk.md`.
- **Sources:** HH 2010 [V HH 2010 JIPA Slovak, cambridge.org, read 2026-12-09: voicing assimilation across word boundaries, also before a vowel (vlak ide)]; Kráľ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use and Pitfalls lines added at the migration [I], Pitfalls drawn from the hard-contrast table (`docs/curriculum/phonology/sk.md`, Concept notes) [I]

### `spoken-fillers`
- **Form:** *no, akože, proste, vlastne, teda, že*.
- **Use:** Gaining time. Register: keep out of formal speech.
- **Pitfalls:** fillers carried into formal speech; English fillers instead of Slovak ones.
- **Teach and prove:** shadowing. Mastery: one or two fillers used naturally.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; spoken-usage note [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `idioms`
- **Form:** idioms named by key word only; content from reviewed lists.
- **Use:** Everyday speech. Register: mark colloquial ones.
- **Pitfalls:** idioms translated word for word; colloquial idioms in formal texts.
- **Teach and prove:** meaning matching in clips. Mastery: recognises frequent idioms.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `sequencing-a-story`
- **Form:** *najprv, potom, nakoniec, zrazu*.
- **Use:** Telling what happened. Register: neutral.
- **Pitfalls:** imperfective verbs for the main events; sequencing words without the aspect change.
- **Teach and prove:** retelling. Mastery: ordered story.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `expressing-opinion`
- **Form:** *myslím si, že*; *podľa mňa*; *súhlasím*.
- **Use:** Discussions. Register: neutral.
- **Pitfalls:** the comma before *že* left out; opinions without softening sound blunt (both *myslím, že* and *myslím si, že* are standard [I]; the earlier claim that *si* is required was removed in the post-migration check, reviewer C).
- **Teach and prove:** opinion prompts. Mastery: gives and justifies an opinion.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `cause-and-consequence`
- **Form:** *lebo, pretože, keďže, preto, takže*.
- **Use:** Explaining reasons. Register: *keďže* more formal.
- **Pitfalls:** *lebo* in formal writing; *preto* against *pretože* confused.
- **Teach and prove:** reason-result tasks. Mastery: varied connectors.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `complaints-and-problems`
- **Form:** conditional of courtesy; *sa* passive for problems.
- **Use:** Shops, services, landlords. Register: *vy*, polite firmness.
- **Pitfalls:** direct imperatives where the conditional is expected; the active voice blaming a person where the *sa* passive is usual.
- **Teach and prove:** complaint role-play. Mastery: resolves a problem.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `hopes-plans-ambitions`
- **Form:** *dúfam, že*; *chcel by som*; *plánujem*.
- **Use:** Future plans. Register: neutral.
- **Pitfalls:** *dúfam* with the conditional; *chcel by som* not agreeing with a woman speaker.
- **Teach and prove:** plan talk. Mastery: describes plans.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `online-comments-and-replies`
- **Form:** reply openers, clarification questions.
- **Use:** Comment threads. Register: online informal; respectful.
- **Pitfalls:** too formal or too familiar for the thread; replies without the clarification question.
- **Teach and prove:** reply tasks. Mastery: appropriate reply.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `summarising-a-short-text`
- **Form:** *podľa autora*, *podľa textu*; reporting verbs *tvrdiť, uvádzať, písať* + *že*.
- **Use:** Passing on a text. Register: neutral to formal.
- **Pitfalls:** copying sentences instead of summarising; reporting verbs without *že*.
- **Teach and prove:** summary writing. Mastery: accurate summary.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `checking-understanding`
- **Form:** *prosím?*, *ako prosím?*, *rozumiem dobre, že*.
- **Use:** Clarifying. Register: *čo?* is blunt.
- **Pitfalls:** *čo?* to strangers (blunt); repeating back without *že*.
- **Teach and prove:** repair dialogues. Mastery: checks a detail politely.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `informal-go-between`
- **Form:** indirect speech with *že* and *či*.
- **Use:** Relaying between people. Register: informal.
- **Pitfalls:** the tense shifted as in English; *či* left out of reported yes/no questions.
- **Teach and prove:** three-party agent tasks. Mastery: relays accurately.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `formal-register`
- **Form:** *Vážený pán*, *Vážená pani*, *S pozdravom*; conditional of courtesy.
- **Use:** Formal letters and speech. Register: capital *V* in addressing; no colloquial forms.
- **Pitfalls:** *Vážený pán* without the title or surname; a small *v* in *vy*; colloquial forms in formal letters.
- **Teach and prove:** letter writing. Mastery: correct formal letter.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; PSP [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `spoken-vs-standard`
- **Form:** spoken variants labelled against standard.
- **Use:** Knowing what is colloquial. Register: writing stays standard.
- **Pitfalls:** colloquial forms produced in writing; standard forms in speech heard as wrong.
- **Teach and prove:** classify-the-form items. Mastery: correct classification.
- **Sources:** spoken-usage note [I]; JÚĽŠ norm [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `czech-in-slovak-life`
- **Form:** Czech-only letters *ř, ě, ů* and frequent Czech-only function words, as labels.
- **Use:** Czech media and bohemisms in Slovak speech. Register: recognise; answer in Slovak; never "wrong", always "in Slovak we say".
- **Pitfalls:** Czech words produced as Slovak; Czech media taken as Slovak.
- **Teach and prove:** Czech-or-Slovak recognition items; Czech words in FrequencyWords `sk` are rare (Czech-letter types 0.005% of tokens) [V computed, `docs/curriculum/frequency/sk.md`]. Mastery: recognition only.
- **Sources:** sociolinguistic note [I]; *(judgement)*; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

## B2

### `adverbial-participles`
- **Form:** present *-úc, -iac* (*-uc, -ac* after a long syllable); past *-vši* for recognition only (practically obsolete, `literary-and-archaic-forms`) (review A8) [I].
- **Use:** written and news style; rare in conversation.
- **Pitfalls:** using them in speech; wrong subject (dangling); producing *-vši* forms.
- **Teach and prove:** rewrite a *keď* clause into an *-úc*/*-iac* form and back. Mastery: recognition in reading; the productive part is *-úc*/*-iac* in a formal written reply (AI rubric).
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `adjectival-participles`
- **Form:** active *-úci, -iaci*; passive *-ný, -tý* used attributively.
- **Use:** compact noun phrases in news and official text.
- **Pitfalls:** active/passive confusion.
- **Teach and prove:** unpack-the-phrase items. Mastery: understands long participle phrases.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `past-conditional`
- **Form:** *by* + *bol* + l-participle (the full past conditional, structure label only) and the simple conditional used for the past in speech.
- **Use:** regrets and counterfactual past; natives often use the simple form.
- **Pitfalls:** overproducing the full form in speech.
- **Teach and prove:** recognition of both; production of the simple form with a time cue. Mastery: understands both forms.
- **Sources:** MSJ [I]; spoken-usage note [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `concessive-clauses`
- **Form:** *hoci, aj keď, i keď, napriek tomu, že*.
- **Use:** concession in argument.
- **Pitfalls:** *ale* doubled after *hoci*.
- **Teach and prove:** argument joining. Mastery: correct concessive in writing.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `nominal-style-and-passive`
- **Form:** verbal nouns, participles, genitive chains.
- **Use:** official and news register; mediation back into verbs.
- **Pitfalls:** imitating it in speech.
- **Teach and prove:** denominalisation tasks. Mastery: paraphrases a nominal text with verbs.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `clitic-cluster-order`
- **Form:** order by label: *by*, then the auxiliary *som/si/sme/ste*, then *sa/si*, then the dative, then the accusative short pronoun [I]; the same order as Czech (review A6).
- **Use:** any clause with several short words.
- **Pitfalls:** dative and accusative swapped; *sa* before the auxiliary; the auxiliary before *by*.
- **Teach and prove:** tile-ordering with three short words. Mastery: correct order in production.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `iterative-verbs`
- **Form:** *-ávať, -ievať* (*chodievať, robievať*).
- **Use:** habitual past, memories, storytelling.
- **Pitfalls:** confused with secondary imperfectives.
- **Teach and prove:** memory narratives. Mastery: recognises and uses a few.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `news-and-media-vocab`
- **Form:** ~150 words of news and headlines. Frequency band: FrequencyWords bands 3,001–5,000 plus can-do pins from news headlines; no cleared written-register list exists today (SNK prim-11.0 is research-only, `docs/curriculum/frequency/sk.md`) (review B4). Entry data: base fields plus register tag and collocations.
- **Use:** following news on TV, radio and news portals.
- **Pitfalls:** headline nominal style read as a full sentence; international words assumed to mean the same as at home.
- **Teach and prove:** headline reading. Mastery: follows a news item.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `society-politics-vocab`
- **Form:** ~120 words: government, National Council, elections, regions. Frequency band: 3,001–8,000. Entry data: institution names as culture items.
- **Use:** news, elections, public life and institutions.
- **Pitfalls:** institutions mapped onto the learner's own country; capitals on institution names.
- **Teach and prove:** news listening. Mastery: understands political news.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `business-and-economy-vocab`
- **Form:** ~120 words: companies, car industry, markets. Frequency band: 3,001–8,000. Entry data: base fields (lemma, gender and animacy, aspect partner, length) plus collocations.
- **Use:** economic news, company texts, prices and jobs.
- **Pitfalls:** anglicisms where a Slovak term is standard; collocations calqued from English.
- **Teach and prove:** business news. Mastery: discusses economic topics.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `science-environment-vocab`
- **Form:** ~120 words: climate, energy, forests, research. Frequency band: 3,001–8,000. Entry data: base fields plus an international-word note.
- **Use:** documentaries, news, and school and work texts on climate, energy and research.
- **Pitfalls:** gender and endings of international words guessed; false friends.
- **Teach and prove:** explainer clips. Mastery: summarises a science item.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `arts-culture-vocab`
- **Form:** ~100 words: film, literature, music, theatre. Frequency band: 3,001–8,000. Entry data: base fields plus evaluative collocations.
- **Use:** talking about films, books, music and theatre, and reading reviews.
- **Pitfalls:** evaluative collocations calqued; the gender of loan genre names.
- **Teach and prove:** review reading. Mastery: talks about a work.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `word-building`
- **Form:** noun, adjective and verb suffixes and prefixes; word families. Frequency band: families of the top 5,000. Entry data: base lemma link.
- **Use:** guessing new words from known families in reading and listening, and building related words.
- **Pitfalls:** prefix meanings read literally; the gender a suffix gives ignored.
- **Teach and prove:** family completion. Mastery: infers meanings of unseen derived words.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `regional-lexical-variation`
- **Form:** everyday words that differ west, centre and east (recognition). Frequency band: from tagged pool captions. Entry data: region tag, standard equivalent.
- **Use:** understanding speakers from the west, centre and east; recognition only.
- **Pitfalls:** regional words produced as standard; regional words read as Czech.
- **Teach and prove:** region-tagged clips. Mastery: recognition only.
- **Sources:** spoken-usage note [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `emphatic-stress-and-focus`
- **Form:** emphatic stress and pitch moving to the focused word. Minimal-pair families: contour labels.
- **Use:** marking contrast and new information in speech.
- **Pitfalls:** the stress moved inside the word instead of emphasising the whole word; en: focus by pitch alone where Slovak also uses word order.
- **Teach and prove:** "which word is stressed" items. Mastery: hears focus. Scoring: feedback only. Full target, errors and scoring: `docs/curriculum/phonology/sk.md`.
- **Sources:** Kráľ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use and Pitfalls lines added at the migration [I], Pitfalls drawn from the hard-contrast table (`docs/curriculum/phonology/sk.md`, Concept notes) [I]

### `reading-aloud-standard`
- **Form:** careful news-reading norm: *ľ*, open *ä*, length, initial stress, and the soft *de, te, ne, le* with its native exceptions (*ten*, *jeden*, adjective *-é, -ého, -ému*) read hard. Minimal-pair families: norm against everyday variants.
- **Use:** reading news, presentations and texts aloud to the norm.
- **Pitfalls:** everyday variants in careful reading; the softness exceptions read soft.
- **Teach and prove:** reading a short news text. Mastery: clear standard reading. Scoring: length and stress later by phoneme scorer; *ľ*, *ä* feedback only. Full target, errors and scoring: `docs/curriculum/phonology/sk.md`.
- **Sources:** Kráľ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use and Pitfalls lines added at the migration [I], Pitfalls drawn from the hard-contrast table (`docs/curriculum/phonology/sk.md`, Concept notes) [I]

### `argument-connectors`
- **Form:** *okrem toho, navyše, na druhej strane, preto, napríklad, teda*.
- **Use:** Essays and debates. Register: written and formal spoken.
- **Pitfalls:** the same connector repeated; spoken connectors in written arguments.
- **Teach and prove:** argument building. Mastery: varied connectors.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `concession-and-opposition`
- **Form:** *síce ... ale*, *napriek tomu*, *naopak*.
- **Use:** Conceding and opposing. Register: neutral to formal.
- **Pitfalls:** *síce* without *ale*; *napriek tomu* without *že* before a clause.
- **Teach and prove:** debate turns. Mastery: concedes then opposes.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `facilitating-a-discussion`
- **Form:** invitations to speak, building-on frames.
- **Use:** Keeping a discussion going. Register: *vy* with groups of adults.
- **Pitfalls:** *ty* to a group of adults; turn-giving without names or titles.
- **Teach and prove:** group agent tasks. Mastery: brings others in.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `hedging-and-nuance`
- **Form:** conditional, *asi, možno, zdá sa mi*.
- **Use:** Softening claims. Register: neutral.
- **Pitfalls:** the indicative where the conditional softens; too many hedges in one claim.
- **Teach and prove:** hedge-the-claim tasks. Mastery: appropriate hedging.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `online-collaboration`
- **Form:** by citation form: *súhlasiť s* + instrumental, *doplniť*, *nadviazať na* (referring to another post), clarification with *myslieť tým* and *rozumieť*, proposals with *navrhnúť* and the polite conditional (`conditional-polite`) [I].
- **Use:** Shared documents and threads. Register: online neutral; *vy* to groups, *ty* in informal threads.
- **Pitfalls:** *súhlasiť* with the accusative instead of *s* plus the instrumental; *ty* and *vy* mixed in one thread.
- **Teach and prove:** feed card: label the function of a reply in a real thread (recognition); fill-blank on the frames (recall); a Text task adding a constructive reply to a thread, graded by the AI rubric for a reference to another post and a proposal (productive). Mastery: that reply, on two days.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `polite-disagreement`
- **Form:** *súhlasiť* and *nesúhlasiť* with softeners (*úplne*, *celkom*), concession with *ale* and *síce*.
- **Use:** Disagreeing without offence. Register: directness norms *(judgement)*.
- **Pitfalls:** a flat *nie* where a softened disagreement is expected *(judgement)*; *síce* left without *ale*.
- **Teach and prove:** role-play. Mastery: disagrees politely.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `reformulating`
- **Form:** *teda, čiže, inými slovami*.
- **Use:** Not understood. Register: neutral.
- **Pitfalls:** the same words repeated louder; *teda* overused as a filler.
- **Teach and prove:** paraphrase tasks. Mastery: successful rephrase.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `relaying-detailed-arguments`
- **Form:** reporting verbs, indirect speech.
- **Use:** Passing on complex arguments. Register: formal.
- **Pitfalls:** the reporter's view mixed with the author's; the tense shifted as in English.
- **Teach and prove:** mediation. Mastery: accurate relay.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `structuring-an-argument`
- **Form:** connector labels: openers (*v prvom rade*, *na jednej strane* / *na druhej strane*), adding (*okrem toho*, *navyše*), contrast (*avšak*, *naopak*), concluding (*na záver*, *celkovo*, *vyplývať z*) [I].
- **Use:** For-and-against texts. Register: written; *avšak* and *vyplývať z* are formal.
- **Pitfalls:** spoken connectors in writing; formal *avšak* in a chat.
- **Teach and prove:** ordering scrambled paragraph openers (recognition); connector fill-blank (recall); a short for-and-against Text task graded by the AI rubric for three moves and correct connectors (productive). Mastery: that text.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `verb-noun-collocations`
- **Form:** *prijať rozhodnutie* (not the calque *urobiť rozhodnutie*), *rozhodnúť sa*, *venovať pozornosť* type pairs by label (review A11) [I].
- **Use:** Choosing the verb for a noun. Register: neutral.
- **Pitfalls:** calques such as *urobiť rozhodnutie* for *prijať rozhodnutie*; the verb of the native collocation transferred.
- **Teach and prove:** collocation choice. Mastery: natural collocations.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `attitude-particles`
- **Form:** *predsa, hádam, azda, vari, snáď, sotva*, emphatic *-že*.
- **Use:** Attitude in conversation. Register: *vari* and *-že* more regional or old-fashioned [I].
- **Pitfalls:** regional or old-fashioned particles (*vari*, *-že*) produced in neutral speech; the attitude missed in listening.
- **Teach and prove:** clip listening with attitude labels (recognition). Mastery: recognition for all; the productive part is *predsa*, *veď* and *hádam* in a scene reply; *vari*, *azda*, *sotva* and *-že* are recognition only.
- **Sources:** spoken-usage note [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `professional-writing-register`
- **Form:** openings, closings, impersonal *sa*.
- **Use:** Emails, reports, letters. Register: titles in address.
- **Pitfalls:** colloquial openings and closings; the personal voice where the impersonal *sa* is expected.
- **Teach and prove:** email tasks. Mastery: correct professional email.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `media-register`
- **Form:** standard anchor speech against loose talk.
- **Use:** News against talk shows and portals. Register: recognise both.
- **Pitfalls:** talk-show forms taken as the standard; anchor speech produced in casual talk.
- **Teach and prove:** clip classification. Mastery: classifies register.
- **Sources:** spoken-usage note [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

## C1

### `complex-sentence-architecture`
- **Form:** multi-clause sentences with participles, relatives and concessions; comma rules.
- **Use:** essays, legal and academic texts.
- **Pitfalls:** agreement lost across clauses; comma omissions.
- **Teach and prove:** sentence combining. Mastery: correct long sentences in writing.
- **Sources:** MSJ [I]; PSP [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `colloquial-syntax`
- **Form:** dropped verbs, fronting, repetition, *čo* relatives.
- **Use:** fast conversation (recognition first).
- **Pitfalls:** reading colloquial syntax as errors.
- **Teach and prove:** clip analysis. Mastery: understands fast speech.
- **Sources:** spoken-usage note [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `numeral-declension`
- **Form:** *dvoch, troch, štyroch, piatich* and other oblique forms.
- **Use:** after prepositions and in formal texts; speech often avoids them.
- **Pitfalls:** undeclined numerals in writing.
- **Teach and prove:** formal text gap fills. Mastery: correct forms in writing.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `academic-lexicon`
- **Form:** hedges, reporting verbs, abstract nouns. Frequency band: FrequencyWords bands 5,001–8,000 plus can-do pins (hedges, reporting verbs); no cleared written list exists today, and SNK prim-11.0 is research-only (`docs/curriculum/frequency/sk.md`, review B4). Entry data: base fields plus register and collocations.
- **Use:** academic and specialised reading and writing.
- **Pitfalls:** calqued hedges; register mixed within one text.
- **Teach and prove:** academic reading. Mastery: uses them in writing.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `proverbs-and-references`
- **Form:** common sayings and cultural references (named by key word; texts from reviewed sources). Frequency band: pinned. Entry data: usage context.
- **Use:** recognising sayings and shared references in speech, media and humour.
- **Pitfalls:** sayings translated literally; used in the wrong register.
- **Teach and prove:** meaning and use items. Mastery: recognises and explains.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `synonym-precision`
- **Form:** near-synonym sets. Frequency band: 5,001–12,000. Entry data: base fields plus register and collocation differences.
- **Use:** choosing the right word in formal and nuanced speech and writing.
- **Pitfalls:** the first dictionary equivalent chosen whatever the register or collocation.
- **Teach and prove:** choice items between two near-synonyms in a real sentence context from captions (recognition); typed choice with a reason label (recall); a rewrite task in which the AI rubric checks the chosen synonym fits register and collocation (productive). Mastery: that rewrite.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `colloquial-lexicon`
- **Form:** city and youth colloquial words; rude ones flagged. Frequency band: from pool captions. Entry data: register and offence level.
- **Use:** following city and youth speech in clips and conversation; recognition only.
- **Pitfalls:** rude words produced without knowing their strength; Czech forms taken as Slovak slang.
- **Teach and prove:** recognition in clips. Mastery: recognition only.
- **Sources:** spoken-usage note [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `expressive-intonation`
- **Form:** surprise, irony, insistence, politeness contours. Minimal-pair families: contour labels.
- **Use:** surprise, irony, insistence and politeness in speech.
- **Pitfalls:** native contours heard as rude or flat; irony missed.
- **Teach and prove:** emotion identification. Mastery: identifies attitude. Scoring: feedback only. Full target, errors and scoring: `docs/curriculum/phonology/sk.md`.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use and Pitfalls lines added at the migration [I], Pitfalls drawn from the hard-contrast table (`docs/curriculum/phonology/sk.md`, Concept notes) [I]

### `dialect-pronunciation`
- **Form:** eastern penultimate stress and no phonemic vowel length [V HH 2010 JIPA Slovak, cambridge.org, read 2026-12-09] (and none of the standard diphthongs [I]); western speech without *ľ* and often breaking the rhythmic law [V HH 2010 JIPA Slovak, cambridge.org, read 2026-12-09], without *ä*, *ô* [I]; central speech closest to the standard (review A7) [I]. Minimal-pair families: region labels.
- **Use:** understanding eastern and western speakers in clips, comedy and travel; recognition only.
- **Pitfalls:** eastern penultimate stress taken for an error or for another language.
- **Teach and prove:** region-identification from real tagged clips only; a note that eastern speech sounds "short" because it has no length. Mastery: recognition only. Scoring: recognition only; never scored. Full target, errors and scoring: `docs/curriculum/phonology/sk.md`.
- **Sources:** HH 2010 [V HH 2010 JIPA Slovak, cambridge.org, read 2026-12-09: Eastern penultimate stress and no phonemic quantity; Western l for ľ and breaking of the rhythmic law]; dialectology [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use and Pitfalls lines added at the migration [I], Pitfalls drawn from the hard-contrast table (`docs/curriculum/phonology/sk.md`, Concept notes) [I]

### `debate-and-persuasion`
- **Form:** rebuttal and floor-holding frames.
- **Use:** Debates. Register: formal spoken.
- **Pitfalls:** rebuttals that sound personal; spoken fillers in a formal debate.
- **Teach and prove:** agent debates. Mastery: persuasive turns.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `explaining-cultural-references`
- **Form:** paraphrase and background frames.
- **Use:** Explaining to outsiders. Register: neutral.
- **Pitfalls:** assuming the listener shares the reference; literal translation of the reference.
- **Teach and prove:** mediation. Mastery: clear explanation.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `idiomatic-fluency`
- **Form:** reviewed idiom lists by label (only idioms seen in at least two tagged pool clips), each with register and a literal gloss.
- **Use:** Idioms at speed. Register: mark colloquial.
- **Pitfalls:** idioms forced into speech; a colloquial idiom in a formal setting.
- **Teach and prove:** feed card: meaning of an idiom in a real clip (recognition); idiom completion (recall); one idiom used appropriately in a scene reply, graded by the AI rubric (productive). Mastery: recognition at speed plus that one use.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `irony-and-understatement`
- **Form:** ironic particles and intonation.
- **Use:** Comedy and comment. Register: context-dependent.
- **Pitfalls:** irony read literally; understatement read as weak praise.
- **Teach and prove:** sincere-or-ironic items. Mastery: identifies irony.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `steering-a-discussion`
- **Form:** by citation form: opening with *začať* and *téma*, turn-giving with *pán*/*pani* + surname and *myslieť si o*, summarising with *zhrnúť*, closing with *na záver* [I].
- **Use:** Chairing. Register: formal *vy*.
- **Pitfalls:** *ty* when chairing; summarising with the chair's own view.
- **Teach and prove:** labelling chair moves in a recorded debate clip (recognition); frame recall; a multi-turn scene as chair, graded by the AI rubric for opening, two turn-gives, a summary and a close (productive). Mastery: that scene.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `storytelling-and-anecdote`
- **Form:** aspect, *iterative-verbs*, timing devices.
- **Use:** Anecdotes. Register: informal.
- **Pitfalls:** aspect choice flattening the timing; the punchline told before the setting.
- **Teach and prove:** telling an anecdote. Mastery: effective timing.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `synthesis-of-sources`
- **Form:** comparison and attribution frames.
- **Use:** Combining sources. Register: written.
- **Pitfalls:** sources listed one after another instead of combined; attribution left out.
- **Teach and prove:** synthesis writing. Mastery: coherent synthesis.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `wordplay-and-humour`
- **Form:** puns on case, length and prefixes.
- **Use:** Comedy, ads, headlines. Register: recognition first.
- **Pitfalls:** a pun read literally; puns on length or case missed in listening.
- **Teach and prove:** explain-the-joke. Mastery: explains wordplay.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `written-cohesion`
- **Form:** reference chains, paragraph links.
- **Use:** Long texts. Register: written.
- **Pitfalls:** pronouns with unclear reference across sentences; paragraph links missing.
- **Teach and prove:** cohesion editing. Mastery: clear reference.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `register-switching`
- **Form:** standard, colloquial, regional.
- **Use:** Changing settings. Register: switch to standard in formal contexts.
- **Pitfalls:** staying in one register as the situation changes; regional forms in formal contexts.
- **Teach and prove:** rewrite tasks. Mastery: appropriate switches.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `online-tone-and-register`
- **Form:** tone markers, emoji conventions.
- **Use:** Comments and chats. Register: platform norms.
- **Pitfalls:** platform norms ignored; tone markers read literally.
- **Teach and prove:** tone adjustment. Mastery: fitting tone.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `strong-language-awareness`
- **Form:** strength scale, no forms produced by Okiri.
- **Use:** Swearing in media. Register: never produced by Okiri content.
- **Pitfalls:** the strength of a word misjudged; swearing produced at all (Okiri never models it).
- **Teach and prove:** strength rating. Mastery: recognition only.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `literary-and-journalistic-register`
- **Form:** style features.
- **Use:** Literature and long-form journalism. Register: written.
- **Pitfalls:** literary forms produced in everyday writing; journalistic style read as neutral.
- **Teach and prove:** style analysis. Mastery: identifies style.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `dialect-awareness`
- **Form:** west, centre, east.
- **Use:** Dialects in song, comedy, life. Register: respectful description.
- **Pitfalls:** dialects described as wrong Slovak; dialect forms produced as standard.
- **Teach and prove:** region knowledge items. Mastery: recognition only.
- **Sources:** dialectology [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `language-contact`
- **Form:** sign and name conventions.
- **Use:** Hungarian south, Romani, Rusyn, Ukrainian in the east, bilingual signs. Register: respectful description, never mimicry *(judgement)*.
- **Pitfalls:** minority speech mimicked or described as an error; place names on bilingual signs mispronounced.
- **Teach and prove:** knowledge items. Mastery: recognition only.
- **Sources:** sociolinguistic note [I]; *(judgement)*; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

## C2

### `literary-and-archaic-forms`
- **Form:** older word order, pluperfect *bol* + participle, the past adverbial participle in *-vši* (review A8), archaic third-person address, folk and liturgical forms.
- **Use:** classic literature and folk texts (recognition only).
- **Pitfalls:** reading archaic forms as errors.
- **Teach and prove:** annotated public-domain passages (Dobšinský etc.). Mastery: recognition only.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `stylistic-word-order`
- **Form:** marked orders and short-word placement for style.
- **Use:** literature, journalism, speeches.
- **Pitfalls:** unmotivated marked order.
- **Teach and prove:** compare orderings. Mastery: explains stylistic effect.
- **Sources:** MSJ [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `orthography-and-norm-points`
- **Form:** comma rules, capitals, rhythmic-law exceptions.
- **Use:** careful writing to the PSP.
- **Pitfalls:** hypercorrection of rhythmic-law exceptions.
- **Teach and prove:** proofreading. Mastery: error-free formal writing.
- **Sources:** PSP [I]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]

### `connotation-and-nuance`
- **Form:** connotation sets. Frequency band: 8,001–12,000+. Entry data: connotation tag.
- **Use:** choosing words in careful writing and reading the slant of a text.
- **Pitfalls:** loaded words read as neutral; neutral words chosen where a text needs a stance.
- **Teach and prove:** choice items. Mastery: precise connotation.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `rare-and-literary-lexicon`
- **Form:** rare, literary, archaic words. Frequency band: beyond 12,000. Entry data: era and style tag.
- **Use:** reading literature, older texts and liturgy; recognition only.
- **Pitfalls:** literary or archaic words produced in everyday speech; read as Czech.
- **Teach and prove:** reading. Mastery: recognition only.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use line and Pitfalls line added at the migration [I]

### `prosody-for-precision`
- **Form:** fine prosodic distinctions. Minimal-pair families: contour labels.
- **Use:** making fine distinctions of meaning clear in speech.
- **Pitfalls:** flat delivery where meaning needs prosody; pitch overused.
- **Teach and prove:** shadowing. Mastery: clear nuance. Scoring: feedback only. Full target, errors and scoring: `docs/curriculum/phonology/sk.md`.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use and Pitfalls lines added at the migration [I], Pitfalls drawn from the hard-contrast table (`docs/curriculum/phonology/sk.md`, Concept notes) [I]

### `regional-accents`
- **Form:** any regional accent at speed. Minimal-pair families: region labels.
- **Use:** following any regional accent at speed; recognition only.
- **Pitfalls:** a regional accent taken for Czech or for a speech error.
- **Teach and prove:** real tagged clips. Mastery: recognition only (understands regional speech). Scoring: recognition only. Full target, errors and scoring: `docs/curriculum/phonology/sk.md`.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Use and Pitfalls lines added at the migration [I], Pitfalls drawn from the hard-contrast table (`docs/curriculum/phonology/sk.md`, Concept notes) [I]

### `allusion-and-wordplay`
- **Form:** references named, not quoted.
- **Use:** Allusion to literature, songs, film. Register: context-dependent.
- **Pitfalls:** allusions explained until the effect is lost; references the audience does not share.
- **Teach and prove:** source identification. Mastery: explains allusion.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `building-consensus`
- **Form:** summary and compromise frames.
- **Use:** Guiding to agreement. Register: formal.
- **Pitfalls:** a summary that favours one side; compromise frames used too early.
- **Teach and prove:** agent meetings. Mastery: reaches consensus.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `explaining-how-a-text-works`
- **Form:** analytic verbs and nouns by citation form (*naznačovať*, *zdôrazňovať*, *irónia*, *podtext*, *zaujatosť*), hedges (*zdať sa*, *možno*) [I].
- **Use:** Analysing slant and irony. Register: written.
- **Pitfalls:** describing what the text says instead of how it says it; slant read as fact.
- **Teach and prove:** choose the device a passage uses (recognition); fill-blank on analytic frames (recall); a short written analysis of a real text, graded by the AI rubric for naming a device, quoting it and stating its effect (productive). Mastery: that analysis.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `fine-modification`
- **Form:** degree adverbs (*celkom*, *dosť*, *pomerne*, *mierne*, *úplne*), certainty markers (*určite*, *asi*, *pravdepodobne*, *sotva*), softeners (*trochu*, *akosi*) [I].
- **Use:** Shades of degree and certainty. Register: neutral; *akosi* colloquial.
- **Pitfalls:** degree words stacked (*úplne*, *celkom*); certainty markers chosen by the native equivalent.
- **Teach and prove:** order markers on a scale (recognition); choose the marker that fits a stated degree (recall); a spoken or written reply in which the AI rubric checks that two claims are modified to the asked degree (productive). Mastery: that reply.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `genre-conventions`
- **Form:** genre templates.
- **Use:** Reports, reviews, official letters. Register: genre norms.
- **Pitfalls:** conventions of the native language's genres carried over; informal openings in official letters.
- **Teach and prove:** genre writing. Mastery: conventional texts.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `managing-online-friction`
- **Form:** de-escalation by citation form (*chápať*, *vyjadriť sa*, *vrátiť sa k*), boundary setting with *nesúhlasiť* + *ale*, moving to private messages [I].
- **Use:** Online conflict. Register: tactful; *vy* with strangers.
- **Pitfalls:** answering emotion with argument; *ty* to strangers; moving to private messages too late.
- **Teach and prove:** rate replies in a real thread as escalating or calming (recognition); frame recall; a Text task answering a hostile comment, graded by the AI rubric for acknowledgement, a boundary and no insult (productive). Mastery: that reply.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `self-repair-and-restructuring`
- **Form:** repair markers (*teda*, *čiže*, *alebo skôr*, *lepšie povedané*, *vlastne*) [I].
- **Use:** Smooth restructuring. Register: spoken.
- **Pitfalls:** stopping and restarting the sentence instead of repairing it; English repair markers.
- **Teach and prove:** spot repairs in real clips (recognition); marker recall; a spoken scene in which the AI rubric credits a repair with a marker after a change of plan (productive). Mastery: that scene.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `social-meaning-of-variation`
- **Form:** regional, urban, standard.
- **Use:** What forms signal. Register: respectful.
- **Pitfalls:** regional forms judged by the learner's own norms; stereotypes repeated.
- **Teach and prove:** discussion. Mastery: explains variation.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `institutional-and-diplomatic-register`
- **Form:** legal formulas.
- **Use:** Institutions, law, diplomacy. Register: formal.
- **Pitfalls:** everyday words where legal formulas are fixed; formulas calqued from English.
- **Teach and prove:** document reading. Mastery: understands and writes.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

### `cross-cultural-mediation`
- **Form:** mediation frames.
- **Use:** Mediating between communities. Register: sensitive.
- **Pitfalls:** one community's view presented as neutral; sensitive terms used without checking.
- **Teach and prove:** mediation tasks. Mastery: effective mediation.
- **Sources:** CEFR can-do layer (shared id) [V-doc: `docs/curriculum/can-do.md`]; map row and contrast notes [V-doc: `docs/curriculum/sk.md`]; Slovak forms named here [I]; Pitfalls line added at the migration [I]

---

## Sources

Opened at the source on 9 December 2026 [V]: the frequency, licence and lemmatiser pages listed in
`docs/curriculum/frequency/sk.md` (Sources), and at the migration the JIPA illustration of Slovak
(Hanulíková and Hamann 2010) listed in `docs/curriculum/phonology/sk.md`.

Okiri documents [V-doc]:
- `docs/curriculum/sk.md` (the map), `docs/curriculum/can-do.md`, `docs/languages/STANDARD.md`
  (the standard), `docs/curriculum/notes/README.md` (the interim standard)
- `docs/languages/sk.md` (§0 vendors, §1 dialect, §2 frequency plan and engine notes, §9 sources)
- `docs/content-sources/by-language/slavic-greek-turkish.md` (Slovak section)
- `docs/vocabulary-frequency-plan.md` §1 (licence reasoning, share-alike)
- `ios/Okiri/Services/MasteryRule.swift` (`missingProof`), `ios/Okiri/Models/ConceptTaxonomy.swift`

Reference descriptions named but not opened [I]: *Morfológia slovenského jazyka* (MSJ, 1966);
Pauliny, *Slovenská gramatika*; *Pravidlá slovenského pravopisu* (PSP, 2013); *Krátky slovník
slovenského jazyka* (KSSJ); Kráľ, *Pravidlá slovenskej výslovnosti*; Slovake.eu level contents;
Comenius University certificate requirements.
