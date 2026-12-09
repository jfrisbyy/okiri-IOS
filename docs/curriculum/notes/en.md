# English (en): grammar and usage notes

```gate
language: en
concepts: 247
written_by: workflow notes agents, 2026-12-09
```

This file holds one grammar and usage entry per concept of the English map
(`docs/curriculum/en.md`), in map order and grouped by level, in the format of
`docs/languages/STANDARD.md` §2.2: Form, Use, Pitfalls (with the native languages es, zh-Hans, hi,
pt-BR and fr in mind), Teach and prove, and Sources. It was written by AI notes agents on
9 December 2026 from the references listed in the map's §7 (source keys such as EGP, EVP, PEU,
LE, H&F, CI, Celce, Roach, Wells, Biber et al., Quirk et al., Pullum & Huddleston, LFC, Kachru and
Coxhead, as in the map); these are cited from the writers' knowledge ([I]) unless an entry says
otherwise. The map and its contrast notes are cited as [V-doc]. Every factual claim carries an
evidence tag: [V] verified today with the source named, [V-doc] taken from an Okiri doc, [V-att]
attested in a named corpus, [I] the writer's own knowledge, not verified. No native speaker has
checked this file; [I] claims should be reviewed before they are treated as settled.
Target-language material is limited to labels, morphemes, function words and single forms; there
are no invented example sentences.

**Changes, 2026-12-09, review resolution** (`docs/curriculum/reviews/en.md`). Three entries added
(`capitals-and-punctuation` moved to A1 with the map; new `noun-modifiers-and-compounds`,
`two-object-verbs`, `aspirated-voiceless-stops` at A2); every pronunciation entry's proof made
receptive or isolated-word, as the phonology file's Scoring fields allow (D8); invented clauses and
clause-length formulas replaced by labels; native-language contrast errors corrected.

**Evidence in the B2–C2 Pitfalls fields.** Native-language claims there are [I] (Swan & Smith 2001
and the writers' knowledge) unless another tag is given; the tag is written at the end of each
such field.

**Sources fetched in the evidence pass (2026-12-09).** Wikipedia, "Lingua Franca Core", raw text, https://en.wikipedia.org/w/index.php?title=Lingua_Franca_Core&action=raw (a secondary summary of Jenkins 2002, pp. 96–98: core and non-core features); Wikipedia, "English phonology", https://en.wikipedia.org/w/index.php?title=English_phonology&action=raw (used only through `phonology/en.md`). The English Grammar Profile and English Vocabulary Profile (https://www.englishprofile.org/) could not be read (see `reviews/en.md`), so every EGP, EVP, PEU, H&F, CI and LE citation in this file stays [I].

**Item types and fallbacks.** The engine today has choose-the-form, typed fill-blank, transform,
translate, Say-it with transcript grading, the scene judge and the mediation format (STANDARD
§2.2; `curriculum-map.md` §3 step 0) [V-doc]. Where a Teach and prove field names a type the engine
does not have, the item is built today as its fallback, and the proof counts on the fallback:
- reorder-the-words, reorder events or a paragraph → **choose the correctly ordered version**;
- dictation, listen-and-type → **typed fill-blank from audio**;
- sorting, register-sort, sort by meaning → **choose-the-form per item**;
- spot-the-error, spot-and-fix, proofread → **choose the correct version**, or a transform that
  corrects one cued error;
- rank by politeness, directness or intensity → **choose the most / least polite (direct,
  intense) of three**;
- map-based items → **choose-the-form with a picture**;
- pitch display → none (Say-it stays practice; the proof is the hear-and-choose item).
Engine needs, for the owner to schedule or drop (map judgement call 13): reorder, dictation,
sorting, spot-the-error, ranking and pitch display item types.

## A1

### `be-forms`
- **Form:** Present forms *am*, *is*, *are*, with the contractions *'m*, *'s*, *'re* after pronouns and the negative contractions *isn't*, *aren't* (there is no standard contracted *amn't*; the first person uses *'m not*). The complement is an adjective, a noun phrase, a number for age, or a place phrase.
- **Use:** Identity, job, nationality and origin (*from*), age (be + number, optionally + *years old*), feelings and physical states (*hungry*, *cold*, *tired* are adjectives taking *be*), and location. The verb is never left out before an adjective or a place, and contractions are the norm in speech and informal writing.
- **Pitfalls:** zh-Hans speakers drop *be* before adjectives (Mandarin adjectives are predicates) and insert it before lexical verbs. es, pt-BR and fr speakers use *have* for age and for hunger, thirst, cold and fear (models *tener*, *ter*, *avoir*). All groups mismatch person (*is* with *you* or *they*) in early output.
- **Teach and prove:** Choose-the-form (*am*/*is*/*are*), typed fill-blank, Say-it of a self-introduction turn, scene target (say who and where you are). One productive use = a correctly formed *be* clause with an adjective, age or place complement in a typed or spoken free answer (contraction optional).
- **Sources:** EGP, A1 statements on *be* [I]; PEU, entry on *be* [I]; LE, Chinese and Spanish chapters [I]; contrast notes zh-Hans and es in `docs/curriculum/en.md` §5 [V-doc].

### `obligatory-subject-dummy-it`
- **Form:** Every finite clause has an overt subject; imperatives are the only routine exception. Empty *it* (*it's*) fills the subject slot for weather (*rain*, *snow* used as verbs), clock time, days and dates, distance and temperature.
- **Use:** A structural requirement, not a choice of emphasis: English cannot show the subject through the verb ending, so the pronoun is always said. Empty *it* has no meaning and cannot be stressed.
- **Pitfalls:** es and pt-BR speakers drop subject pronouns (pro-drop) and omit *it* entirely; es and fr speakers calque weather expressions with *make* or *do* (*hace frío*, *il fait froid*). zh-Hans speakers drop subjects recoverable from context (topic drop). hi speakers may drop pronouns recoverable from context [I].
- **Teach and prove:** Typed fill-blank inserting the missing subject, transform (add *it* to a weather or time prompt), scene target (say the weather). One productive use = a weather, time or distance clause with an overt *it* in a free answer.
- **Sources:** PEU, entries on *it* as preparatory subject [I]; LE, Spanish, Portuguese, Hindi and Chinese chapters [I]; contrast notes es and pt-BR in `docs/curriculum/en.md` §5 [V-doc].

### `subject-object-pronouns`
- **Form:** Subject / object pairs: *I*/*me*, *you*/*you*, *he*/*him*, *she*/*her*, *it*/*it*, *we*/*us*, *they*/*them*. Object forms follow verbs and prepositions; *it* for things and animals in general, *he*/*she* only for people (and pets by choice); *they* for any plural and, as singular *they*, for a person whose gender is unknown or not binary (recognition at A1).
- **Use:** Replacing nouns already mentioned. Nouns for things have no gender, so the pronoun depends on the referent, never on a grammatical gender. Object forms after *be* and after *than* (*me*) are standard in speech.
- **Pitfalls:** fr, es and pt-BR speakers refer to things with *he*/*she* following the grammatical gender of their own noun. zh-Hans speakers slip between *he* and *she* in speech (one spoken third-person form, *tā*); hi speakers do the same, since Hindi third-person pronouns (*vah*, *ve*) do not mark gender [I]. Romance speakers put object pronouns before the verb (clitic order).
- **Teach and prove:** Choose-the-form, transform (replace a noun with a pronoun), typed fill-blank. One productive use = a correct subject or object pronoun, with the right gender for a person and *it* for a thing, in a free typed or spoken answer.
- **Sources:** EGP, A1 personal pronouns [I]; PEU, entries on personal pronouns and singular *they* [I]; contrast notes zh-Hans in `docs/curriculum/en.md` §5 [V-doc].

### `svo-word-order`
- **Form:** Subject + verb + object, fixed. Adverbials normally follow the object, with manner before place before time at the end of the clause; an adverb does not come between a verb and its direct object. A time phrase may also open the clause.
- **Use:** Word order, not endings, shows who does what to whom, so it cannot be varied for emphasis as freely as in Spanish or Hindi.
- **Pitfalls:** hi speakers produce verb-final order (Hindi is SOV with postpositions). zh-Hans speakers put time and place before the verb. es, pt-BR and fr speakers put an adverb between verb and object (the *like very much* + object pattern) and place pronoun objects before the verb.
- **Teach and prove:** Choose the correctly ordered version (reorder-the-words once built), translate, typed answers checked for order. One productive use = a typed clause with subject, verb, object and a final time or place phrase in the right order.
- **Sources:** CI, A1 word order [I]; PEU, entries on word order and adverb position [I]; LE, Hindi and Chinese chapters [I]; contrast notes hi and zh-Hans in `docs/curriculum/en.md` §5 [V-doc].

### `articles-a-an-the`
- **Form:** *a* before a consonant sound, *an* before a vowel sound: the choice follows pronunciation, not spelling (*an hour*, *a university*, *an MBA*). *the* is pronounced with schwa before consonant sounds and commonly with a FLEECE vowel before vowel sounds, a tendency rather than a strict rule [I].
- **Use:** *a*/*an* for one of a class, a first mention, and jobs or roles after *be*; *the* for something already mentioned, known from the situation, or unique (*sun*, *moon*, *internet*). Singular countable nouns almost always need a determiner.
- **Pitfalls:** zh-Hans and hi speakers omit articles (neither language has them; hi speakers may use *one* for *a*, from *ek*); this is the most persistent article error up to C1. es, pt-BR and fr speakers omit *a* before a job after *be* (their languages use no article there). All groups choose *a*/*an* by spelling.
- **Teach and prove:** Choose-the-form (*a*, *an*, *the*, no article), typed fill-blank, Say-it of a job statement. One productive use = a correct article (not cued by the item) in a noun phrase within a free typed answer.
- **Sources:** EGP, A1 articles [I]; H&F, article errors as criterial features [I]; PEU, entries on articles and *a*/*an* [I]; contrast notes hi and zh-Hans in `docs/curriculum/en.md` §5 [V-doc].

### `plural-s-and-irregular-plurals`
- **Form:** Regular *-s*; *-es* after *s*, *ss*, *sh*, *ch*, *x*, *z* (*buses*, *boxes*, *watches*); consonant + *y* becomes *-ies* (*cities*) but vowel + *y* keeps *-s* (*days*); some *-f*/*-fe* nouns take *-ves* (*knives*, *leaves*, *wives*; but *roofs*); some *-o* nouns take *-es* (*potatoes*, *tomatoes*; but *photos*, *pianos*). Frequent irregulars: *men*, *women*, *children*, *people*, *feet*, *teeth*, *mice*; zero plurals *sheep*, *fish*, *deer*.
- **Use:** Any count noun referring to more than one, including after numbers above one and after *these*, *those*, *many*. *people* is the normal plural of *person*.
- **Pitfalls:** zh-Hans speakers omit *-s*, especially after a number (Mandarin marks no plural and counts with measure words). All groups regularise irregulars or double-mark them (*childrens*, *peoples*, *womens*). fr speakers, whose plural *-s* is usually silent, write it but drop it in speech.
- **Teach and prove:** Typed fill-blank (number + noun), choose-the-form for irregulars, transform singular to plural. One productive use = a correct regular or irregular plural after a number or a plural determiner in a free answer.
- **Sources:** EGP, A1 noun plurals [I]; PEU, entry on plurals [I]; contrast notes zh-Hans in `docs/curriculum/en.md` §5 [V-doc].

### `zero-article-generic`
- **Form:** No article with plural count nouns and uncountable nouns used in a general sense (*dogs*, *music*, *coffee*), contrasted with *the* + noun for a specific set. The same zero article covers languages, school subjects, most sports and meals named in general.
- **Use:** Talking about things in general, as after *like*, *love*, *hate* and in generalisations. *the* + plural signals a specific, identifiable group.
- **Pitfalls:** es, pt-BR and fr speakers add *the* for general meaning (their languages use the definite article generically and after *gustar*, *gostar de*, *aimer*). hi and zh-Hans speakers may overuse *the* once they learn it (overcorrection) [I].
- **Teach and prove:** Choose-the-form (*the* vs no article), translate a liking statement, typed fill-blank. One productive use = a general statement or liking statement with a generic plural or uncountable noun and no article, in a free answer.
- **Sources:** PEU, entries on articles with generalisations [I]; LE, Spanish, Portuguese and French chapters [I]; contrast notes es, pt-BR and fr in `docs/curriculum/en.md` §5 [V-doc].

### `present-simple`
- **Form:** The base form for *I*, *you*, *we*, *they* and plural nouns; the third singular takes *-s* (`third-person-s`). Negatives and questions use *do* (`do-support-questions-negation`). Typical time words: *every*, *usually*, *always*, *never*, *on* + day.
- **Use:** Habits and routines, permanent facts and states, likes and dislikes. It is not used for an action in progress at this moment (`present-continuous`), and not for duration up to now (`present-perfect-for-since-just-yet`, B1).
- **Pitfalls:** es, pt-BR and fr speakers use it for actions happening now, since their simple present covers both meanings. zh-Hans speakers leave verbs unmarked and rely on time words. hi speakers' Indian English input may use the continuous for habits [I].
- **Teach and prove:** Choose-the-form (base form vs *-s* form), a time-word-cued routine fill-blank (*every*, *usually*), Say-it of a routine; the simple/continuous contrast is left to `present-simple-vs-continuous` (A2). One productive use = a correct present simple clause about a habit or fact (non-third-person; the *-s* is proved under `third-person-s`).
- **Sources:** EGP, A1 present simple [I]; CI, A1 [I]; PEU, entry on present simple [I].

### `third-person-s`
- **Form:** *-s* after *he*, *she*, *it*, singular nouns and singular pronouns such as *everyone*; *-es* after sibilants and after *o* (*watches*, *goes*, *does*); consonant + *y* becomes *-ies* (*studies*; but *plays*). Irregular *has*. *does* and *says* change their vowel (*does* with STRUT, *says* with DRESS). Modals (*can*, *must*, *will*) never take *-s*.
- **Use:** Obligatory agreement in the present simple; it carries no meaning of its own, which is why it is dropped even by advanced learners.
- **Pitfalls:** All five groups drop it; zh-Hans speakers most (no verb agreement in Mandarin), and H&F name it a persistent criterial error. Over-application: *-s* on modals (*cans*), after *does* or *doesn't* (*does he likes*), and on verbs with plural subjects. hi marks person and number on the auxiliary (*hū̃*/*hai*/*haĩ*) and gender on the participle; the English *-s* on lexical verbs alone is still dropped [I].
- **Teach and prove:** Transform (*I* → *she*), typed fill-blank, choose-the-form, Say-it about a third person's routine. One productive use = a correctly inflected third-person present verb in a free typed or spoken answer where the item does not cue the person.
- **Sources:** EGP, A1 present simple [I]; H&F, third-person *-s* as a criterial error [I]; contrast notes zh-Hans in `docs/curriculum/en.md` §5 [V-doc].

### `be-questions-negatives`
- **Form:** Yes/no questions invert *be* and the subject (*am I*, *is she*, *are you*). Negatives put *not* after *be*: *'m not*, *isn't*/*'s not*, *aren't*/*'re not*. No *do* with *be*. *aren't I* is the first-person negative question form, used in tags (B1) and in negative questions (B1, `negative-questions-and-answers`); *amn't* is not standard.
- **Use:** Asking about identity, state and place, and denying them. The full form *is not* is emphatic or formal.
- **Pitfalls:** Once *do* is learnt, all groups over-apply it (*do you are*, *does she is*). zh-Hans speakers keep statement order and add a question particle or rely on intonation; es, pt-BR and fr speakers keep statement order with rising intonation (an informal option in English too, but not the default form taught).
- **Teach and prove:** Transform (statement to question, positive to negative), choose-the-form, Say-it. Declarative and echo questions (statement order + rise) are taught here for recognition only (map, shared `question-intonation` row). One productive use = a correctly inverted *be* question or a correct *be* negative in a free answer.
- **Sources:** EGP, A1 questions and negatives with *be* [I]; PEU, entry on questions [I].

### `do-support-questions-negation`
- **Form:** *do*/*does* + subject + base verb for yes/no questions; *don't*/*doesn't* + base verb for negatives. The third-person *-s* moves to *does*, so the main verb stays bare. Not used with *be*, modals, or (in GA) with *have got*.
- **Use:** The only standard way to ask or deny with a lexical verb in the present simple; its past is *did* (A2). *do* also works as a main verb (*do* + *do*), which learners find confusing.
- **Pitfalls:** All five groups: es and pt-BR speakers ask by intonation and negate with *no*/*não* before the verb (*I no like*); fr speakers use *est-ce que* or intonation and two-part negation (*I not like*); zh-Hans speakers use a final particle or A-not-A; hi speakers use initial *kyā* with statement order. Double marking (*does she likes*) and *he don't* (dialectal, marked as not standard GA).
- **Teach and prove:** Transform (statement to question and to negative), typed fill-blank of the auxiliary, Say-it question to a partner. One productive use = an unprompted question or negative with *do*/*does* + base verb in a free answer.
- **Sources:** EGP, A1 *do* questions and negatives [I]; `launch-languages.md` §3.4 (via the map) [V-doc]; LE, all five chapters [I]; contrast notes for all five in `docs/curriculum/en.md` §5 [V-doc].

### `wh-questions`
- **Form:** Question word + auxiliary (*do*, *does*, *is*, *are*, *can*) + subject + main verb. Question words: *what*, *where*, *when*, *who*, *why*, *which*, *how* (*whose* comes with `possessive-pronouns`, A2), and *how* combinations: *how old*, *how much*, *how many*, *how long*, *how far*, *how often*. Age is asked with *how old* + *be*.
- **Use:** Open questions for information. Questions where the wh-word is the subject take no auxiliary (`subject-object-questions`, B1).
- **Pitfalls:** hi and zh-Hans speakers leave the question word in place; Indian English commonly keeps statement order in direct questions; feedback follows the per-feature list of map judgement call 2 (proposed: error before C1, explained as a variety feature at C1). es, pt-BR and fr speakers drop the auxiliary and calque age (*how many years* + *have*). fr speakers calque *quel âge* as *what age*.
- **Teach and prove:** Transform (answer → question), choose-the-form, scene target (ask for price, time, place). One productive use = a well-formed wh-question with auxiliary inversion in a free answer.
- **Sources:** EGP, A1 wh-questions [I]; CI [I]; contrast notes hi in `docs/curriculum/en.md` §5 [V-doc].

### `short-answers`
- **Form:** *yes*/*no* + subject pronoun + the auxiliary of the question: *do*/*don't*, *does*/*doesn't*, *am*/*'m not*, *is*/*isn't*, *are*/*aren't*, *can*/*can't* (later *did*, *have*, *will*). Positive short answers are never contracted (no *'m* or *'s* at the end).
- **Use:** The normal, polite reply to a yes/no question; a bare *yes* or *no* can sound curt, and repeating the main verb sounds unnatural.
- **Pitfalls:** zh-Hans speakers answer by repeating the verb (Mandarin has no all-purpose yes); hi speakers use a bare *yes*/*no* or the full sentence. All groups contract the positive (*'m* at the end) or use the wrong auxiliary (*yes, I do* to a *be* question).
- **Teach and prove:** Choose-the-form (match the auxiliary), Say-it reply in dialogue. One productive use = a short answer whose auxiliary and pronoun match the question, in a dialogue turn.
- **Sources:** EGP, A1 short answers [I]; LE, Chinese and Hindi chapters [I]; contrast notes zh-Hans in `docs/curriculum/en.md` §5 [V-doc].

### `there-is-there-are`
- **Form:** *there is* / *there's* + singular or uncountable noun; *there are* + plural; questions *is there*, *are there*; negatives *there isn't* (+ *a*/*any*), *there aren't* (+ *any*). Agreement follows the noun after the verb. *there's* + plural is common in casual speech (recognition only).
- **Use:** Saying that something exists or is in a place, typically introducing new, indefinite things; a known, definite thing is located with *be* instead.
- **Pitfalls:** pt-BR speakers (*tem*) and zh-Hans speakers (*yǒu*) use *have* for existence. es speakers (*hay*, one form) and fr speakers (*il y a*) do not make the singular/plural choice; fr speakers may calque *it has*. hi speakers use *be* with the place first and may omit *there* [I].
- **Teach and prove:** Choose-the-form (*is*/*are*), scene target (describe a room or a street), typed fill-blank. One productive use = an existential clause with correct agreement in a free description.
- **Sources:** EGP, A1 *there is*/*there are* [I]; contrast notes pt-BR and zh-Hans in `docs/curriculum/en.md` §5 [V-doc].

### `have-for-possession`
- **Form:** *have*/*has*; questions and negatives with *do* in GA. *have got* (*'ve got*, *'s got*) is the common informal British form and also frequent in informal American speech [I]; it is taught for recognition, with its questions formed by inversion (*have you got*). Age uses *be*, never *have*.
- **Use:** Possession, family members, physical features, illnesses and appointments. *have* also works as a light verb (*have breakfast*), covered under `common-verbs`.
- **Pitfalls:** es, pt-BR and fr speakers use *have* for age (*tener*, *ter*, *avoir*). pt-BR and zh-Hans speakers use *have* for existence (see `there-is-there-are`). Mixed forms (*do you have got*). hi speakers may produce the continuous with possession (Indian English pattern), marked "in American English" (map judgement).
- **Teach and prove:** Choose-the-form (*has*/*have*), translate an age statement, typed fill-blank. One productive use = a possession clause with correct *has*/*have*, or an age stated with *be*, in a free answer.
- **Sources:** EGP, A1 *have* [I]; PEU, entries on *have* and *have got* [I]; contrast notes es and pt-BR in `docs/curriculum/en.md` §5 [V-doc].

### `possessive-determiners`
- **Form:** *my*, *your*, *his*, *her*, *its*, *our*, *their*. Chosen by the owner (*his* for a male owner, *her* for a female one), never by the thing owned; no article before them. *its* (possessive) vs *it's* (*it is*), and *their* vs *there* and *they're*, are spelling traps.
- **Use:** Ownership and relationships; English also uses them with body parts and clothing where Romance languages use an article.
- **Pitfalls:** es (*su*), pt-BR (*seu*/*sua*) and fr (*son*/*sa*) speakers choose by the thing owned or cannot choose at all, giving *his*/*her* confusion. pt-BR speakers add an article before the possessive. zh-Hans and hi speakers carry spoken *he*/*she* confusion into *his*/*her*. All groups write *it's* for *its*.
- **Teach and prove:** Choose-the-form, typed fill-blank from a family picture, scene target. One productive use = a correct *his*/*her*/*their* chosen by the owner in a free description.
- **Sources:** EGP, A1 possessive adjectives [I]; LE, Spanish, Portuguese and French chapters [I]; contrast notes es, pt-BR and fr in `docs/curriculum/en.md` §5 [V-doc].

### `possessive-s`
- **Form:** Owner noun + *'s* (*children's*, *people's*, irregular plurals included); regular plurals in *-s* take only an apostrophe (*parents'*); names ending in *s* take *'s* or *'* (both accepted). Pronounced like the plural *-s* (`s-ending-pronunciation`).
- **Use:** Mainly for people, animals, organisations and time expressions; for things, *of* is usual (*the end of* + noun). The owner comes first, unlike in an *of* phrase.
- **Pitfalls:** es, pt-BR and fr speakers use *of* + owner for people (the *de* construction). zh-Hans speakers have the same order (*de*) but drop *'s*. All groups misplace the apostrophe or use *'s* for plurals.
- **Teach and prove:** Transform (an *of* phrase with a person into *'s*), choose-the-form (*'s* vs *s'*), typed fill-blank. One productive use = a correct *'s* or *s'* form in a free answer about family or belongings.
- **Sources:** EGP, A1 possessive *'s* [I]; PEU, entry on possessive *'s* [I].

### `demonstratives-this-that`
- **Form:** *this* (singular, near), *these* (plural, near), *that* (singular, far), *those* (plural, far); used as determiners and as pronouns, and *one*/*ones* as a substitute after them and after adjectives (*this one*, *the red one*), taught as a chunk at A1–A2 (the full substitution system is `ellipsis-and-substitution`, C1). *this* also introduces people and oneself on the phone. *this* (KIT vowel) and *these* (FLEECE vowel) differ in vowel and final consonant.
- **Use:** Pointing in space and time, and referring back (*that*) or forward (*this*) in discourse.
- **Pitfalls:** es and pt-BR speakers map a three-way system (*este*/*ese*/*aquel*, *este*/*esse*/*aquele*) onto two terms. fr speakers have no near/far default (*ce*, *cette*) and overuse *this*. zh-Hans speakers keep the singular form before plural nouns (no number on *zhè*/*nà*). es, pt-BR and fr speakers merge *this*/*these* in pronunciation (`vowel-length-and-quality`).
- **Teach and prove:** Choose-the-form with near/far pictures, scene target (point at items in a shop). One productive use = a demonstrative with the right number and distance in a free answer.
- **Sources:** EGP, A1 demonstratives [I]; PEU, entry on *this* and *that* [I].

### `adjective-before-noun`
- **Form:** Attributive adjectives go before the noun; predicative adjectives follow *be*, *look*, *seem*, *feel*. No plural, gender or case ending ever. A few adjectives are predicative only (*afraid*, *alone*, *asleep*, *awake*), recognition at A1.
- **Use:** Describing people, things and places. Several adjectives stack in a fixed order (`adjective-order`, B1).
- **Pitfalls:** es, pt-BR and fr speakers place the adjective after the noun and add a plural *-s* to it. hi speakers inflect adjectives for gender and number in Hindi and may overgeneralise *-s* [I]. zh-Hans speakers may insert *be* or a linking element where Mandarin uses *de* [I].
- **Teach and prove:** Transform (noun + adjective prompt into an English phrase), translate, typed fill-blank. One productive use = an adjective + noun phrase in the right order with no added ending, in a free answer.
- **Sources:** EGP, A1 adjectives [I]; contrast notes es and fr in `docs/curriculum/en.md` §5 [V-doc].

### `can-ability`
- **Form:** *can* + base verb; negative *can't* / *cannot* (written as one word); questions by inversion (*can you*). No *-s*, no *to*, no *do*. Positive *can* is normally weak (schwa) and *can't* strong, so listeners rely on the vowel and stress; GA *can't* has the TRAP vowel, Southern British the PALM vowel.
- **Use:** Ability, possibility and permission (informal). *could* for past ability and polite requests comes at A2 (`would-like-and-could`).
- **Pitfalls:** All groups add *to*, *-s* or *do* (*can to*, *cans*, *do you can*). fr speakers transfer the *savoir*/*pouvoir* split for skills; zh-Hans speakers transfer the *huì*/*néng*/*kěyǐ* split [I]. All groups mishear *can* vs *can't*.
- **Teach and prove:** Choose-the-form, Say-it (what you can and can't do), hear-and-choose *can*/*can't* (choose-the-form from audio). One productive use = *can* or *can't* + bare verb in a free answer.
- **Sources:** EGP, A1 *can* [I]; PEU, entry on *can* and *could* [I].

### `imperatives`
- **Form:** Base verb with no subject; negative *don't* + base verb; *let's* + base verb for a suggestion including the speaker (negative *let's not*). *please* at the start or end softens it.
- **Use:** Instructions, directions, recipes, warnings and invitations (*come in*). For requests to strangers a bare imperative can sound abrupt even with *please* (`polite-requests`, A2).
- **Pitfalls:** es, pt-BR and fr speakers negate with *no* or *not* alone (*no touch*). All groups add *to* (*let's to go*, *don't to*). hi speakers come from a system of graded imperatives (familiar to respectful forms) and English offers no verb form for respect, so they may sound blunt [I].
- **Teach and prove:** Transform (sentence to instruction), scene target (give directions), choose-the-form. One productive use = a correct positive or *don't* imperative in a scene.
- **Sources:** EGP, A1 imperatives [I]; PEU, entry on imperatives [I].

### `prepositions-of-place`
- **Form:** *in*, *on*, *at*, *under*, *next to*, *between*, *behind*, *in front of*, *near*, *opposite* (BrE) / *across from* (GA). *at* for points and locations of activity (*at home*, *at work*, *at the station*); *in* for enclosed spaces, cities and countries; *on* for surfaces, floors, and streets in GA (*on* + street name; BrE also *in*).
- **Use:** Saying where people and things are. The choice is partly a matter of how the place is conceived (point, surface, container), so some uses are learnt as chunks.
- **Pitfalls:** es (*en*), pt-BR (*em*) and fr (*à*, *dans*, *en*) speakers spread one preposition over *in*/*on*/*at*. hi speakers have postpositions (*mẽ*, *par*), with *par* covering both *on* and *at* [I]. zh-Hans speakers transfer the frame *zài* + noun + locative word and may drop the preposition.
- **Teach and prove:** Choose-the-form from a picture, scene target (where is X), typed fill-blank. One productive use = a correct preposition in a location phrase in a free answer.
- **Sources:** EGP, A1 prepositions of place [I]; CI [I]; PEU, entries on *at*, *in* and *on* [I].

### `in-on-at-time`
- **Form:** *at* + clock time, *night*, *noon*, and *the weekend* (BrE; GA *on the weekend*); *on* + days and dates; *in* + months, years, seasons, centuries and *the morning*, *the afternoon*, *the evening*. No preposition before *next*, *last*, *this*, *every*, *today*, *tomorrow*, *yesterday*. Single forms for periods: *for* + a length of time (duration) vs *during* + a named period (within it); *while* + a clause is in `past-continuous` (A2).
- **Use:** Placing events in time; *in* + a period can also mean "after" (*in* + duration), introduced here for recognition.
- **Pitfalls:** es (*en*), pt-BR (*em*) and fr (*en*, *à*) speakers generalise one preposition. fr and pt-BR speakers use an article with days (*le lundi*, *na segunda*) and may produce *the* + day. All groups add a preposition before *next* or *last*. es, pt-BR and fr speakers use *during* for *for* (one word, *durante*, *pendant*, covers both) [I: Swan & Smith 2001].
- **Teach and prove:** Choose-the-form (*at*/*on*/*in*/*for*/*during*/none), typed fill-blank, scene target (make an appointment). One productive use = a correct preposition, or a correct zero preposition, in a free time phrase.
- **Sources:** EGP, A1 prepositions of time [I]; PEU, entry on *at*, *in* and *on* (time) [I].

### `present-continuous`
- **Form:** *am*/*is*/*are* + verb-*ing*. Spelling: drop a silent *-e* (*making*); double a final consonant after a single stressed short vowel (*sitting*, *running*; GA *traveling* vs BrE *travelling*); *-ie* becomes *-ying* (*lying*); *-ee* keeps both letters (*seeing*).
- **Use:** Actions in progress now and temporary situations around now. Contrast with the present simple is taught at A2 (`present-simple-vs-continuous`); state verbs resist it (`stative-verbs`).
- **Pitfalls:** zh-Hans speakers omit *be* (*-ing* alone), since Mandarin marks progressive with a particle. fr has no grammaticalised progressive; *être en train de* is marked and much rarer than English *be* + *-ing*, so fr speakers use the simple present for now [I]. es and pt-BR speakers have *estar* + gerund but use it less, and also drop *be*. All groups misspell *-ing* forms.
- **Teach and prove:** Scene target (describe what people in a picture are doing), typed fill-blank, choose-the-form. One productive use = a correct *be* + *-ing* form for a current action in a free answer.
- **Sources:** EGP, A1 present continuous [I]; PEU, entries on present progressive and *-ing* spelling [I].

### `countable-uncountable-some-any`
- **Form:** Uncountable nouns take no *a*/*an*, no plural and a singular verb: *water*, *money*, *bread*, *rice*, *music*, *information*, *advice*, *furniture*, *luggage*, *news*, *homework*. Counting uses a container or unit (*a piece of*, *a bottle of*, *a cup of*). *some* in positive statements and in offers and requests; *any* in questions and negatives.
- **Use:** Shopping, food and quantities. Some nouns are both (*coffee*: a drink vs the substance; *chicken*: animal vs meat).
- **Pitfalls:** fr speakers pluralise *information*, *advice*, *luggage*, *furniture* (*informations*, *conseils*, *bagages*, *meubles*); es and pt-BR speakers do the same (*informaciones*, *consejos*, *muebles*; *informações*, *conselhos*, *móveis*). zh-Hans speakers have no count/mass split in the noun (classifiers do that work). hi speakers meet pluralised uncountables (*informations*, *furnitures*, *advices*) as a frequent Indian English feature; feedback follows map judgement call 2 (proposed: error before C1) [I]. All groups use *any* in positive statements meaning "some" or *some* in negatives.
- **Teach and prove:** Choose-the-form (*a*/*some*/*any*, singular/plural), typed fill-blank, scene target (shopping list). One productive use = an uncountable noun used without plural or *a*/*an*, or a correct *some*/*any* choice, in a free answer.
- **Sources:** EGP, A1 countable and uncountable nouns, *some* and *any* [I]; PEU, entries on countable and uncountable nouns [I]; contrast notes fr and zh-Hans in `docs/curriculum/en.md` §5 [V-doc].


### `capitals-and-punctuation`
- **Form:** Capitals for *I*, names, nationalities and languages (*English*, *Brazilian*), days and months, titles and the first word of a sentence. The apostrophe for possession and contraction only, never for plurals, and not in *its* (possessive). Quotation marks: GA double quotes with commas and periods inside; BrE often single quotes. Numbers: decimal point, thousands comma. No space before *?*, *!*, *:* or *;*.
- **Use:** Writing forms, messages and texts that look correct.
- **Pitfalls:** es, pt-BR and fr writers use lower case for days, months, languages and nationalities. es writers add opening *¿* and *¡*. fr writers space before *?*, *!*, *:*, *;* and use guillemets. es, pt-BR and fr writers use the decimal comma. hi (Devanagari) and zh-Hans have no case, so capitals are skipped in typing; zh-Hans writers may use full-width punctuation.
- **Teach and prove:** Proofread-and-fix transform items, typed answers graded for capitals and apostrophes with separate feedback. One productive use = a typed answer with all capitals and apostrophes correct.
- **Sources:** Re-levelled A2 → A1 in review (`reviews/en.md`), since A1 proofs grade capitals. PEU, entries on capital letters, apostrophes and punctuation [I]; LE, Spanish, Portuguese and French chapters [I].
### `everyday-vocab`
- **Form:** The highest-frequency words of a first conversation and a classroom: *yes*, *no*, *please*, *thank you*/*thanks*, *sorry*, *excuse me*, *hello*, *bye*, and classroom words (*repeat*, *slowly*, *spell*, *mean*, *understand*). Top of the frequency list; inside the first 500 lemmas of any general list [I].
- **Use:** Opening, keeping and closing simple exchanges; asking for help with the language.
- **Pitfalls:** es and fr speakers use *sorry* and *excuse me* as their *perdón*/*pardon* covers both. zh-Hans and hi speakers may under-use *please* and *thank you* in close relationships, where their languages use fewer explicit thanks [I].
- **Teach and prove:** Say-it, choose-the-meaning, scene target (classroom exchange). One productive use = an unprompted, situation-appropriate use of one of the words in a scene.
- **Sources:** EVP A1 [I]; CEFR Companion Volume A1 descriptors [I]; map A1 vocabulary target in `docs/curriculum/en.md` §1 [V-doc].

### `numbers-time`
- **Form:** Cardinals, ordinals (*first*, *second*, *third*, then *-th*; spellings *fifth*, *ninth*, *twelfth*), *-teen* vs *-ty* (stress on the last vs the first syllable), *hundred*/*thousand* with no plural *-s* after a number; prices in dollars and cents, pounds and pence; clock times digital (*nine fifteen*) and analogue (*past*/*to*; GA also *after*/*of*); *a.m.*/*p.m.*; dates in US order (month/day/year) and UK order (day/month/year), with ordinals spoken; the decimal point and thousands comma.
- **Use:** Prices, times, dates, phone numbers (spoken digit by digit, *oh* for zero), ages.
- **Pitfalls:** All groups confuse *-teen* and *-ty* in listening. es, pt-BR and fr speakers write the decimal comma and the thousands point. All groups misread US dates. hi speakers may group large numbers in lakhs and crores (Indian English, recognition) [I]. zh-Hans speakers count large numbers in units of ten thousand (*wàn*, *yì*), the usual source of errors with *ten thousand*, *a hundred thousand* and *million* [I]. *two hundreds* (plural after a number).
- **Teach and prove:** Typed fill-blank from audio, choose-the-form, scene target (pay, book a time). One productive use = a correctly produced price, time or date in a scene.
- **Sources:** EVP A1 [I]; CEFR A1 descriptors [I]; PEU, entries on numbers and dates [I].

### `family-vocab`
- **Form:** *mother*, *father*, *parents*, *brother*, *sister*, *son*, *daughter*, *husband*, *wife*, *grandparents*, *grandmother*, *grandfather*, *aunt*, *uncle*, *cousin*, *in-laws*; high frequency, EVP A1 [I]. English makes no older/younger distinction for siblings and no maternal/paternal distinction for grandparents, aunts and uncles; *cousin* is gender-neutral.
- **Use:** Introducing family, talking about relationships.
- **Pitfalls:** fr *parents* means both parents and relatives; es *parientes* and pt-BR *parentes* mean relatives: all three give *parents* for relatives. zh-Hans and hi speakers look for a word for older brother or maternal uncle and may add *elder*/*younger*, or use Indian English compounds such as *cousin-brother* (recognised as Indian English) [I].
- **Teach and prove:** Family-tree choose items, typed fill-blank, Say-it about one's family. One productive use = a correct family word in a free description.
- **Sources:** EVP A1 [I]; `false-friends` contrast notes in `docs/curriculum/en.md` §5 [V-doc].

### `food-drink-vocab`
- **Form:** Common foods, drinks and meals (*breakfast*, *lunch*, *dinner*; *supper* regional), menu words; many food nouns are uncountable (*bread*, *rice*, *fruit*, *meat*). GA and BrE pairs: *fries*/*chips*, *chips*/*crisps*, *cookie*/*biscuit*, *check*/*bill* (restaurant). EVP A1 [I].
- **Use:** Ordering, shopping, talking about likes.
- **Pitfalls:** es and pt-BR (*tomar*) and fr (*prendre*) speakers *take* food and drink where English uses *have*, *eat*, *drink*. Plural uncountables (*breads*, *fruits* in general sense) from all groups. *chips* means different things in GA and BrE.
- **Teach and prove:** Picture choose items, scene target (order in a café), typed fill-blank. One productive use = a correct food or drink word with the right countability in a scene.
- **Sources:** EVP A1 [I]; PEU, entry on British and American English [I].

### `home-vocab`
- **Form:** Rooms, furniture and household objects; GA/BrE pairs: *apartment*/*flat*, *closet*/*wardrobe*, *faucet*/*tap*, *yard*/*garden*. Floor numbering: GA *first floor* is the street level, BrE *ground floor*, with *first floor* the one above. EVP A1 [I].
- **Use:** Describing where you live, finding things in a house.
- **Pitfalls:** *furniture* is uncountable for all groups. es, pt-BR and fr floor numbering (*planta baja*, *térreo*, *rez-de-chaussée*) matches BrE, not GA [I].
- **Teach and prove:** Picture choose items, scene target (describe your home), typed fill-blank. One productive use = a correct home word in a free description.
- **Sources:** EVP A1 [I]; PEU, entry on British and American English [I].

### `colors-vocab`
- **Form:** Basic colour terms (*red*, *blue*, *green*, *yellow*, *black*, *white*, *brown*, *gray*/*grey*, *orange*, *pink*, *purple*), *light*/*dark* + colour, and *-ish* (*greenish*). GA spelling *color*, *gray*; BrE *colour*, *grey* (both accepted). EVP A1 [I].
- **Use:** Describing objects and clothes; colour adjectives follow the order rules of `adjective-order` (B1).
- **Pitfalls:** es, pt-BR and fr speakers put the colour after the noun and pluralise it. zh-Hans *hóngchá* ("red tea") is *black tea* in English [I].
- **Teach and prove:** Picture choose items, typed fill-blank. One productive use = a colour adjective before a noun in a free description.
- **Sources:** EVP A1 [I].

### `body-vocab`
- **Form:** Main body parts, irregular plurals *feet*, *teeth*; *hair* is uncountable (*hairs* means individual strands); aches with *-ache* (*headache*, *toothache*, *stomachache*) and *hurt*. EVP A1 [I].
- **Use:** Describing people and saying what hurts.
- **Pitfalls:** es, pt-BR and fr speakers use an article with body parts where English uses a possessive (*my head*), and calque the *doler*/*doer*/*avoir mal* structure. es, pt-BR and fr speakers use plural *hairs* for hair (*cabellos*, *cabelos*, *cheveux*).
- **Teach and prove:** Picture choose items, scene target (at the doctor, A1 level), typed fill-blank. One productive use = a correct body word with a possessive determiner in a free answer.
- **Sources:** EVP A1 [I].

### `clothing-vocab`
- **Form:** Everyday clothes; plural-only nouns *pants* (GA; BrE *trousers*, BrE *pants* = underwear), *jeans*, *shorts*, *glasses*, counted with *a pair of*; sizes (S, M, L; US and UK size systems for recognition); *wear* vs *carry*. EVP A1 [I].
- **Use:** Shopping, describing people.
- **Pitfalls:** All groups produce singular *a pant*, *a jean*. fr *porter* covers wear and carry, es *llevar* likewise, so *carry* appears for *wear*. *pants* differs between GA and BrE.
- **Teach and prove:** Picture choose items, scene target (buy clothes), typed fill-blank. One productive use = a correct clothing word, plural-only nouns with plural agreement, in a scene.
- **Sources:** EVP A1 [I]; PEU, entry on British and American English [I].

### `weather-vocab`
- **Form:** Noun/adjective pairs *sun*/*sunny*, *rain*/*rainy*, *cloud*/*cloudy*, *wind*/*windy*, *snow*/*snowy*, *fog*/*foggy*; *hot*, *warm*, *cool*, *cold*; *rain* and *snow* as verbs; temperatures in Fahrenheit (GA) and Celsius, Fahrenheit for recognition. EVP A1 [I].
- **Use:** Small talk and plans, always with an *it* subject (`obligatory-subject-dummy-it`).
- **Pitfalls:** es and fr speakers calque *make* (*hace calor*, *il fait chaud*); all groups use the noun after *it's* where the adjective is needed (*it's sun*). Fahrenheit numbers misread by all groups.
- **Teach and prove:** Picture choose items, Say-it (today's weather), typed fill-blank. One productive use = a correct *it's* + adjective or *it's* + *-ing* weather clause in a free answer.
- **Sources:** EVP A1 [I].

### `places-town-vocab`
- **Form:** *bank*, *post office*, *pharmacy*/*drugstore* (GA)/*chemist's* (BrE), *supermarket*, *station*, *hospital*, *library*, *bookstore*/*bookshop*, *restaurant*, *park*; common signs: *Open*, *Closed*, *Push*, *Pull*, *Exit*, *Restroom* (GA)/*Toilets* (BrE). EVP A1 [I].
- **Use:** Finding places, reading signs, giving and asking directions.
- **Pitfalls:** *library* vs *bookstore*: es *librería*, pt-BR *livraria*, fr *librairie* are bookshops. pt-BR *puxar* means pull, so *Push* signs mislead pt-BR speakers.
- **Teach and prove:** Sign-reading choose items, picture matching, scene target (find a place). One productive use = a correct place word in a scene.
- **Sources:** EVP A1 [I]; contrast notes `false-friends` pt-BR in `docs/curriculum/en.md` §5 [V-doc].

### `directions-vocab`
- **Form:** *left*, *right*, *straight ahead* (GA)/*straight on* (BrE), *turn*, *corner*, *block* (GA), *traffic light*, *crosswalk* (GA)/*crossing* (BrE), *opposite*/*across from*, *next to*; *on the left*, *at the corner*/*on the corner*. EVP A1 [I].
- **Use:** Asking the way and giving directions with imperatives.
- **Pitfalls:** es and pt-BR speakers say *in the left* (from es *en la izquierda* and colloquial pt-BR *na esquerda*) or *at/to the left* (from *a la izquierda*, *à esquerda*) for *on the left* [I]. Block-based directions are American and unfamiliar to most groups.
- **Teach and prove:** Choose-the-form with a map picture, scene target (give directions), Say-it. One productive use = a correct direction in a scene.
- **Sources:** EVP A1 [I].

### `jobs-vocab`
- **Form:** Common jobs, named with *a*/*an* after *be*; gender-neutral titles preferred in GA: *firefighter*, *police officer*, *flight attendant*, *server*; *actor* increasingly for all genders, *actress* still used. EVP A1 [I].
- **Use:** Introducing yourself and others.
- **Pitfalls:** es, pt-BR, fr, hi and zh-Hans speakers drop *a*/*an* before a job. Romance speakers produce gendered forms by analogy where English has one form.
- **Teach and prove:** Picture choose items, Say-it (what you do), typed fill-blank. One productive use = a job named with the correct article in a free answer.
- **Sources:** EVP A1 [I]; PEU, entry on gender in job titles [I].

### `days-months-seasons`
- **Form:** Days and months, always capitalised; seasons lower case; *fall* (GA) and *autumn* (BrE, also formal GA); abbreviations (*Mon*, *Jan*). EVP A1 [I].
- **Use:** Dates, schedules and appointments, with *on* for days and *in* for months and seasons.
- **Pitfalls:** es, pt-BR and fr speakers write days and months in lower case. fr and pt-BR speakers add an article before days.
- **Teach and prove:** Choose items, typed fill-blank graded for capitals, scene target (make an appointment). One productive use = a correctly capitalised day or month with the right preposition.
- **Sources:** EVP A1 [I]; PEU, entry on capital letters [I].

### `common-adjectives`
- **Form:** High-frequency adjectives in opposite pairs: *big*/*small*, *old*/*new*, *old*/*young*, *good*/*bad*, *hot*/*cold*, *happy*/*sad*, *long*/*short*, *cheap*/*expensive*, *easy*/*difficult*; *very* as the intensifier. EVP A1 [I].
- **Use:** Describing people, things and feelings.
- **Pitfalls:** es, pt-BR and fr speakers add agreement endings or put the adjective after the noun. *old* has two opposites (*new*, *young*).
- **Teach and prove:** Opposite-pair choose items, typed fill-blank. One productive use = a correct adjective in a free description.
- **Sources:** EVP A1 [I].

### `common-verbs`
- **Form:** The most frequent verbs: *be*, *have*, *do*, *go*, *get*, *make*, *take*, *come*, *see*, *know*, *want*, *like*, *eat*, *live*, *work*, *say*; and the light-verb chunks with *have*, *make*, *do*, *get*, *take* (*have breakfast*, *take a shower* (GA; BrE *have a shower*), *make a mistake*, *do homework*). Top 100 lemmas [I].
- **Use:** The core of everyday sentences; light-verb chunks are learnt whole.
- **Pitfalls:** es (*hacer*), pt-BR (*fazer*) and fr (*faire*) speakers merge *make* and *do* (`confusable-verb-pairs`, B1). Romance speakers use *take* for eating and drinking.
- **Teach and prove:** Choose-the-verb in a chunk, typed fill-blank, Say-it about your day. One productive use = a correct verb in a light-verb chunk in a free answer.
- **Sources:** EVP A1 [I]; contrast notes `verb-noun-collocations` es and fr in `docs/curriculum/en.md` §5 [V-doc].

### `alphabet-and-spelling-aloud`
- **Form:** English letter names, especially the vowel letters *A* (FACE vowel), *E* (FLEECE), *I* (PRICE), *O* (GOAT), *U* (with a *y* glide); *G* and *J*; *R*; *Z* is *zee* (GA) or *zed* (BrE, both accepted); *W* is *double u*. Email symbols: *at*, *dot*, *underscore*, *dash*/*hyphen*. *double* for repeated letters is common in BrE; GA speakers often name the letter twice [I].
- **Use:** Spelling names, emails and addresses on the phone and at desks.
- **Pitfalls:** es, pt-BR and fr speakers give *A*, *E*, *I* their own letter names (so *E* sounds like English *A*, *I* like English *E*); fr and es speakers swap *G* and *J*. hi and zh-Hans speakers learn letter names early through school but may use British *zed* [I].
- **Teach and prove:** Typed fill-blank from audio (letters heard, typed), choose-the-letter, Say-it (spell your name), scene target (give an email address). Proof: a heard spelling typed correctly, or a name or email spelled aloud in a scene (letter names transcribe as letters, so the transcript checks them; `phonology/en.md` Scoring). Under D8: practice only (pronunciation concepts do not count for level-up); productive scoring of this feature waits for phone-level (GOP) scoring (`phonology/en.md`, Scoring).
- **Sources:** CI, A1 [I]; CEFR A1 descriptors [I]; map §4 pronunciation notes in `docs/curriculum/en.md` [V-doc].

### `th-sounds`
- **Form:** Voiceless dental fricative (*thin*, *three*, *think*) and voiced dental fricative (*this*, *the*, *they*, *mother*). The voiced one is concentrated in very frequent function words. Usual substitutes: *t*/*d*, *s*/*z*, *f*/*v*.
- **Use:** Intelligibility is little affected (outside the Lingua Franca Core), so the map weights it low in scoring (judgement call 6).
- **Pitfalls:** Peninsular es speakers already have the voiceless sound; Latin American es speakers use *s* or *t*. pt-BR speakers use *t*, *d*, *f* or *s*. fr speakers use *s*, *z* or *f*. hi speakers use dental stops, often aspirated for the voiceless one. zh-Hans speakers use *s*, *f*, *z* or *d*.
- **Teach and prove:** Minimal-pair listening (choose), Say-it with a tongue-position card as practice. Proof: a hear-and-choose item (*th* word vs its *t*, *s*, *f* or *d* neighbour), or an isolated-word minimal-pair Say-it where a substitution makes the other real word and the transcript shows it. Under D8: practice only (pronunciation concepts do not count for level-up); productive scoring of this feature waits for phone-level (GOP) scoring (`phonology/en.md`, Scoring).
- **Sources:** LE, all five chapters [I]; LFC (/θ, ð/ "may be substituted by other consonants"; non-core) [V Wikipedia "Lingua Franca Core" (secondary, citing Jenkins 2002 pp. 96–98), en.wikipedia.org, read 2026-12-09]; contrast notes for all five in `docs/curriculum/en.md` §5 [V-doc].

### `vowel-length-and-quality`
- **Form:** The FLEECE–KIT pair (*sheep*, *ship*) and GOOSE–FOOT pair (*pool*, *pull*): tense, longer vowels vs lax, shorter, more central ones. TRAP–DRESS (*bad*, *bed*) is a quality contrast between two lax vowels, not a tense-lax pair [I]. Length and quality both carry the contrast.
- **Use:** Many high-frequency minimal pairs depend on these contrasts; the LFC keeps the checked–free vowel contrast "quantitatively, not necessarily qualitatively" and requires pre-fortis clipping, and allows "non-native vowel qualities" if consistent (except NURSE) [V Wikipedia "Lingua Franca Core" (secondary, citing Jenkins 2002 pp. 96–98), en.wikipedia.org, read 2026-12-09].
- **Pitfalls:** es and pt-BR speakers (five and seven vowel systems) merge each pair; fr speakers have no length contrast and nasalise or round vowels; pt-BR speakers nasalise vowels before nasals; zh-Hans speakers merge tense and lax vowels. hi has a short/long *i* and *u* contrast that helps with FLEECE–KIT and GOOSE–FOOT, but TRAP–DRESS remains hard [I].
- **Teach and prove:** Minimal-pair listening (choose), Say-it with a pair card as practice. Proof: a hear-and-choose minimal-pair item, or an isolated-word minimal-pair Say-it (one word, no context) where a merger makes the other real word visible in the transcript. Under D8: practice only (pronunciation concepts do not count for level-up); productive scoring of this feature waits for phone-level (GOP) scoring (`phonology/en.md`, Scoring).
- **Sources:** LE [I]; LFC [V Wikipedia "Lingua Franca Core" (secondary, citing Jenkins 2002 pp. 96–98), en.wikipedia.org, read 2026-12-09]; Wells lexical sets [I]; contrast notes es, fr and zh-Hans in `docs/curriculum/en.md` §5 [V-doc].

### `word-stress`
- **Form:** One primary stressed syllable per word; unstressed syllables often reduce to schwa. Most two-syllable nouns and adjectives stress the first syllable, many two-syllable verbs the second; suffixes such as *-tion*, *-ic*, *-ity* put stress on the syllable before them.
- **Use:** Wrong stress harms intelligibility for GA listeners more than most single sounds (Celce-Murcia et al. 2010 [I]). The LFC lists lexical stress as non-core (its core prosodic item is contrastive stress) [V, secondary: Wikipedia "Lingua Franca Core", read 2026-12-09, citing Jenkins 2002 pp. 96–98]; Okiri keeps word stress at A1 by judgement.
- **Pitfalls:** fr speakers stress the last syllable. es and pt-BR speakers carry over the stress of cognates (stress on the wrong syllable of long Latinate words). hi speakers follow Indian English stress placement, the main intelligibility issue for GA listeners (map). zh-Hans speakers give syllables equal weight.
- **Teach and prove:** Stress-marking choose items, Say-it with a stress card as practice. Proof: a receptive item, "tap the stressed syllable" of a heard or written word (scored exactly); the transcript cannot see stress. Under D8: practice only (pronunciation concepts do not count for level-up); productive scoring of this feature waits for phone-level (GOP) scoring (`phonology/en.md`, Scoring).
- **Sources:** Celce [I]; LFC [I]; contrast notes fr, hi and zh-Hans in `docs/curriculum/en.md` §5 [V-doc].

### `s-ending-pronunciation`
- **Form:** Three pronunciations of the *-s* ending: *s* after voiceless sounds (*cats*), *z* after voiced sounds and vowels (*dogs*, *plays*), an extra syllable after sibilants (*buses*, *watches*, *judges*). The same rule covers plurals, the third person, possessive *'s* and the contraction *'s*.
- **Use:** The ending carries grammar (plural, agreement, possession) and must be heard.
- **Pitfalls:** zh-Hans speakers drop it. es speakers use *s* everywhere (no *z* phoneme). pt-BR speakers add a vowel. fr speakers transfer the silent written *-s* and drop it.
- **Teach and prove:** Choose-the-form per item (which ending: /s/, /z/ or an extra syllable), Say-it as practice. Proof: a choose-the-ending item, or an isolated-word Say-it of a number-neutral noun list where a dropped ending shows in the transcript (only once the recogniser is tested not to restore it). Under D8: practice only (pronunciation concepts do not count for level-up); productive scoring of this feature waits for phone-level (GOP) scoring (`phonology/en.md`, Scoring).
- **Sources:** Celce [I]; `launch-languages.md` §3.4 via the map [V-doc]; contrast notes zh-Hans in `docs/curriculum/en.md` §5 [V-doc].

### `spelling-sound-mismatch`
- **Form:** Silent letters (*k* in *know*, *w* in *write*, *b* in *climb*, *gh* in *night*, *l* in *walk*); the final silent *e* that lengthens a vowel (*cap*/*cape*); letter groups with several values (*ough*, *ea*, *ow*); soft and hard *c* and *g*.
- **Use:** Reading new words aloud and spelling heard words; English spelling is regular in patterns but has many exceptions.
- **Pitfalls:** es and pt-BR speakers read every letter by their own spelling rules. fr speakers drop final consonants by analogy with French. hi speakers' Indian English may keep spelling pronunciations (recognised as Indian English) [I]. zh-Hans speakers learn words as wholes and guess new ones poorly [I].
- **Teach and prove:** Typed fill-blank from audio (a heard pattern word typed), choose-the-pronunciation, Say-it from text. Proof: a heard word typed with the right spelling, or an isolated read-aloud item where the intended word comes out in the transcript. Under D8: practice only (pronunciation concepts do not count for level-up); productive scoring of this feature waits for phone-level (GOP) scoring (`phonology/en.md`, Scoring).
- **Sources:** Celce [I]; contrast notes es in `docs/curriculum/en.md` §5 [V-doc].

### `introducing-yourself`
- **Form:** Frames: name (*my name's*, *I'm*), age with *be*, *from* + country, *live in* + place, *be* + *a*/*an* + job, *speak* + language (no article; capital letter). Builds on `be-forms`, `have-for-possession`, `articles-a-an-the`.
- **Use:** The central A1 exchange: meeting people, classes, online profiles; *nice to meet you* as a fixed closing chunk.
- **Pitfalls:** es, pt-BR and fr speakers use *have* for age and drop *a* before jobs; they and hi speakers write nationalities and languages in lower case (Romance) or skip capitals (hi, zh-Hans scripts have none). zh-Hans speakers give the surname first.
- **Teach and prove:** Scene target (introduce yourself to a new colleague), Say-it, typed profile. One productive use = an introduction turn with the name and at least one more fact correctly formed.
- **Sources:** CEFR A1 [I]; `can-do.md` §2 shared id [V-doc].

### `likes-and-dislikes`
- **Form:** *like*, *love*, *hate*, *don't mind*, *enjoy* + noun or *-ing* (*like* + *to* also common, especially in GA); generic nouns with no article (`zero-article-generic`); *do you like* questions; *what kind of*.
- **Use:** Talking about tastes, hobbies and food; small talk.
- **Pitfalls:** es (*me gusta*) and pt-BR (*gosto de*) speakers calque the structure (*me like*, *like of*). es, pt-BR and fr speakers add *the* to generic nouns. All groups place *very much* between the verb and its object.
- **Teach and prove:** Scene target (talk about likes), choose-the-form, Say-it. One productive use = a liking statement with correct verb pattern and zero article.
- **Sources:** CEFR A1 [I]; `can-do.md` §2 [V-doc]; contrast notes es and fr in `docs/curriculum/en.md` §5 [V-doc].

### `everyday-transactions`
- **Form:** Fixed polite frames: *can I have*, *I'd like*, *how much is*/*are*, quantities with *a bottle of*, *a kilo of*; numbers and prices (`numbers-time`); *some*/*any* (`countable-uncountable-some-any`). *two coffees* (servings are countable).
- **Use:** Shops, cafés, ticket offices.
- **Pitfalls:** es (*quiero*) and zh-Hans (*wǒ yào*) speakers use *I want*, which sounds blunt in English service talk [I]. es and pt-BR speakers use imperative frames (*dame*, *me dá*). All groups invert *how much costs*.
- **Teach and prove:** Scene target (order and pay), Say-it, choose-the-frame. One productive use = a request with a polite frame and a correct quantity or price in a scene.
- **Sources:** CEFR A1 [I]; `can-do.md` §2 [V-doc].

### `simple-online-posts`
- **Form:** Short posts and reactions (*congrats*, *thanks*, emoji); online form fields: *first name*, *last name*/*surname*, *date of birth* (US month/day/year), *zip code* (GA)/*postcode* (BrE), *state*, *country*; capitals for names. A1 chunks for the past and for plans (map placement note and judgement call 11), taught as single forms, not as tense rules: *was*, *were* + adjective; *went*, *had*, *liked*, *saw*; *going to* + base verb for a plan.
- **Use:** Posting a greeting, reacting, filling in personal details.
- **Pitfalls:** All groups misorder dates on US forms. zh-Hans speakers put the surname in *first name*; es and pt-BR speakers split double surnames unpredictably [I].
- **Teach and prove:** Form-filling items (typed fill-blank), choose-the-chunk items, scene target (react to a post; post what you did; post a plan). One productive use = a correctly completed form or a short post with correct capitals; the chunks are proved separately: one past chunk (*was*/*were*/*went*/*had*/*liked*) and one *going to* + base chunk used correctly in a post.
- **Sources:** CEFR A1 [I]; `can-do.md` §2 [V-doc].

### `relaying-simple-information`
- **Form:** Passing on a name, time, price or place from a sign or a person, with *says* (present: *the sign says*), spelling aloud and numbers; the place and time phrases of A1.
- **Use:** A1 mediation: helping someone who cannot read the sign or did not hear.
- **Pitfalls:** All groups confuse *-teen*/*-ty* and date order. es, pt-BR and fr speakers use *say* + person (*says me*) where English needs *tells me* or *says to me*.
- **Teach and prove:** Mediation scene (read a notice, tell a friend), typed fill-blank. One productive use = one correctly relayed item (time, price or place) in a scene.
- **Sources:** CEFR A1 mediation descriptors [I]; `can-do.md` §2 [V-doc].

### `greetings-politeness`
- **Form:** *hello*, *hi*, *hey* (informal); *good morning*/*afternoon*/*evening*; *good night* only on leaving or at bedtime; *goodbye*, *bye*, *see you*; *please*, *thank you*/*thanks*, *sorry*, *excuse me*; replies to thanks (*you're welcome*, *no problem*, *sure* in GA) and to apologies (*that's OK*, *no worries*). *how are you* is a greeting expecting a short reply.
- **Use:** Opening and closing every exchange; English politeness relies on these words heavily.
- **Pitfalls:** es (*buenas noches*) and pt-BR (*boa noite*) speakers use *good night* as an evening greeting. es and fr speakers confuse *sorry* and *excuse me*. zh-Hans speakers may answer *how are you* at length or with a literal question [I]. hi speakers may under-use *thank you* with friends and family [I].
- **Teach and prove:** Scene target (arrive, leave, thank), Say-it, choose-the-reply. One productive use = a time-appropriate greeting or correct reply to thanks in a scene.
- **Sources:** CEFR A1 [I]; CI [I].

### `titles-and-first-names`
- **Form:** One *you*. Titles *Mr*, *Mrs*, *Ms* (default for women), *Miss*, *Dr* + surname, never + first name in GA; *sir*/*ma'am* in GA service talk; first names in most workplaces and among students and teachers in many settings. *teacher* is not a form of address.
- **Use:** Politeness is shown by titles, first-name use and softening words, not by pronoun choice (replaces the French `tu-vs-vous`).
- **Pitfalls:** hi speakers use title + first name and *sir*/*madam* heavily (also Indian English norms, recognised) [I]. zh-Hans speakers address teachers as *Teacher* + surname (from *lǎoshī*). pt-BR speakers calque *Seu*/*Dona* + first name as *Mister*/*Mrs* + first name. fr speakers use *Madam* alone, which sounds odd in English [I]. es speakers expect a pronoun choice and over-use titles.
- **Teach and prove:** Choose-the-address in scenes (teacher, waiter, colleague), Say-it. One productive use = an appropriate address form chosen in a scene.
- **Sources:** PEU, entry on names and titles [I]; LE, Hindi, French, Spanish and Portuguese chapters [I]; contrast notes hi in `docs/curriculum/en.md` §5 [V-doc].

## A2

### `past-simple-be-and-regular`
- **Form:** *was* (with *I*, *he*, *she*, *it*) and *were* (with *you*, *we*, *they*); negatives *wasn't*, *weren't*. Regular past *-ed*: *-d* after *-e* (*liked*); consonant + *y* becomes *-ied* (*studied*; but *played*); a final consonant doubles after a single stressed short vowel (*stopped*, *preferred*; but *visited*; GA *traveled*, BrE *travelled*). The same form for every person. Time words: *yesterday*, *last* + period, period + *ago*, *in* + year.
- **Use:** Finished events and states at a finished time. *be born* is past (*was born*), not present.
- **Pitfalls:** zh-Hans speakers leave the verb unmarked, especially when a time word is present. es, pt-BR and fr speakers produce *I born* or *I am born* (*nací*, *nasci*, *je suis né*) and calque *ago* (*hace*, *há*, *il y a*) as *there is* or *makes* + period, or put *ago* first. All groups overuse *was* with lexical verbs (*I was go*). Pronunciation of *-ed*: `ed-ending-pronunciation`.
- **Teach and prove:** Typed fill-blank (verb + time word), transform (present to past), Say-it about yesterday. One productive use = a correctly formed *was*/*were* or regular *-ed* past in a free answer about a finished time.
- **Sources:** EGP, A2 past simple [I]; PEU, entries on past simple and *ago* [I]; contrast notes zh-Hans in `docs/curriculum/en.md` §5 [V-doc].

### `past-simple-irregular`
- **Form:** The most frequent irregular pasts, learnt as vocabulary: *went*, *had*, *did*, *made*, *got*, *took*, *came*, *saw*, *said*, *gave*, *found*, *thought*, *told*, *became*, *left*, *felt*, *put*, *brought*, *began*, *kept*, *knew*, *ate*, *drank*, *bought*, *wrote*, *sat*, *stood*, *ran*, *paid*, *read* (spelled like the present, pronounced with DRESS). Groups help: *-ought* (*bought*, *brought*, *thought*, *caught*, *taught*), vowel change (*sang*, *began*, *drank*).
- **Use:** As for the regular past; the irregulars are the most frequent verbs, so they dominate narrative.
- **Pitfalls:** All groups over-regularise (*goed*, *buyed*, *catched*) and confuse past and participle (*have went* is dialectal; *seen* used as past). *brought*/*bought* confusion, and *thought*/*taught*. zh-Hans speakers leave the base form.
- **Teach and prove:** Typed fill-blank, choose-the-form, spaced vocabulary drills of verb triplets, Say-it story. One productive use = a correct irregular past form in a free answer (not cued by the base form).
- **Sources:** EGP, A2 irregular past [I]; EVP (frequency of the verbs) [I].

### `past-simple-questions-negatives`
- **Form:** *did* + subject + base verb for questions, *didn't* + base verb for negatives; the past is marked once, on *did*. *was*/*were* questions and negatives take no *did*.
- **Use:** Asking and denying about finished events.
- **Pitfalls:** All five groups double-mark (*did you went*, *didn't saw*) or drop *did* (*where you went*). es and pt-BR speakers negate with *no*/*não* + past. zh-Hans speakers use a negative particle with an unmarked verb. All groups add *did* to *be* (*did you be*).
- **Teach and prove:** Transform (statement to question and negative), typed fill-blank, Say-it interview about last weekend. One productive use = a question or negative with *did* + base form in a free answer.
- **Sources:** EGP, A2 past questions and negatives [I]; LE, all five chapters [I]; contrast notes es in `docs/curriculum/en.md` §5 [V-doc].

### `past-continuous`
- **Form:** *was*/*were* + *-ing*. Interrupted background: past continuous + *when* + past simple; simultaneous background: *while* + past continuous (*while* + clause, vs *during* + noun phrase, `in-on-at-time`).
- **Use:** The scene or activity in progress when something happened; setting the background of a story. Not for repeated past habits (`used-to-past-habits`, B1).
- **Pitfalls:** es, pt-BR and fr speakers map their imperfect onto it and use it for past habits and states (*was living* for a long-term state is possible but often wrong for habits) and use it with state verbs. zh-Hans speakers omit *was*/*were*. All groups put the past continuous in the *when* clause and the simple past in the main clause the wrong way round. es, pt-BR and fr speakers use *during* + clause for *while* (one word, *durante*, *pendant*) [I].
- **Teach and prove:** Choose-the-form (simple vs continuous), transform (combine with *when*/*while*), scene target (what were you doing when...). One productive use = a past continuous + past simple combination in a free answer.
- **Sources:** EGP, A2 past continuous [I]; PEU, entry on past progressive [I].

### `present-simple-vs-continuous`
- **Form:** Present simple with *usually*, *every*, *always*, *never*; present continuous with *now*, *at the moment*, *today*, *this week*, *currently*.
- **Use:** Habits, facts and permanent situations vs actions now and temporary situations (a temporary job or home takes the continuous). *always* + continuous expresses annoyance (recognition).
- **Pitfalls:** es, pt-BR and fr speakers use the simple form for now. hi speakers' Indian English input uses the continuous for habits and states; feedback says "in American English" (map judgement). zh-Hans speakers leave the verb unmarked.
- **Teach and prove:** Choose-the-form with time-word cues, then without; typed fill-blank; scene target (describe a picture and a routine). One productive use = a correct tense choice in a free answer where no time word cues it.
- **Sources:** EGP, A2 [I]; `launch-languages.md` §3.4 via the map [V-doc]; contrast notes hi in `docs/curriculum/en.md` §5 [V-doc].

### `stative-verbs`
- **Form:** Verbs that normally resist the continuous: knowing and thinking (*know*, *understand*, *believe*, *remember*, *mean*), liking and wanting (*like*, *love*, *hate*, *want*, *need*, *prefer*), owning (*own*, *belong*, *have* for possession), perceiving (*see*, *hear*, *smell*, *taste*), and *seem*, *contain*, *cost*. Several have dynamic senses that do take the continuous: *have* (a meal), *think* (consider), *see* (meet), *taste* (test).
- **Use:** Describing states. Informal continuous uses such as *loving* in advertising are recognised, not taught.
- **Pitfalls:** hi speakers produce the continuous with state verbs (a common Indian English feature); feedback says "in American English" (map judgement). All groups over-apply *-ing* once the continuous is learnt; zh-Hans speakers often do so [I].
- **Teach and prove:** Choose-the-form, sort state vs action meanings, typed fill-blank. One productive use = a state verb in the simple form in a free answer about now.
- **Sources:** EGP, A2 [I]; PEU, entry on non-progressive verbs [I]; LE, Hindi chapter [I]; contrast notes hi in `docs/curriculum/en.md` §5 [V-doc].

### `going-to-future`
- **Form:** *am*/*is*/*are* + *going to* + base verb; negative and question by *be*. The spoken reduction *gonna* is recognised and not written in formal text. With *go*, both *going to go* and *going* (present continuous) occur.
- **Use:** Plans and intentions decided before speaking; predictions from present evidence.
- **Pitfalls:** All groups drop *be* or *to*. fr (*aller* + infinitive), es (*ir a*) and pt-BR (*vou* + infinitive) speakers have a close equivalent and may overuse it for all futures. zh-Hans speakers confuse *will*, *want* and *going to* (*yào* covers want and future) [I].
- **Teach and prove:** Typed fill-blank, transform (plan prompt to sentence), Say-it (your plans this weekend). One productive use = a correct *be going to* + base verb for a plan or evidence-based prediction.
- **Sources:** EGP, A2 *going to* [I]; `launch-languages.md` §3.4 via the map [V-doc].

### `future-arrangements-present-continuous`
- **Form:** *be* + *-ing* + a future time word (*tonight*, *tomorrow*, *on* + day, *next* + period).
- **Use:** Fixed personal arrangements with other people or a booking (meetings, flights, dinners). Not for predictions or for events nobody arranges.
- **Pitfalls:** es, pt-BR and fr speakers use the present simple for arranged futures. All groups use it for predictions, or omit the time word so it reads as now.
- **Teach and prove:** Diary-based scene target (fix a meeting), choose-the-form, typed fill-blank. One productive use = a present continuous with a future time word for an arrangement in a scene.
- **Sources:** EGP, A2 present continuous for future [I]; PEU, entry on present progressive for future [I].

### `will-future-offers-decisions`
- **Form:** *will* + base verb, *won't*; contraction *'ll* after pronouns. *shall I*/*shall we* for offers and suggestions is mainly British; GA uses *should I* or *do you want me to*.
- **Use:** Decisions made at the moment of speaking, offers, promises, and predictions without present evidence. Pre-made plans use `going-to-future`.
- **Pitfalls:** es and pt-BR speakers make offers with the present simple (*te ayudo*, *te ajudo*) [I]. All groups add *to* after *will* or use *will* for plans already made. zh-Hans speakers transfer *yào*/*huì* [I]. *will* in *if*/*when* clauses is a B1 point (`zero-and-first-conditional`).
- **Teach and prove:** Scene target (offer help, promise, decide), choose-the-form (*will* vs *going to*), Say-it. One productive use = *will*/*'ll* + base verb for an offer, promise or instant decision in a scene.
- **Sources:** EGP, A2 *will* [I]; PEU, entries on *will* and *shall* [I].

### `present-perfect-experience`
- **Form:** *have*/*has* + past participle; with *ever* (questions), *never*, *before*. Frequent participles: *been*, *done*, *seen*, *eaten*, *written*, *gone*, *had*, *made*, *taken*, *met*, *tried*, *visited*. *been to* (went and came back) vs *gone to* (is still there).
- **Use:** Life experience at an unspecified time up to now. Details of the experience (when, where) switch to the past simple (B1 `present-perfect-vs-past-simple`).
- **Pitfalls:** pt-BR speakers read the English form through the *pretérito perfeito composto*, which means repeated or continuing action (map). fr and es speakers use it with a finished time (B1 point). zh-Hans speakers map experiential *guo* partly onto it (map). hi speakers' Indian English input uses it with past time adverbials. All groups use *in* after *been* (*been in*) for visits, or the past form for the participle.
- **Teach and prove:** Typed fill-blank (participle), choose-the-form, Say-it interview (*ever* questions). One productive use = a correct *have/has* + participle for experience in a free answer.
- **Sources:** EGP, A2 present perfect [I]; H&F [I]; contrast notes pt-BR and zh-Hans in `docs/curriculum/en.md` §5 [V-doc].

### `comparatives-superlatives`
- **Form:** One-syllable adjectives take *-er*/*-est* (*cheaper*; *-e* + *r*: *nicer*; doubled consonant: *bigger*); two-syllable adjectives in *-y* take *-ier*/*-iest* (*easier*); most other adjectives of two or more syllables take *more*/*most*. Irregular: *good*/*better*/*best*, *bad*/*worse*/*worst*, *far*/*farther* or *further*. *than* after comparatives; *the* + superlative + *in* for places and groups; *as* + adjective + *as*, *not as* ... *as*; *less*.
- **Use:** Comparing two things, singling out one of a group.
- **Pitfalls:** All groups double-mark (*more bigger*). es, pt-BR and fr speakers use *that* for *than* (*que*) and *of* after superlatives for places (*de*). zh-Hans speakers transfer the *bǐ* order (standard before the adjective) [I]; hi speakers transfer *se* + adjective [I]. Spelling *than*/*then*.
- **Teach and prove:** Typed fill-blank, transform (two facts to one comparison), scene target (compare two products). One productive use = a correct comparative with *than* or superlative with *the* in a free answer.
- **Sources:** EGP, A2 comparatives and superlatives [I]; PEU, entries on comparison [I].

### `adverbs-of-frequency`
- **Form:** *always*, *usually*, *often*, *sometimes*, *rarely*, *hardly ever*, *never*. Position: before the main verb, after *be*, after the first auxiliary. *sometimes* and *usually* may also open or close the clause.
- **Use:** Routines and habits with the present simple (and past simple).
- **Pitfalls:** es, pt-BR and fr speakers put the adverb after the lexical verb (*go always*). es and pt-BR speakers combine *never* with *not* (from *no ... nunca*, *não ... nunca*). All groups place it before *be*.
- **Teach and prove:** Reorder items (transform), typed fill-blank, Say-it about routines. One productive use = a frequency adverb in the correct position in a free answer.
- **Sources:** EGP, A2 adverbs of frequency [I]; PEU, entry on adverb position [I].

### `adverbs-of-manner`
- **Form:** Adjective + *-ly* (*quickly*); *-y* becomes *-ily* (*easily*); *-le* becomes *-ly* (*gently*); *-ic* takes *-ally*. Irregular *well* (from *good*); same form as the adjective: *fast*, *hard*, *late*, *early*. *hardly* and *lately* have different meanings (barely, recently). Position: after the verb and its object, not between them.
- **Use:** How something is done. Linking verbs (*look*, *feel*, *sound*, *taste*, *smell*) take adjectives, not adverbs.
- **Pitfalls:** All groups use *good* for *well* and add *-ly* to *fast*/*hard*. es, pt-BR and fr speakers put the adverb between verb and object. All groups use an adverb after linking verbs (*feel badly* is a native variant, accepted) [I].
- **Teach and prove:** Transform (adjective to adverb), choose-the-form, typed fill-blank. One productive use = a correctly formed and placed manner adverb in a free answer.
- **Sources:** EGP, A2 adverbs [I]; PEU, entries on adverbs and on *hard*/*hardly* [I].

### `quantifiers-much-many-a-lot`
- **Form:** *many* + plural count noun; *much* + uncountable, mainly in questions and negatives (positive *much* is formal); *a lot of*/*lots of* with both; *a few* + count, *a little* + uncountable; *few*/*little* without *a* mean "not enough"; *how much*/*how many*.
- **Use:** Quantity in shopping, food, time and money.
- **Pitfalls:** es (*mucho*), pt-BR (*muito*) and fr (*beaucoup de*) speakers do not split by countability (*much people*). All groups drop *of* after *a lot*. zh-Hans speakers lack the count/mass split. *few* vs *a few* meaning for all groups.
- **Teach and prove:** Choose-the-form, typed fill-blank, scene target (shopping). One productive use = a quantifier chosen correctly by countability in a free answer.
- **Sources:** EGP, A2 quantifiers [I]; PEU, entries on *much*, *many*, *a lot* [I].

### `some-any-no-compounds`
- **Form:** *somebody*/*someone*, *something*, *somewhere*; *any-* forms; *nobody*/*no one*, *nothing*, *nowhere*; *every-* forms. All take a singular verb. Standard English allows one negative per clause: *nothing* = *not anything*.
- **Use:** Indefinite people, things and places; *any-* in questions and negatives, *some-* in positives, offers and requests.
- **Pitfalls:** es (*no ... nada*), pt-BR (*não ... nada*) and fr (*ne ... rien*) speakers transfer negative concord (double negation, marked nonstandard). All groups use a plural verb with *everybody*/*everyone*. *no one* is two words; *nobody* one.
- **Teach and prove:** Choose-the-form, transform (positive to negative both ways), typed fill-blank. One productive use = a correct single-negation clause with a *no-*/*any-* word in a free answer.
- **Sources:** EGP, A2 indefinite pronouns [I]; LE, Spanish, Portuguese and French chapters [I]; contrast notes es in `docs/curriculum/en.md` §5 [V-doc].

### `obligation-and-advice-modals`
- **Form:** *must* (no *-s*, no *to*; speaker's own or written-rule obligation), *have to*/*has to* (external obligation; past *had to*; questions with *do*), *mustn't* (prohibition), *don't have to* (no obligation), *should*/*shouldn't* (advice). *ought to* and *have got to*/*gotta* are recognised.
- **Use:** Rules, duties, advice; *must* has no past, so *had to* is used.
- **Pitfalls:** The *mustn't* vs *don't have to* split trips all groups: es *no tener que* and pt-BR *não ter que* mean "don't have to" [I], while fr *ne pas devoir* means "mustn't" [I], so each group misses one side. All groups add *to* after *must* or *should*, or *-s* (*musts*).
- **Teach and prove:** Choose-the-form (sign and rule pictures), typed fill-blank, scene target (give advice). One productive use = a modal of obligation or advice with the right meaning and form in a free answer.
- **Sources:** EGP, A2 modals [I]; PEU, entries on *must*, *have to*, *should* [I].

### `would-like-and-could`
- **Form:** *would like* + noun or + *to*-infinitive (*'d like*); *would you like* for offers; *could*/*can*/*may I* for permission; *could*/*can you* for requests. *may* is formal.
- **Use:** Polite wants, offers and requests; *I want* sounds blunt in service talk.
- **Pitfalls:** All groups confuse *do you like* (general taste) with *would you like* (offer). es, pt-BR and fr speakers produce *would like that you* (subjunctive model; the English pattern *want*/*would like* + object + *to* is B1). zh-Hans and es speakers default to *I want* [I].
- **Teach and prove:** Scene target (café: order and offer), choose-the-frame, Say-it. One productive use = a correct *would like* want or *would you like* offer, or a *may/could I* permission question, in a scene (requests to others are proved under `polite-requests`).
- **Sources:** EGP, A2 [I]; CI [I]; PEU, entry on *would like* [I].

### `verb-patterns-to-and-ing`
- **Form:** Verbs + *to*-infinitive: *want*, *need*, *decide*, *hope*, *plan*, *learn*, *would like*. Verbs + *-ing*: *enjoy*, *finish*, *mind*, *practice*/*practise*, *suggest*. *like*, *love*, *hate*, *start*, *begin* take both with little change at this level. *to* for purpose, never *for* + verb.
- **Use:** Saying what you want, enjoy, decide and why you do things.
- **Pitfalls:** es, pt-BR and fr speakers produce *for* + verb for purpose (*para*, *pour*). All groups produce *enjoy to* and *want that*. hi and zh-Hans speakers drop *to* [I].
- **Teach and prove:** Choose-the-form, typed fill-blank, transform (purpose with *to*). One productive use = a correct *to* or *-ing* pattern after a verb, or a purpose *to*, in a free answer.
- **Sources:** EGP, A2 verb patterns [I]; PEU, entries on infinitive and *-ing* after verbs [I].

### `possessive-pronouns`
- **Form:** *mine*, *yours*, *his*, *hers*, *ours*, *theirs* (no independent *its* in normal use); no apostrophe (*yours*, not *your's*); no article before them. *whose* asks about the owner; *whose* vs *who's* (*who is*).
- **Use:** Replacing determiner + noun; *of mine* after a noun with *a* (label: double genitive).
- **Pitfalls:** es (*el mío*), pt-BR (*o meu*) and fr (*le mien*) speakers add *the*. All groups write *your's*, *her's*. zh-Hans speakers use *my* in place of *mine* (*wǒ de* covers both) [I].
- **Teach and prove:** Transform (determiner + noun to pronoun), choose-the-form, typed fill-blank. One productive use = a correct possessive pronoun in a free answer.
- **Sources:** EGP, A2 possessive pronouns [I]; PEU, entry on possessives [I].

### `prepositions-of-movement`
- **Form:** *to*, *into*, *out of*, *onto*, *off*, *across*, *through*, *along*, *past*, *up*, *down*, *over*, *toward* (GA)/*towards* (BrE), *from* ... *to*. Fixed patterns: *go home* (no *to*), *arrive in* (city, country) / *arrive at* (building, point), *get on*/*off* (bus, train, plane) vs *get in*/*out of* (car, taxi).
- **Use:** Routes, directions and travel.
- **Pitfalls:** es (*llegar a*), pt-BR (*chegar a*/*em*) and fr (*arriver à*) speakers produce *arrive to*. Romance speakers produce *enter in*/*into* + room (*entrar en*, *entrar em*, *entrer dans*). All groups produce *go to home*. hi speakers transfer postpositions; zh-Hans speakers use directional complements [I].
- **Teach and prove:** Choose-the-form on a route map, scene target (describe a route), typed fill-blank. One productive use = a correct movement preposition in a free route description.
- **Sources:** EGP, A2 prepositions [I]; PEU, entries on *arrive*, *into*, *home* [I].

### `all-every-each`
- **Form:** *every* + singular noun + singular verb (whole group, three or more); *each* + singular noun (individuals, two or more); *all* + plural or uncountable noun, *all (of) the*; *everyone*/*everybody* singular. *the whole* + singular count noun vs *all the* + uncountable or plural. *every day* (each day) vs *all day* (the whole day).
- **Use:** Generalising, frequency, distributing.
- **Pitfalls:** es (*todos los días*), pt-BR (*todos os dias*) and fr (*tous les jours*) speakers produce *all the days* for *every day*. All groups produce a plural noun after *every*. zh-Hans speakers transfer *měi* + plural or add *all* (*dōu*) [I].
- **Teach and prove:** Choose-the-form, typed fill-blank, transform. One productive use = *every*/*each* + singular noun with singular agreement, or *all* + plural, in a free answer.
- **Sources:** EGP, A2 determiners [I]; LE, Spanish, Portuguese, French and Chinese chapters [I].

### `questions-ending-in-prepositions`
- **Form:** The preposition stays at the end of a wh-question (*who* ... *with*, *where* ... *from*, *what* ... *for*, *what* ... *about*). A preposition before *whom* is formal and rare in speech.
- **Use:** Normal speech and writing; a stranded preposition is not an error in English.
- **Pitfalls:** es, pt-BR and fr speakers front the preposition (*with who*, *from where*), as their languages require. zh-Hans speakers put a coverb before the question word (*gēn shéi*) and transfer that order [I]. hi uses postpositions after the question word (*kis-ke saath*), and Indian English *from where* is common, so hi speakers front too [I].
- **Teach and prove:** Transform (answer → question), choose-the-form, Say-it. One productive use = a wh-question with an end preposition in a free answer.
- **Sources:** PEU, entry on prepositions at the end of clauses [I]; LE, Spanish, Portuguese and French chapters [I].


### `noun-modifiers-and-compounds`
- **Form:** Noun + noun: the head noun comes last and the modifier noun is normally singular (labels: *bus stop*, *phone number*, *train station*, *shoe shop*; the modifier stays singular even when the meaning is plural). Spelling open, hyphenated or closed by word (*bus stop*, *birthday*). The choice between noun + noun (a type or a habitual link), *'s* (a person or animal owner, `possessive-s`) and an *of* phrase (a part, an amount, or a long modifier).
- **Use:** Naming everyday things, places and documents from A1–A2 vocabulary onwards; the C1 written extension (long pre-modified noun phrases) is `complex-noun-phrases`.
- **Pitfalls:** es, pt-BR and fr speakers reverse the order or use of-chains from noun + *de* + noun (*station of train*), and pluralise the modifier noun (*shoes shop*) [I: Swan & Smith 2001]. zh-Hans speakers put the modifier first, as English does, but may add *'s* or *of* (from *de*) [I]. hi speakers may use *of* phrases from *kā*/*kī*/*ke* [I]. All groups overuse *'s* with things.
- **Teach and prove:** Choose-the-form (noun + noun vs *'s* vs *of*), transform (an *of* phrase into a compound), typed fill-blank. One productive use = a correctly ordered noun + noun compound with a singular modifier in a typed answer, not cued by the item.
- **Sources:** PEU, entries on noun + noun and *'s* vs *of* [I]; LE, Spanish, Portuguese and French chapters [I]; map row `noun-modifiers-and-compounds` and §5 [V-doc]. Added 2026-12-09 after review B (`reviews/en.md`).

### `two-object-verbs`
- **Form:** Verb + person + thing (*give*, *send*, *show*, *bring*, *buy*, *tell*, *teach*, *lend*, *offer*) or verb + thing + *to*/*for* + person (*to* for transfer, *for* for benefit: *buy*, *make*, *get* take *for*). A pronoun thing goes before *to*/*for* + person (the *give it to* pattern). Verbs that take only *to* + person: *explain*, *say*, *describe*, *suggest*, *mention*, *report* (no bare indirect object).
- **Use:** Everyday transactions (giving, sending, showing, buying for someone) from A2; the *to*/*for* order puts a long or new person phrase at the end.
- **Pitfalls:** es, pt-BR and fr speakers transfer the clitic before the verb and its bare indirect object to *explain*, *say*, *suggest* (the *explain me* / *say me* error, from *me explica*, *me diz*, *m'explique*) [I: Swan & Smith 2001]. zh-Hans speakers may calque *gěi* as *give* + person after the verb in the wrong slot, or use *to* with every verb [I]. hi speakers map the *ko* postposition onto *to* with verbs that take a bare person object (*tell to him*) [I]. All groups put a pronoun thing at the end (*give him it* is marginal; *give it to him* is the safe form).
- **Teach and prove:** Choose-the-form (person + thing vs *to*/*for* + person), transform (switch the order; replace the thing with *it*), scene target (hand over and send things in a shop or office). One productive use = a two-object verb with the right order and preposition, or *explain*/*say* + *to* + person, in a typed or scene answer.
- **Sources:** PEU, entries on verbs with two objects and on *explain*, *say*, *suggest* [I]; LE, Spanish, Portuguese, French, Chinese and South Asian chapters [I]; map rows `two-object-verbs`, `reporting-verbs` and §5 [V-doc]. Added 2026-12-09 after review B (`reviews/en.md`).
### `shopping-money-vocab`
- **Form:** *price*, *cash*, *card*, *receipt*, *change*, *discount*, *sale*, *refund*, *return*, *size*, *try on*, *fitting room* (GA)/*changing room* (BrE), *cashier*, *check* (GA) / *bill* (BrE) for a restaurant; *money* uncountable. EVP A2 [I].
- **Use:** Buying, paying, returning goods.
- **Pitfalls:** fr *monnaie* is change, not money. *on sale* (GA: reduced) vs *for sale* (available). All groups pluralise *money*.
- **Teach and prove:** Picture and scene choose items, scene target (return an item). One productive use = a correct shopping word in a scene.
- **Sources:** EVP A2 [I].

### `travel-transport-vocab`
- **Form:** *ticket*, *one-way* (GA)/*single* (BrE), *round-trip* (GA)/*return* (BrE), *track* (GA)/*platform*, *schedule* (GA)/*timetable* (BrE), *subway* (GA)/*underground* (BrE), *reservation*/*booking*, *check in*/*out*, *luggage*/*baggage* (uncountable), *gas* (GA)/*petrol* (BrE), *trip* vs *travel*. EVP A2 [I].
- **Use:** Buying tickets, finding platforms, hotels and airports.
- **Pitfalls:** es (*viaje*), pt-BR (*viagem*) and fr (*voyage*) speakers say *a travel* for *a trip*. Romance speakers *lose* a train (*perder*, *rater*) where English *misses* it. All groups pluralise *luggage*.
- **Teach and prove:** Choose items, scene target (buy a ticket), typed fill-blank. One productive use = a correct travel word in a scene.
- **Sources:** EVP A2 [I]; PEU, entry on British and American English [I].

### `health-vocab`
- **Form:** *headache*, *fever* (both; BrE also *have a temperature*) [I], *cough*, *cold*, *flu*, *sore throat*, *pain*, *medicine*, *prescription*, *pharmacy*/*drugstore*/*chemist's*, *appointment*; *have a* + illness; *sick* (GA) for ill. EVP A2 [I].
- **Use:** At the doctor and pharmacy, explaining symptoms.
- **Pitfalls:** es *constipado* means having a cold [I]. es (*receta*), pt-BR (*receita*) speakers say *recipe* for *prescription*. All groups drop the article (*have fever*).
- **Teach and prove:** Choose items, scene target (at the pharmacy), Say-it. One productive use = a symptom correctly expressed in a scene.
- **Sources:** EVP A2 [I].

### `daily-routine-vocab`
- **Form:** *wake up*, *get up*, *get dressed*, *take a shower*, *brush* (teeth), *have breakfast*, *go to work*/*school*/*bed* (no article), *get home*, *go to sleep*; times of day. Many are phrasal verbs. EVP A2 [I].
- **Use:** Describing a day, with the present simple and frequency adverbs.
- **Pitfalls:** es, pt-BR and fr speakers add *the* (*go to the bed*) and *take* breakfast (*tomar*, *prendre*). *wake up* vs *get up* confused by all groups.
- **Teach and prove:** Picture sequencing choose items, Say-it (your day). One productive use = a correct routine expression in a free description.
- **Sources:** EVP A2 [I].

### `leisure-sports-vocab`
- **Form:** *play* + ball and team games, *go* + *-ing* activity (*swimming*, *running*), *do* + yoga, martial arts, exercise; *hobby*, *free time*; *soccer* (GA)/*football* (BrE); *practice* (GA noun and verb; BrE verb *practise*). EVP A2 [I].
- **Use:** Talking about free time.
- **Pitfalls:** es, pt-BR and fr speakers *practise sport* (*practicar*, *praticar*, *pratiquer*) or *make sport* (*faire du sport*) where English says *do* or *play sports*. *football* means different sports in GA and BrE.
- **Teach and prove:** Choose-the-verb (*play*/*go*/*do*), Say-it. One productive use = a correct *play*/*go*/*do* collocation in a free answer.
- **Sources:** EVP A2 [I].

### `describing-people`
- **Form:** Appearance (*tall*, *short*, *slim*, *long*/*short*/*curly* hair, eyes) and personality (*friendly*, *shy*, *kind*, *funny*, *polite*). *what's he like* (character) vs *what does he look like* (appearance). Height with *be*. The full order of several adjectives is B1 (`adjective-order`).
- **Use:** Describing friends, family and strangers.
- **Pitfalls:** es and pt-BR *simpático* and fr *sympathique* mean friendly or nice, not *sympathetic*. es and pt-BR *educado* means polite, not *educated*. es, pt-BR and fr speakers use *hairs* and *have* for height.
- **Teach and prove:** Picture choose items, scene target (describe a person), typed fill-blank. One productive use = a correct description word in a free answer.
- **Sources:** EVP A2 [I].

### `feelings-vocab`
- **Form:** *happy*, *sad*, *angry*, *worried*, *scared*/*afraid*, *bored*, *excited*, *nervous*, *tired*, *hungry*, *thirsty*; all with *be*. The *-ed*/*-ing* contrast is B1 (`ed-ing-adjectives`).
- **Use:** Saying how you feel and asking others.
- **Pitfalls:** es (*tener miedo*), pt-BR (*ter medo*) and fr (*avoir peur*) speakers use *have* + noun for fear, hunger and thirst. All groups confuse *excited* and *exciting* early.
- **Teach and prove:** Picture choose items, Say-it. One productive use = *be* + feeling adjective in a free answer.
- **Sources:** EVP A2 [I].

### `nature-and-animals-vocab`
- **Form:** *mountain*, *river*, *lake*, *sea*, *beach*, *forest*, *field*, *countryside* (uncountable), *tree*, *flower*, *grass*; common animals with irregular plurals *sheep*, *fish*, *mice*. EVP A2 [I].
- **Use:** Travel, weather and free-time talk.
- **Pitfalls:** es, pt-BR and fr speakers add *the* to *nature* used generally. All groups produce *sheeps*, *fishes* (*fishes* exists for species, recognition).
- **Teach and prove:** Picture choose items. One productive use = a correct nature or animal word in a free description.
- **Sources:** EVP A2 [I].

### `common-phrasal-verbs`
- **Form:** High-frequency phrasal verbs with literal or near-literal particles: *get up*, *wake up*, *sit down*, *stand up*, *turn on*/*off*, *put on*, *take off*, *come back*, *go out*, *look for*, *pick up*; and *find out* (less literal). Taught as single vocabulary items; word order with objects is B1 (`phrasal-verb-word-order`).
- **Use:** Everyday speech prefers them to single Latinate verbs.
- **Pitfalls:** es, pt-BR and fr speakers choose a Latinate verb (*return*, *extinguish*) that sounds formal; all groups drop the particle. hi and zh-Hans speakers have no equivalent construction [I].
- **Teach and prove:** Picture choose items, typed fill-blank of the particle, Say-it. One productive use = a correct phrasal verb in a free answer.
- **Sources:** EVP A2 [I]; PEU, entry on phrasal verbs [I].

### `ed-ending-pronunciation`
- **Form:** *t* after voiceless sounds other than *t* (*walked*), *d* after voiced sounds and vowels (*played*), an extra syllable only after *t* and *d* (*wanted*, *needed*). Some adjectives keep the extra syllable (*naked*, *wicked*).
- **Use:** The ending carries past tense and must be heard and said without adding a syllable.
- **Pitfalls:** es speakers add a syllable to every *-ed* (spelling pronunciation). zh-Hans speakers drop it. pt-BR speakers add a vowel after it.
- **Teach and prove:** Choose-the-form per item (which ending: /t/, /d/ or an extra syllable), Say-it as practice. Proof: a choose-the-ending item, or an isolated-word Say-it where an added syllable or a dropped ending shows in the transcript. Under D8: practice only (pronunciation concepts do not count for level-up); productive scoring of this feature waits for phone-level (GOP) scoring (`phonology/en.md`, Scoring).
- **Sources:** Celce [I]; contrast notes es and zh-Hans in `docs/curriculum/en.md` §5 [V-doc].

### `consonant-clusters-no-added-vowel`
- **Form:** Initial *s*-clusters (*sp*, *st*, *sk*, *str*, *spr*) and final clusters (*-sts*, *-nds*, *-xt*, *-lpt*) said without an added vowel; final consonants kept.
- **Use:** Clusters carry inflections [I]. In the LFC, initial clusters are core, but "omission of consonants in clusters is allowed word-medially and finally (but not initially)" and vowel epenthesis between consonants is allowed [V Wikipedia "Lingua Franca Core" (secondary, citing Jenkins 2002 pp. 96–98), en.wikipedia.org, read 2026-12-09] (corrected: this entry called clusters in general a core LFC area).
- **Pitfalls:** es and hi speakers add a vowel before initial *s*-clusters. pt-BR speakers add a vowel after final stops and in clusters. zh-Hans speakers drop final consonants or add a vowel (Mandarin syllables end only in *n* or *ng*).
- **Teach and prove:** Listen-and-choose, Say-it with cluster words. Proof: a hear-and-choose item, or an isolated-word Say-it where an added vowel makes another real word (*sport* / *support*) and the transcript shows it. Under D8: practice only (pronunciation concepts do not count for level-up); productive scoring of this feature waits for phone-level (GOP) scoring (`phonology/en.md`, Scoring).
- **Sources:** LFC [V Wikipedia "Lingua Franca Core" (secondary, citing Jenkins 2002 pp. 96–98), en.wikipedia.org, read 2026-12-09]; LE, Spanish, Portuguese, Hindi and Chinese chapters [I]; contrast notes in `docs/curriculum/en.md` §5 [V-doc].

### `labial-and-h-contrasts`
- **Form:** *v* (lip-teeth, voiced fricative) vs *w* (rounded lips, approximant) vs *b* (stop); *h* as a breathy glottal sound, distinct from silence and from a velar or uvular fricative.
- **Use:** Minimal pairs (*vest*/*west*, *ban*/*van*, *hat*/*at*) are frequent.
- **Pitfalls:** es speakers merge *b* and *v* and give *h* a velar sound. hi speakers have one labial approximant for *v* and *w*. pt-BR speakers confuse *h* and *r* (Brazilian initial *r* is glottal or velar). fr speakers drop *h* and sometimes add it before vowels. zh-Hans speakers replace *v* with *w*.
- **Teach and prove:** Minimal-pair choose, Say-it as practice. Proof: a hear-and-choose minimal-pair item, or an isolated-word minimal-pair Say-it where a v/w or b/v swap makes the other real word visible in the transcript. Under D8: practice only (pronunciation concepts do not count for level-up); productive scoring of this feature waits for phone-level (GOP) scoring (`phonology/en.md`, Scoring).
- **Sources:** LE, Spanish, Portuguese, Hindi and French chapters [I]; contrast notes in `docs/curriculum/en.md` §5 [V-doc].

### `schwa-and-weak-forms`
- **Form:** Schwa in unstressed syllables (*about*, *banana*, *-tion*); weak forms of *a*, *the*, *of*, *to*, *and*, *can*, *was*, *were*, *for*, *at*, *them*, *some*; strong forms at the end of a clause and for contrast.
- **Use:** Weak forms make up much of natural speech; without them listening at normal speed fails.
- **Pitfalls:** es, pt-BR and fr speakers give every syllable a full vowel. hi speakers use few weak forms. zh-Hans speakers give every syllable full weight.
- **Teach and prove:** Listening choose items and typed fill-blank from audio (the weak form heard, typed in full), Say-it with weak-form cards as practice. Proof: a receptive item (choose or type the word heard in its weak form); the transcript cannot see reduction. Under D8: practice only (pronunciation concepts do not count for level-up); productive scoring of this feature waits for phone-level (GOP) scoring (`phonology/en.md`, Scoring).
- **Sources:** Celce [I]; Roach [I]; contrast notes es and fr in `docs/curriculum/en.md` §5 [V-doc].

### `sentence-stress-and-rhythm`
- **Form:** Content words (nouns, main verbs, adjectives, adverbs, negatives) stressed; function words reduced; stressed syllables tend to come at roughly even intervals (stress-based rhythm, not strict isochrony: map judgement call 9).
- **Use:** Rhythm carries meaning and is central to intelligibility and listening.
- **Pitfalls:** es, fr, hi and zh-Hans speakers use a syllable-based rhythm; pt-BR speakers less so [I].
- **Teach and prove:** Listen-and-mark choose items, Say-it with rhythm cards as practice. Proof: a receptive item (choose the stressed words in a heard phrase), scored exactly. Under D8: practice only (pronunciation concepts do not count for level-up); productive scoring of this feature waits for phone-level (GOP) scoring (`phonology/en.md`, Scoring).
- **Sources:** Celce [I]; Roach [I]; contrast notes hi and zh-Hans in `docs/curriculum/en.md` §5 [V-doc].

### `sibilants-and-affricates`
- **Form:** *s*/*z* (*sip*, *zip*), *s*/*sh* (*sip*, *ship*), *sh*/*ch* (*ship*, *chip*), *j*/*y* (*jet*, *yet*); the voiced *zh* sound in *measure*, *vision*.
- **Use:** Frequent minimal pairs; *z* is the plural and third-person ending after voiced sounds.
- **Pitfalls:** es speakers lack *z* and *sh* and swap *j*/*y*. pt-BR speakers produce *ch* only before *i* [I]. fr speakers merge *sh*/*ch*. hi speakers may replace *z* with *j* [I]. zh-Hans speakers have no voiced *z* or *zh* and map *sh*/*ch* to their retroflex sounds.
- **Teach and prove:** Minimal-pair choose, Say-it as practice. Proof: a hear-and-choose item, or an isolated-word minimal-pair Say-it where the swap makes the other real word visible in the transcript. Under D8: practice only (pronunciation concepts do not count for level-up); productive scoring of this feature waits for phone-level (GOP) scoring (`phonology/en.md`, Scoring).
- **Sources:** LE, Spanish, Portuguese, Hindi and Chinese chapters [I]; LFC [I].

### `final-consonant-voicing`
- **Form:** Final voiced vs voiceless consonants (*bet*/*bed*, *cap*/*cab*, *back*/*bag*, *rice*/*rise*); the vowel before a voiced consonant is longer, and that length carries much of the contrast.
- **Use:** Many minimal pairs differ only here.
- **Pitfalls:** es and pt-BR speakers devoice or drop final obstruents. zh-Hans speakers have no final obstruents. fr speakers keep final voicing and do comparatively well [I].
- **Teach and prove:** Minimal-pair choose, Say-it as practice. Proof: a hear-and-choose item (which word: *bet* or *bed*), scored exactly; an isolated-word Say-it counts when the other member of the pair appears in the transcript. Under D8: practice only (pronunciation concepts do not count for level-up); productive scoring of this feature waits for phone-level (GOP) scoring (`phonology/en.md`, Scoring).
- **Sources:** Celce [I]; LE, Spanish, Portuguese and Chinese chapters [I]; LFC (pre-fortis clipping present) [V Wikipedia "Lingua Franca Core" (secondary, citing Jenkins 2002 pp. 96–98), en.wikipedia.org, read 2026-12-09].


### `aspirated-voiceless-stops`
- **Form:** *p*, *t*, *k* with a puff of air at the start of a word or stressed syllable (*pin*, *tie*, *come*), none after *s* (*spin*, *stay*, *sky*); *b*, *d*, *g* weakly voiced. Single-word pairs: *pin*/*bin*, *tie*/*die*, *come*/*gum* (`phonology/en.md`).
- **Use:** Aspiration, more than voicing, keeps *p t k* apart from *b d g* for English listeners; the LFC lists word-initial aspiration as core [V, secondary: Wikipedia "Lingua Franca Core", read 2026-12-09, citing Jenkins 2002 pp. 96–98].
- **Pitfalls:** es, pt-BR and fr speakers use unaspirated *p t k*, heard as *b d g* [I: Swan & Smith 2001]. zh-Hans speakers know aspiration from Mandarin but may hear English *b d g* as the unaspirated series [I]. hi speakers have phonemic aspiration and produce it easily; retroflex *t* is an Indian English feature, accepted [I].
- **Teach and prove:** Minimal-pair listening (choose), Say-it with a paper-strip card as practice. Proof: a hear-and-choose item (*pin* or *bin*), or an isolated-word minimal-pair Say-it where the other real word shows in the transcript. Under D8: practice only (pronunciation concepts do not count for level-up); productive scoring of this feature waits for phone-level (GOP) scoring (`phonology/en.md`, Scoring).
- **Sources:** `phonology/en.md` `aspirated-voiceless-stops` (S1, S2 [V]) [V-doc]; LFC status [V, secondary: Wikipedia "Lingua Franca Core", read 2026-12-09, citing Jenkins 2002 pp. 96–98]; LE [I]. Added 2026-12-09 after review B (`reviews/en.md`).
### `everyday-connectors`
- **Form:** *and*, *but*, *or*, *because*, *so*, *then*, *when*, *also*; *because* + clause vs *because of* + noun.
- **Use:** Joining simple sentences into short narratives and explanations.
- **Pitfalls:** es (*porque*), pt-BR (*porque*/*por que*) and fr (*pourquoi*/*parce que*) speakers confuse *why* and *because*. zh-Hans speakers use *because* and *so* together in one sentence (paired *yīnwèi* ... *suǒyǐ*). hi speakers use *that* as an all-purpose linker (*ki*) [I].
- **Teach and prove:** Choose-the-connector, transform (join two sentences), Say-it. One productive use = a correctly used connector joining two clauses in a free answer.
- **Sources:** CEFR A2 [I]; `can-do.md` §2 [V-doc].

### `invitations-and-arrangements`
- **Form:** Frames: *would you like to*, *do you want to*, *how about* + *-ing*, *let's*, *why don't we*; accepting (*sure*, *I'd love to*), declining with a reason (*sorry*, *I can't*); *are you free* + time; the present continuous for arrangements.
- **Use:** Making plans with friends and colleagues.
- **Pitfalls:** All groups produce *how about to go*. A refusal without a reason sounds curt in English; zh-Hans and hi speakers' indirect refusals may be heard as acceptance [I]. es, pt-BR and fr speakers use the present simple for the arrangement.
- **Teach and prove:** Scene target (invite, accept, decline), Say-it. One productive use = an invitation or a reasoned refusal correctly formed in a scene.
- **Sources:** CEFR A2 [I]; `can-do.md` §2 [V-doc].

### `online-transactions`
- **Form:** *sign up*, *log in*/*sign in*, *password*, *username*, *cart* (GA)/*basket* (BrE), *checkout*, *shipping* (GA)/*delivery*, *tracking number*, *order*, *refund*; address and date formats.
- **Use:** Booking, ordering, account forms, simple delivery problems.
- **Pitfalls:** All groups confuse *sign up* and *sign in*. es, pt-BR and fr speakers *reclaim* for *complain* (*reclamar*, *réclamer*). US address and date order.
- **Teach and prove:** Simulated form and order scene, typed fill-blank. One productive use = a correctly completed booking step or delivery-problem message in a scene.
- **Sources:** CEFR A2 [I]; `can-do.md` §2 [V-doc].

### `relaying-the-main-point`
- **Form:** *say*/*says* (+ *that*), *tell* + person, *according to*, *the message is about*; the past simple for reported events.
- **Use:** A2 mediation: passing on the gist of a short text, message or announcement.
- **Pitfalls:** es, pt-BR and fr speakers produce *said me* (from *decir*, *dizer*, *dire* + indirect object). All groups copy wording instead of picking the main point.
- **Teach and prove:** Mediation scene (read a notice, tell a friend), typed summary of one line. One productive use = a relayed main point with correct *say*/*tell* in a scene.
- **Sources:** CEFR A2 mediation [I]; `can-do.md` §2 [V-doc].

### `group-task-language`
- **Form:** *what do you think*, *shall we* (BrE)/*should we*, *let's*, *how about*, *good idea*, *I agree*, *who's going to*; *will* and *going to* for next steps.
- **Use:** Planning a simple practical task with others.
- **Pitfalls:** es (*estoy de acuerdo*), pt-BR (*estou de acordo*) and fr (*je suis d'accord*) speakers produce *I am agree*. *think about* vs *think of* for opinions.
- **Teach and prove:** Group scene target (plan a party), Say-it. One productive use = a correct suggestion or agreement turn in a scene.
- **Sources:** CEFR A2 [I]; `can-do.md` §2 [V-doc].

### `polite-requests`
- **Form:** *can*/*could*/*would you* + base verb, *could I*, *would you mind* + *-ing*, *please* (mid or end); the past form as politeness distance (*could*, *would*).
- **Use:** Requests to strangers, staff and colleagues; a bare imperative, even with *please*, can sound abrupt.
- **Pitfalls:** hi speakers use imperative + *please*, since Hindi marks respect on the verb and English does not [I]. zh-Hans speakers use *please give me* or *I want* [I]. es speakers ask with a present-tense question (*me das*). All groups produce *would you mind to*.
- **Teach and prove:** Scene target (the same favour asked of a stranger and of a friend), choose-the-frame by relationship, Say-it. One productive use = the softer frame chosen for a stranger (and a plainer one accepted for a friend) in a scene; the bare *would like*/*could* forms are proved under `would-like-and-could`.
- **Sources:** PEU, entries on requests [I]; LE, Hindi and Chinese chapters [I]; contrast notes hi in `docs/curriculum/en.md` §5 [V-doc].

### `informal-messages`
- **Form:** Openings *hi*/*hey* + name; closings *see you*, *thanks*, *love*, *cheers* (BrE), *best*; contractions; common abbreviations (*thx*, *pls*, *btw*, *asap*, *lol*); subject drop at the start of message sentences is normal in texts.
- **Use:** Notes, texts and thank-you messages to friends.
- **Pitfalls:** fr, es and hi speakers write too formally (*dear*, full forms). pt-BR (*beijos*) and es (*besos*) speakers transfer kiss sign-offs, which in English (*xx*) are mainly BrE and intimate [I]. All groups over-use abbreviations in the wrong context.
- **Teach and prove:** Write-a-message items (typed), choose-the-register. One productive use = a short informal message with appropriate opening, closing and contractions.
- **Sources:** CEFR A2 [I]; CI [I].

## B1

### `present-perfect-vs-past-simple`
- **Form:** Past simple with finished-time adverbials (*yesterday*, *last* + period, *ago*, *in* + past year, *when* clauses); present perfect with unfinished or unspecified time (*today*, *this week*, *ever*, *never*, *recently*, *so far*, no time word). News pattern: present perfect to announce, past simple for the details.
- **Use:** The choice expresses whether the time is finished or connected to now (present relevance). GA allows the past simple with *just*, *already* and *yet* in informal speech; the grader must accept it (variety policy) [I].
- **Pitfalls:** fr speakers use the present perfect with finished-time adverbials (*passé composé*). Peninsular es speakers use the perfect for today's events and Latin American es speakers prefer the preterite; both map imperfectly. pt-BR speakers use the past simple where English needs the present perfect, since the *pretérito perfeito composto* means repeated or continuing action. hi speakers' Indian English input uses the present perfect with past adverbials. zh-Hans speakers map *le* and *guo* partly onto each. The single most persistent tense error for all five (map).
- **Teach and prove:** Choose-the-form with and without time-word cues, typed fill-blank in a short news text, Say-it (announce, then detail). One productive use = a correct tense choice in a free answer where the time reference, not a cue word in the item, decides it.
- **Sources:** EGP, B1 present perfect [I]; H&F [I]; LE, all five chapters [I]; contrast notes for all five in `docs/curriculum/en.md` §5 [V-doc].

### `present-perfect-for-since-just-yet`
- **Form:** Present perfect + *for* + a period, + *since* + a point in time; *how long have you* + participle. *just* (before the participle), *already* (mid-position or final), *yet* (final, in questions and negatives), *still* + negative.
- **Use:** States and situations lasting up to now; recent events and expectations. English uses a perfect, not the present, for duration up to now.
- **Pitfalls:** es (*desde hace* + present), pt-BR (*há*/*faz* + present) and fr (*depuis* + present) speakers use the present simple for duration; fr speakers also use *since* for periods. hi speakers produce present continuous + *since* + period, a common Indian English pattern [I]. zh-Hans speakers leave the verb unmarked.
- **Teach and prove:** Choose *for*/*since*, transform (present + duration prompt to present perfect), typed fill-blank, Say-it interview (*how long*). One productive use = a present perfect with *for* or *since* stating duration up to now in a free answer.
- **Sources:** EGP, B1 present perfect [I]; LE, Spanish, Portuguese and French chapters [I]; contrast notes es and fr in `docs/curriculum/en.md` §5 [V-doc].

### `present-perfect-continuous`
- **Form:** *have*/*has been* + *-ing*.
- **Use:** The duration of an activity up to now (*how long have you been* + *-ing*), and a recent activity with visible results. The simple present perfect is used for completed results and counted quantities, and with state verbs (`stative-verbs`).
- **Pitfalls:** All groups use it for counted results or with state verbs. es, pt-BR, fr and hi speakers use the present continuous for duration. zh-Hans speakers omit *been* [I].
- **Teach and prove:** Choose-the-form (simple vs continuous perfect), typed fill-blank, scene target (explain why you look tired). One productive use = a correctly formed present perfect continuous for duration or recent activity in a free answer.
- **Sources:** EGP, B1 present perfect continuous [I]; PEU, entry on present perfect progressive [I].

### `past-perfect`
- **Form:** *had* + past participle; contraction *'d* (ambiguous with *would*). Common with *when*, *by the time*, *already*, *before*, *after*, *because*.
- **Use:** The earlier of two past events in a narrative, when order matters and is not clear from *before*/*after* (with those it is often optional).
- **Pitfalls:** hi speakers' Indian English input uses the past perfect for a simple past [I]. es and pt-BR speakers sometimes use it as a general remote past [I]. zh-Hans speakers under-use it. All groups misread *'d*.
- **Teach and prove:** Transform (two past events into one sentence), choose-the-form, Say-it story. One productive use = a past perfect correctly marking an earlier event in a free narrative.
- **Sources:** EGP, B1 past perfect [I]; PEU, entry on past perfect [I].

### `used-to-past-habits`
- **Form:** *used to* + base verb (pronounced with *s*, not *z*); negative *didn't use to* (*didn't used to* is common and accepted); question *did you use to*. No present form: present habits use *usually*. Distinct from *be used to* + *-ing* (accustomed), recognition at B1.
- **Use:** Past habits and states that are no longer true.
- **Pitfalls:** es (*soler*) and pt-BR (*costumar*) speakers produce *I use to* for present habits. All groups confuse *used to* + verb with *be used to* + *-ing*. fr speakers use the imperfect-like past continuous for habits.
- **Teach and prove:** Transform (then vs now prompts), choose-the-form, Say-it (how your life has changed). One productive use = *used to* or *didn't use to* + base verb for a past habit in a free answer.
- **Sources:** EGP, B1 *used to* [I]; PEU, entries on *used to* and *be used to* [I].

### `future-forms-compared`
- **Form:** *will* (prediction, decision now, promise, offer), *be going to* (plan, evidence), present continuous (personal arrangement), present simple (timetables and schedules: departures, opening times).
- **Use:** Choosing the form that fits the speaker's stance; several are often both acceptable, and the grader should accept any natural choice.
- **Pitfalls:** es, pt-BR and fr speakers use the present simple for plans and arrangements. All groups use *will* for every future. zh-Hans speakers leave futures to time words [I].
- **Teach and prove:** Choose-the-form in context, scene target (plan a trip: timetable, plan, arrangement, offer), Say-it. One productive use = a contextually appropriate future form (not cued) in a free answer.
- **Sources:** EGP, B1 future [I]; PEU, entries on the future [I].

### `zero-and-first-conditional`
- **Form:** Zero: *if* + present, present. First: *if* + present, *will* + base verb. *unless* = *if* ... *not*. Future time clauses with *when*, *as soon as*, *before*, *after*, *until* take the present, not *will*. Comma when the *if* clause comes first.
- **Use:** General truths (zero) and real, likely future conditions (first).
- **Pitfalls:** zh-Hans speakers put *will* in the *if* clause (conditionals marked by conjunctions, not tense). fr speakers (*quand* + future) and pt-BR speakers (*quando* + future subjunctive) put *will* in *when* clauses [I]. All groups produce *unless* + negative.
- **Teach and prove:** Transform (combine cause and result), choose-the-form, typed fill-blank, Say-it (what will you do if...). One productive use = a correctly formed first conditional or future time clause without *will* in the subordinate clause, in a free answer.
- **Sources:** EGP, B1 conditionals [I]; LE, all five chapters [I]; contrast notes zh-Hans in `docs/curriculum/en.md` §5 [V-doc].

### `second-conditional`
- **Form:** *if* + past simple, *would* (*'d*) + base verb; *were* for all persons is the standard written form, *was* with *I*/*he*/*she*/*it* is common in speech and accepted. *if I were you* as a chunk for advice. No *would* in the *if* clause.
- **Use:** Unreal present and unlikely future situations; past form = distance from reality, not past time.
- **Pitfalls:** All groups put *would* in the *if* clause. zh-Hans speakers do not backshift. es and pt-BR speakers (imperfect subjunctive) and fr speakers (*si* + imperfect) have a structural model and do comparatively well, but may use *will* in the main clause [I].
- **Teach and prove:** Transform (real to unreal), choose-the-form, Say-it (what would you do if...). One productive use = a correctly formed second conditional in a free answer.
- **Sources:** EGP, B1 second conditional [I]; PEU, entry on *if* [I]; contrast notes zh-Hans in `docs/curriculum/en.md` §5 [V-doc].

### `passive-present-past`
- **Form:** *am*/*is*/*are* + past participle; *was*/*were* + past participle; *by* + agent only when the agent is new or important.
- **Use:** Focus on the action or the thing affected when the agent is unknown, obvious or unimportant (products, processes, history).
- **Pitfalls:** zh-Hans and hi speakers omit *be*. es (*se habla*), pt-BR (*fala-se*) and fr (*on parle*) speakers use an impersonal active (*one*, *they*, or a calque with *it*) where English uses the passive. All groups passivise verbs with no object (`unaccusative-and-ergative-verbs`).
- **Teach and prove:** Transform (active to passive), choose-the-form, typed fill-blank in a process text. One productive use = a correctly formed present or past passive in a free answer.
- **Sources:** EGP, B1 passive [I]; PEU, entry on passive structures [I].

### `defining-relative-clauses`
- **Form:** *who* (people), *which* (things), *that* (people and things; the more common choice for things in GA), *where* (places), *whose* (possession), *when* (times). The relative pronoun can be left out when it is the object. No comma. No resumptive pronoun inside the clause.
- **Use:** Identifying which person or thing is meant; defining words.
- **Pitfalls:** zh-Hans speakers transfer the pre-nominal relative order. hi speakers transfer the correlative (*jo* ... *vah*) pattern and add a resumptive pronoun [I]. fr speakers (*ce que*) and others use *what* as a relative after a noun. es and pt-BR speakers may add a resumptive pronoun, as in colloquial Spanish and Portuguese [I].
- **Teach and prove:** Transform (join two sentences), choose-the-pronoun, definition-writing typed items. One productive use = a correct defining relative clause, with or without an omitted object pronoun, in a free answer.
- **Sources:** EGP, B1 relative clauses [I]; LE, Chinese and Hindi chapters [I]; contrast notes zh-Hans in `docs/curriculum/en.md` §5 [V-doc].

### `reported-statements`
- **Form:** *say* (+ *that*) + clause; *tell* + person (+ *that*) + clause. Backshift after a past reporting verb: present → past, *will* → *would*, *can* → *could*, present perfect and past simple → past perfect (optional for past simple); no backshift is needed when the content is still true. Pronouns and time words shift (*today* → *that day*, *tomorrow* → *the next day*, *here* → *there*). *that* is optional.
- **Use:** Passing on what someone said.
- **Pitfalls:** es, pt-BR and fr speakers produce *said me* and *told that*. zh-Hans speakers do not backshift. hi speakers mix direct pronouns into indirect speech (Hindi reports with *ki* + the original words) [I].
- **Teach and prove:** Transform (direct to reported), choose *say*/*tell*, mediation scene. One productive use = a reported statement with correct *say*/*tell* and tense in a free answer.
- **Sources:** EGP, B1 reported speech [I]; PEU, entries on indirect speech and *say*/*tell* [I].

### `indirect-questions`
- **Form:** Polite frames (*do you know*, *could you tell me*, *I wonder*, *I'd like to know*) + wh-word or *if*/*whether* + statement word order, with no *do*.
- **Use:** Polite questions to strangers and staff; more indirect than a direct question.
- **Pitfalls:** All groups keep question order inside the frame. hi speakers' Indian English input inverts in indirect questions; feedback follows map judgement call 2 (proposed: error before C1, explained as an Indian English feature at C1). All groups keep *do*/*does*.
- **Teach and prove:** Transform (direct to indirect), choose-the-order, scene target (ask at an information desk). One productive use = an indirect question with statement order and no *do* in a scene.
- **Sources:** EGP, B1 indirect questions [I]; LE, Hindi chapter [I]; contrast notes hi in `docs/curriculum/en.md` §5 [V-doc].

### `reported-questions-requests`
- **Form:** *ask* + *if*/*whether* + statement order; *ask* + wh-word + statement order; *tell*/*ask* + object + *to*-infinitive, negative *not to*.
- **Use:** Passing on questions, instructions and requests.
- **Pitfalls:** All groups keep question order and *do*. es, pt-BR and fr speakers use *say* + person + *to* or a *that* clause with a subjunctive model. *asked to me* (preposition added) [I].
- **Teach and prove:** Transform (direct to reported), choose-the-form, mediation scene. One productive use = a correctly reported question or request in a free answer.
- **Sources:** EGP, B1 reported questions [I]; PEU, entry on indirect speech [I].

### `subject-object-questions`
- **Form:** When *who* or *what* is the subject, the verb follows directly with no *do* (*who* + verb-*s*, *what* + verb-*ed*). When it is the object, normal *do*-support applies.
- **Use:** Asking who did something or what happened.
- **Pitfalls:** All groups over-apply *do* after learning it (*who did call*, *what did happen*). hi and zh-Hans speakers keep the wh-word in place [I].
- **Teach and prove:** Choose subject vs object question for a given answer, transform. One productive use = a correct subject question with no auxiliary in a free answer.
- **Sources:** EGP, B1 subject questions [I]; PEU, entry on questions [I].

### `question-tags`
- **Form:** Auxiliary + pronoun, with reversed polarity (positive clause → negative tag and the reverse); *I am* → *aren't I*; imperative → *will you*; *let's* → *shall we*. Falling intonation for checking, rising for a real question (`intonation-questions-lists-tags`).
- **Use:** Checking, inviting agreement, softening.
- **Pitfalls:** hi speakers use an invariant tag (*isn't it*, *na*; Indian English), recognised, with the auxiliary-matching tag taught for GA; feedback follows map judgement call 2 (proposed: "in American English", never marked wrong). es and pt-BR speakers use *no?* (*¿no?*, *né?*); fr speakers *isn't it* for *n'est-ce pas*; zh-Hans speakers *right?* for *duì ba*. Invariant *right?* is normal informal GA and accepted. Polarity and auxiliary errors for all.
- **Teach and prove:** Choose-the-tag, typed fill-blank, Say-it with intonation. One productive use = a correctly matched tag (auxiliary, pronoun, polarity) in a free answer.
- **Sources:** EGP, B1 question tags [I]; LE, Hindi chapter [I]; contrast notes hi in `docs/curriculum/en.md` §5 [V-doc].

### `modals-of-deduction-present`
- **Form:** *must* (certain yes), *can't* (certain no), *might*, *may*, *could* (possible) + base verb, + *be*, or + *be* + *-ing*.
- **Use:** Showing how sure you are about the present.
- **Pitfalls:** All groups use *mustn't* for certain no; es (*no debe de*), pt-BR (*não deve*) and fr (*ne doit pas*) speakers transfer their negated deductive modal [I]. All groups use *can* for a specific possibility. zh-Hans speakers rely on *maybe* as an adverb only (*kěnéng*) [I].
- **Teach and prove:** Choose-the-modal from picture evidence, transform (*I'm sure* prompt), Say-it. One productive use = a correctly chosen deduction modal in a free answer.
- **Sources:** EGP, B1 modals of deduction [I]; PEU, entry on *must* (certainty) [I].

### `gerunds-and-infinitives-extended`
- **Form:** *-ing* after prepositions (including *to* in *look forward to*), and as subject; verb + object + *to*-infinitive (*want*, *ask*, *tell*, *expect*, *help*); *make* and *let* + object + bare infinitive (*help* with or without *to*); verbs whose meaning changes: *stop*, *remember*, *forget*, *try* + *to* vs + *-ing*.
- **Use:** Combining actions and wishes about others.
- **Pitfalls:** es, pt-BR and fr speakers produce *want that you* (subjunctive model) and *before to leave* (*antes de*, *avant de* + infinitive). All groups produce *make me to*, *let me to*, *look forward to see*.
- **Teach and prove:** Choose-the-form, transform, typed fill-blank. One productive use = a correct pattern in a free answer (verb + object + *to*, *make*/*let* + bare verb, or preposition + *-ing*).
- **Sources:** EGP, B1 verb patterns [I]; LE, Spanish, Portuguese and French chapters [I].

### `articles-specific-generic`
- **Form:** *a* for first mention, *the* for later mention; *the* with unique things, superlatives, ordinals, *same*, *only*; zero article with most country, city, street, lake and single-mountain names, *the* with plural and union names (*the US*, *the UK*, *the Netherlands*), rivers, oceans and mountain ranges; institutions used for their purpose without *the* (*school*, *church*, *bed*, *prison*; *hospital* in BrE, *the hospital* in GA); *at home*, *by bus*; titles + names with no article; *play the* + instrument.
- **Use:** Signalling what the listener can identify.
- **Pitfalls:** zh-Hans and hi speakers omit articles (persistent to C1, H&F). pt-BR speakers add *the* before names and titles (Portuguese uses an article with them). es, pt-BR and fr speakers add *the* before *next week* and before country names.
- **Teach and prove:** Choose-the-article in a short text, typed fill-blank, proofreading transform. One productive use = a bounded item (a short typed answer or uncued cloze with 4–6 article decisions) with at least 5 of 6 correct; the free paragraph is practice.
- **Sources:** EGP, B1 articles [I]; H&F [I]; LE, Chinese and Hindi chapters [I]; contrast notes hi, zh-Hans and pt-BR in `docs/curriculum/en.md` §5 [V-doc].

### `phrasal-verb-word-order`
- **Form:** Separable transitive phrasal verbs: a noun object goes before or after the particle; a pronoun object must go between verb and particle. Inseparable ones (*look after*, *look for*, *get on*, *come across*) keep the object after the particle. Three-part verbs (*look forward to*, *get on with*, *run out of*) keep the object at the end. Intransitive ones take no object.
- **Use:** Speaking naturally with the A2 phrasal verbs.
- **Pitfalls:** All groups put a pronoun after the particle. Romance speakers avoid phrasal verbs altogether. zh-Hans and hi speakers have no model [I].
- **Teach and prove:** Transform (noun object → pronoun), choose-the-order, typed fill-blank. One productive use = a separable phrasal verb with a pronoun object in the right position in a free answer.
- **Sources:** EGP, B1 phrasal verbs [I]; PEU, entry on phrasal verbs [I].

### `so-such-too-enough`
- **Form:** *so* + adjective or adverb (*so many*, *so much* + noun); *such* (*a*/*an*) + (adjective) + noun; *too* + adjective (+ *for* + person, + *to*-infinitive) for excess; adjective + *enough*, *enough* + noun; result clauses *so*/*such* ... *that*.
- **Use:** Degree, excess, sufficiency and result.
- **Pitfalls:** pt-BR speakers use *too* for "very" (*demais*) [I]; zh-Hans speakers likewise (*tài* in exclamations) [I]. All groups put *enough* before an adjective and *a* before *such* (*a such*).
- **Teach and prove:** Choose-the-form, transform (two sentences → one with *so*/*such* ... *that*), typed fill-blank. One productive use = a correct *so*/*such*/*too*/*enough* structure in a free answer.
- **Sources:** EGP, B1 [I]; PEU, entries on *so*/*such*, *too*, *enough* [I].

### `ed-ing-adjectives`
- **Form:** Pairs *bored*/*boring*, *interested*/*interesting*, *tired*/*tiring*, *excited*/*exciting*, *confused*/*confusing*, *surprised*/*surprising*, *embarrassed*/*embarrassing*, *worried*/*worrying*. *-ed* describes the person who feels; *-ing* describes the cause.
- **Use:** Feelings and reactions.
- **Pitfalls:** All groups say *I'm boring* for *I'm bored*. es speakers map *estar aburrido* / *ser aburrido* imperfectly [I]. es *embarazada* (pregnant) vs *embarrassed* is a false friend. zh-Hans speakers use one form for both [I].
- **Teach and prove:** Choose-the-form, typed fill-blank, Say-it about an experience. One productive use = a correct *-ed* or *-ing* adjective in a free answer.
- **Sources:** EGP, B1 participle adjectives [I]; LE, Spanish, Portuguese and French chapters [I].

### `reflexive-pronouns-and-each-other`
- **Form:** *myself*, *yourself*, *himself*, *herself*, *itself*, *ourselves*, *yourselves*, *themselves*; *by* + reflexive = alone; emphatic use; *each other*/*one another* for reciprocal actions. Many Romance pronominal verbs are not reflexive in English: *get up*, *sit down*, *feel*, *remember*, *relax*, *worry*, *complain*, *meet*; *wash*, *dress* and *shave* usually take no reflexive. *enjoy* and *behave* often do.
- **Use:** Subject and object are the same person; emphasis; doing alone.
- **Pitfalls:** es, pt-BR and fr speakers add reflexives (*feel myself*, *remember myself*). zh-Hans speakers use one form for all persons (*zìjǐ*) [I]. All groups confuse *themselves* with *each other*. *hisself*, *theirselves* are nonstandard.
- **Teach and prove:** Choose (reflexive, *each other*, nothing), typed fill-blank. One productive use = a correct reflexive or reciprocal, or a correctly non-reflexive verb, in a free answer.
- **Sources:** EGP, B1 reflexive pronouns [I]; LE, Spanish, Portuguese and French chapters [I].

### `quantifiers-both-either-neither`
- **Form:** For two: *both* (plural verb), *either* (one of two, singular verb), *neither* (none of two, singular verb; plural common with *neither of*), *both* ... *and*, *either* ... *or*, *neither* ... *nor*. For more than two: *all*, *none* (singular or plural verb), *each*, *every* (reviewing `all-every-each`).
- **Use:** Talking about pairs and groups.
- **Pitfalls:** fr speakers produce *all the two* (*tous les deux*). All groups mix *both* ... *or* and add *not* to *neither* (double negation). zh-Hans speakers use *all* for two (*dōu*) [I]. *the both* from es (*los dos*) and pt-BR (*os dois*) [I].
- **Teach and prove:** Choose-the-quantifier, typed fill-blank. One productive use = a correct quantifier for two or more with correct agreement in a free answer.
- **Sources:** EGP, B1 quantifiers [I]; PEU, entries on *both*, *either*, *neither* [I].

### `adjective-order`
- **Form:** The usual order before a noun: opinion, size, (physical quality), age, shape, colour, origin, material, purpose or type. In practice rarely more than three. Commas separate adjectives of the same kind (coordinate adjectives), not adjectives of different kinds.
- **Use:** Natural-sounding description; the order is a strong tendency, not an absolute rule [I].
- **Pitfalls:** es, pt-BR and fr speakers place adjectives after the noun and join them with *and*. zh-Hans speakers transfer *de* between adjectives [I]. All groups put colour before size.
- **Teach and prove:** Reorder transform, choose-the-order, scene target (describe a lost item). One productive use = a noun phrase with two or more adjectives in correct order in a free answer.
- **Sources:** EGP, B1 adjective order [I]; PEU, entry on adjective order [I].

### `so-neither-responses`
- **Form:** *so* + auxiliary + subject (agreeing with a positive), *neither*/*nor* + auxiliary + subject (agreeing with a negative); the auxiliary matches the first speaker's tense (*do*, *did*, *am*, *can*, *have*). *too* and *either* at the end; informal *me too*, *me neither* (*me either* is also heard in GA) [I].
- **Use:** Short agreement in conversation.
- **Pitfalls:** All groups keep statement order (*so I do*) or the wrong auxiliary. hi speakers use *me also* (Indian English, from *main bhī*) [I]. zh-Hans speakers produce *I also am* (*wǒ yě shì*) [I]. es, pt-BR and fr speakers have clear equivalents (*yo también*/*tampoco*, *eu também*/*nem eu*, *moi aussi*/*moi non plus*) but choose the auxiliary wrongly.
- **Teach and prove:** Choose-the-response, Say-it in dialogue. One productive use = a correctly formed *so*/*neither* response in a dialogue turn.
- **Sources:** EGP, B1 [I]; LE, all five chapters [I].

### `negative-questions-and-answers`
- **Form:** Negative yes/no questions with contracted *n't* (*don't you*, *isn't it*). Answers follow the facts: *yes* for a positive fact, *no* for a negative fact, whatever the polarity of the question.
- **Use:** Surprise, expecting agreement, confirming; *why don't you* + verb is a suggestion.
- **Pitfalls:** zh-Hans speakers answer by agreement with the question (*duì*), so *yes* comes out meaning "right, I don't" [I]. hi speakers do the same [I]. es and pt-BR speakers produce double *no* answers that are ambiguous in English [I].
- **Teach and prove:** Choose-the-answer, Say-it in dialogue. One productive use = a correct *yes*/*no* + short answer to a negative question in a dialogue.
- **Sources:** PEU, entry on negative questions [I]; LE, Chinese and Hindi chapters [I].

### `unaccusative-and-ergative-verbs`
- **Form:** Intransitive verbs of happening, appearing and changing state that take no object and no passive: *happen*, *occur*, *arrive*, *appear*, *disappear*, *die*, *fall*, *exist*, *seem*, *become*. Alternating (ergative) verbs used with and without an object: *open*, *close*, *break*, *change*, *increase*, *decrease*, *grow*, *start*, *stop*, *begin*, *end*, *move*.
- **Use:** Describing events and changes without an agent.
- **Pitfalls:** zh-Hans speakers over-passivise (*was happened*, *is disappeared*) [I]. es, pt-BR and fr speakers transfer reflexive forms (*abrirse*, *abrir-se*, *s'ouvrir*) as *opened itself*. All groups use intransitives transitively (*disappear* something; *die* for *kill*).
- **Teach and prove:** Choose (active, passive, both), transform, typed fill-blank in a news text. One productive use = an unaccusative verb in the active, or an alternating verb used intransitively, in a free answer.
- **Sources:** PEU, entries on ergative verbs [I]; LE, Chinese and Spanish chapters [I].

### `subject-verb-agreement`
- **Form:** The verb agrees with the head of the subject, not the nearest noun; *each*, *every*, *everyone*, *everybody*, *nobody* are singular; *news*, *mathematics*, *physics* are singular; *police*, *people*, *cattle*, *clothes*, *jeans*, *scissors* are plural; collective nouns (*team*, *family*, *government*) are usually singular in GA, singular or plural in BrE; *a number of* + plural verb, *the number of* + singular; *one of the* + plural noun + singular verb.
- **Use:** Accurate written and spoken English; native speech has attraction errors and informal *there's* + plural.
- **Pitfalls:** zh-Hans speakers have no agreement. es (*las noticias*), pt-BR (*as notícias*) and fr (*les nouvelles*) speakers use a plural verb with *news*. All groups make attraction errors over long subjects and use *police is*. Both GA and BrE collective agreement are accepted.
- **Teach and prove:** Choose-the-verb, proofread transform, typed fill-blank. One productive use = a correctly agreeing verb after a long or tricky subject in a free answer.
- **Sources:** PEU, entries on agreement and collective nouns [I]; H&F [I]; Quirk et al., concord [I].

### `work-and-study-vocab`
- **Form:** *job*, *work* (uncountable), *career*, *apply*, *application*, *résumé* (GA)/*CV* (BrE), *interview*, *salary*, *boss*, *coworker*/*colleague*; *grade* (GA)/*year* (BrE), *high school*, *college* (GA: university; BrE: post-16 education), *major*, *degree*, *semester*/*term*, *professor*, *take*/*pass* an exam. EVP B1 [I].
- **Use:** Applications, workplaces, schools and universities.
- **Pitfalls:** All groups use *a work*. fr *passer un examen* means take, not pass. es *carrera* means a degree course [I]. hi speakers' Indian English *pass out* (graduate) is recognised as Indian English [I]. *college* differs between GA and BrE.
- **Teach and prove:** Choose items, scene target (job interview), typed fill-blank. One productive use = a correct work or study word in a scene.
- **Sources:** EVP B1 [I]; PEU, entry on British and American English [I].

### `technology-internet-vocab`
- **Form:** *phone*, *cell phone* (GA)/*mobile* (BrE), *laptop*, *app*, *download*, *upload*, *log in*, *sign up*, *password*, *account*, *charger*, *battery*, *link*, *post*, *share*, *update*, *online*, *the internet*. EVP B1 [I].
- **Use:** Devices, apps and online actions.
- **Pitfalls:** *in the internet* for *on the internet* from all groups. Romance speakers use loanwords with shifted meanings [I].
- **Teach and prove:** Choose items, typed fill-blank, scene target (help someone set up an app). One productive use = a correct technology word in a scene.
- **Sources:** EVP B1 [I].

### `housing-vocab`
- **Form:** *rent*, *landlord*, *tenant*, *lease*, *deposit*, *utilities* (GA)/*bills*, *apartment*/*flat*, *roommate* (GA)/*flatmate* (BrE), *neighbor*/*neighbour*, *repair*, *plumber*; *rent from* / *rent to*. EVP B1 [I].
- **Use:** Renting, buying, repairs and neighbours.
- **Pitfalls:** fr *louer*, es *alquilar*, pt-BR *alugar* cover both renting and letting; fr *location* means rental. *house* vs *home*.
- **Teach and prove:** Choose items, scene target (call a landlord), typed fill-blank. One productive use = a correct housing word in a scene.
- **Sources:** EVP B1 [I].

### `everyday-admin-vocab`
- **Form:** *bank account*, *checking* (GA)/*current* (BrE) account, *savings*, *ATM*, *PIN*, *form*, *fill out* (GA)/*fill in* (BrE), *sign*, *signature*, *appointment*, *insurance*, *ID*, *passport*, *deadline*, *fee*. EVP B1 [I].
- **Use:** Banks, forms, appointments, insurance and official letters.
- **Pitfalls:** es (*firma*) speakers use *firm* for signature; pt-BR *firma* = company and also signature (formal, *reconhecer firma*), so pt-BR speakers share the risk [I]. *appointment* vs *date* confusion. *sign* (verb) vs *signature* (noun).
- **Teach and prove:** Form-based items, scene target (open a bank account). One productive use = a correct admin word in a scene.
- **Sources:** EVP B1 [I].

### `false-friends`
- **Form:** Cognates with a different English meaning, keyed by native language. es: *actualmente*, *embarazada*, *librería*, *asistir*, *realizar*, *sensible*, *carpeta*, *éxito*, *constipado*, *exquisito*. pt-BR: *pretender*, *puxar*, *atualmente*, *livraria*, *assistir*, *esquisito*. fr: *actuellement*, *éventuellement*, *librairie*, *assister*, *sensible*, *blesser*, *location*, *achever*. hi and zh-Hans have few cognates; for hi, Indian English usages (*prepone*, *cousin-brother*, *out of station*) are variety features, not false friends.
- **Use:** Avoiding misunderstandings in reading and speaking.
- **Pitfalls:** The English side (*actually*, *pregnant*, *library*, *attend*, *realize*, *sensitive*, *folder*, *success*, *have a cold*; *intend*, *pull*, *currently*, *bookstore*, *watch*, *strange*; *eventually*, *wound*, *rental*, *finish*) needs checking per variety (map judgement call 10). es *exquisito* means delicious, not *exquisite* in every use [I].
- **Teach and prove:** Choose-the-meaning items keyed to the learner's native language, translate. One productive use = the correct English word chosen where the false friend would mislead, in a translate or scene item.
- **Sources:** LE, Spanish, Portuguese and French chapters [I]; PEU [I]; contrast notes `false-friends` es, pt-BR and fr in `docs/curriculum/en.md` §5 [V-doc].

### `phrasal-verbs-by-particle`
- **Form:** Particle meanings as groups: *up* (completion, increase: *use up*, *speed up*, *grow up*), *down* (decrease, recording: *slow down*, *write down*), *out* (to the end, discovery, exit: *run out*, *find out*, *sell out*), *off* (separation, departure, stopping: *set off*, *turn off*), *on* (continuation: *go on*, *carry on*, *keep on*), *back* (return), *away* (removal). EVP B1 [I].
- **Use:** Guessing and remembering phrasal verbs; the meanings are tendencies, not rules.
- **Pitfalls:** Romance speakers prefer the Latinate synonym. All groups take particle meanings too literally.
- **Teach and prove:** Sort-by-particle choose items, typed fill-blank of the particle. One productive use = a correct phrasal verb in a free answer.
- **Sources:** EVP B1 [I]; PEU, entry on phrasal verbs [I].

### `dependent-prepositions`
- **Form:** Adjective + preposition (*good at*, *interested in*, *afraid of*, *proud of*, *married to*, *responsible for*, *different from*; GA also *different than*, BrE also *different to*); verb + preposition (*depend on*, *listen to*, *wait for*, *look at*, *belong to*, *agree with*, *pay for*, *apply for*); noun + preposition (*reason for*, *increase in*, *interest in*). No preposition with *discuss*, *enter*, *marry*, *call*, *answer*, *reach*.
- **Use:** Learned as chunks.
- **Pitfalls:** es and pt-BR speakers produce *depend of* (*depender de*) and *married with* (*casado con*, *casado com*); fr *dépendre de* likewise. hi speakers produce *discuss about* (also Indian English) [I]. zh-Hans speakers drop or add prepositions [I].
- **Teach and prove:** Choose-the-preposition, typed fill-blank. One productive use = a correct dependent preposition in a free answer.
- **Sources:** EVP B1 [I]; PEU, entries on prepositions after verbs and adjectives [I].

### `us-uk-spelling-and-vocabulary`
- **Form:** Spelling: *-or*/*-our*, *-er*/*-re* (*center*/*centre*), *-ize* (both) / *-ise* (BrE), single vs double *l* (*traveled*/*travelled*), *-og*/*-ogue*, *-se*/*-ce* (*defense*/*defence*; GA *license* for noun and verb), *program*/*programme*, *gray*/*grey*, *check*/*cheque*. Common pairs: *apartment*/*flat*, *elevator*/*lift*, *truck*/*lorry*, *gas*/*petrol*, *vacation*/*holiday*, *sidewalk*/*pavement*, *trash*/*rubbish*, *line*/*queue*, *mail*/*post*.
- **Use:** GA is produced; British forms are accepted everywhere and recognised (variety policy).
- **Pitfalls:** Mixing within one text is a style point, not an error. hi speakers' Indian English follows British spelling [I]. *pants* and *football* differ in meaning.
- **Teach and prove:** Matching choose items (fallback: choose-the-form per pair), recognition in reading; the grader accepts both. One productive use = a GA form (spelling such as *color*, *center*, *traveled*, or a GA word of a pair) produced in a typed answer from a British-form or native-language prompt; British forms are recognition only.
- **Sources:** PEU, entry on British and American English [I]; variety policy in `docs/curriculum/en.md` header [V-doc].

### `confusable-verb-pairs`
- **Form:** *make* (create, produce) vs *do* (activity, task); *say* (+ words, + *to* someone) vs *tell* (+ person); *bring* (toward the speaker) vs *take* (away); *borrow* vs *lend*; *look* (*at*), *see*, *watch*; *hear* vs *listen* (*to*); *speak* vs *talk*; *rob* (a person or place) vs *steal* (a thing); *rise* (no object) vs *raise* (object); *lie* (*lay*, *lain*) vs *lay* (*laid*, *laid*); native speakers often use *lay* for *lie* informally [I].
- **Use:** High-frequency verbs whose split the learner's language does not make.
- **Pitfalls:** es (*hacer*), pt-BR (*fazer*) and fr (*faire*) speakers merge *make*/*do*; es, pt-BR and fr speakers merge *say*/*tell* (*decir*, *dizer*, *dire*). pt-BR speakers merge *borrow*/*lend* (*emprestar*) [I]; zh-Hans speakers likewise (*jiè*) [I]. zh-Hans (*kàn*) and hi (*dekhnā*) speakers merge *look*/*see*/*watch* [I]. All groups confuse *rise*/*raise* and *rob*/*steal*.
- **Teach and prove:** Choose-the-verb in collocations, typed fill-blank, translate. One productive use = the correct member of a pair in a free answer.
- **Sources:** PEU, entries on each pair [I]; LE, all five chapters [I]; contrast notes `verb-noun-collocations` es and fr in `docs/curriculum/en.md` §5 [V-doc].

### `rhotic-r-and-flap-t`
- **Form:** GA approximant *r* pronounced after vowels (*car*, *hard*, *teacher*); the flapped *t* (and *d*) between vowels before an unstressed syllable (*water*, *better*, *city*), making *latter* and *ladder* sound alike in GA; dark [ɫ] (GA /l/ is "generally dark, but to varying degrees: before stressed vowels it is neutral or only slightly velarized"; RP has clear *l* before vowels) [V Wikipedia "English phonology" (secondary), en.wikipedia.org, read 2026-12-09], with *l* kept distinct from *r* and *n*.
- **Use:** GA *r* is encouraged in production from A1 and taught here at B1 as a concept; the flap is taught for recognition. The LFC (Jenkins 2000, 2002) counts rhotic [ɹ] as core and prefers non-flapped intervocalic [t] [V, secondary: Wikipedia "Lingua Franca Core", read 2026-12-09, citing Jenkins 2002 pp. 96–98], so [t] is always accepted, and British non-rhotic speech is accepted too (variety policy).
- **Pitfalls:** es and pt-BR speakers use a tap or trill; pt-BR speakers' initial *r* is a glottal or velar fricative and their *t*/*d* before *i* become affricates. fr speakers use a uvular *r* and drop post-vocalic *r* (accepted). hi speakers use a tap or trill and retroflex *t*/*d* (Indian English norm, intelligible, low priority). pt-BR speakers vocalise syllable-final *l* to [w] (*milk*, *feel*), as in Portuguese [I]. zh-Hans speakers (some southern varieties) confuse *l*/*n* and *l*/*r* [V-doc: map §5]. All groups hear the flap as *d*.
- **Teach and prove:** Listening choose items (flap vs *d*, *r* after vowels, *r* vs *l*), optional Say-it. Proof: a hear-and-choose item (flap heard as *t*, not *d*; *r* vs *l*), or an isolated-word Say-it of an *r*/*l* pair where a swap shows in the transcript; rhotic and non-rhotic production and [t] for the flap are all accepted. Under D8: practice only (pronunciation concepts do not count for level-up); productive scoring of this feature waits for phone-level (GOP) scoring (`phonology/en.md`, Scoring).
- **Sources:** Wells [I]; Celce [I]; contrast notes pt-BR, hi and fr in `docs/curriculum/en.md` §5 [V-doc].

### `linking-and-connected-speech`
- **Form:** Consonant-to-vowel linking across word boundaries; linking *r* in non-rhotic BrE (GA pronounces *r* anyway), intrusive *r* in BrE (recognition); glides *y* and *w* between vowels; elision of *t*/*d* in clusters; assimilation (*did you* with a *j* sound); contractions.
- **Use:** Mainly listening at normal speed; producing linking makes speech smoother.
- **Pitfalls:** All groups segment word by word in listening. zh-Hans speakers insert glottal stops before vowel-initial words and break words apart [I]. es and fr speakers resyllabify within their own systems and do relatively well with consonant-vowel linking [I].
- **Teach and prove:** Typed fill-blank from audio of linked speech, choose-what-you-heard, Say-it as practice. Proof: a receptive item (choose or type the words heard across a link); the transcript cannot show linking. Under D8: practice only (pronunciation concepts do not count for level-up); productive scoring of this feature waits for phone-level (GOP) scoring (`phonology/en.md`, Scoring).
- **Sources:** Celce [I]; Roach [I].

### `intonation-questions-lists-tags`
- **Form:** Falls on statements, wh-questions and commands; rises are typical on yes/no questions (a tendency; many yes/no questions fall) [I]; lists: rise on each item, fall on the last; tags: falling (checking, expecting agreement) vs rising (genuine question). Uptalk is recognised.
- **Use:** Intonation signals finality, openness and attitude.
- **Pitfalls:** zh-Hans speakers use pitch for lexical tone and flatten sentence intonation. fr speakers rise at phrase ends. hi speakers' Indian English intonation patterns differ (recognised) [I]. es and pt-BR speakers use a narrower pitch range [I].
- **Teach and prove:** Listening choose (rise vs fall meaning; checking vs asking tag), Say-it as practice (pitch display is an engine need, not built). Proof: a hear-and-choose item on what the contour means, scored exactly. Under D8: practice only (pronunciation concepts do not count for level-up); productive scoring of this feature waits for phone-level (GOP) scoring (`phonology/en.md`, Scoring).
- **Sources:** Celce [I]; Roach [I]; Wells 2006 [I].

### `compound-and-phrasal-verb-stress`
- **Form:** Compound nouns stress the first element (*bookshop*, *greenhouse*, vs the phrase *green house*); phrasal verbs stress the particle; phrasal nouns stress the first part (*takeoff*, *workout*); noun–verb pairs shift stress (*record*, *present*, *object*, *permit*, *increase*: noun first, verb second).
- **Use:** Stress distinguishes meaning and word class.
- **Pitfalls:** fr speakers stress the final syllable everywhere. es and pt-BR speakers stress cognates as in their own languages. hi and zh-Hans speakers give equal weight [I].
- **Teach and prove:** Listening choose (noun or verb; compound or phrase), Say-it pairs as practice. Proof: a hear-and-choose item (noun or verb reading from the stress), scored exactly. Under D8: practice only (pronunciation concepts do not count for level-up); productive scoring of this feature waits for phone-level (GOP) scoring (`phonology/en.md`, Scoring).
- **Sources:** Celce [I]; Roach [I].

### `spoken-fillers`
- **Form:** *um*, *uh* (GA), *er*, *erm* (BrE); *well*, *you know*, *I mean*, *like* (informal, especially younger GA speakers), *kind of*/*sort of*, *so*, *actually*, *right*, *okay*.
- **Use:** Holding the floor, hesitating, softening; overuse sounds sloppy.
- **Pitfalls:** All groups transfer their own fillers: es *este*, *pues*, *o sea*; pt-BR *né*, *tipo*, *então*; fr *euh*, *ben*, *du coup*; hi *matlab*, *achhā*; zh-Hans *nàge*, *jiùshì* [I]. *actually* used for "currently" (es, pt-BR, fr false friend).
- **Teach and prove:** Listening recognition, Say-it with a filler slot. One productive use = an appropriate English filler in a spoken turn.
- **Sources:** CEFR B1 [I]; `can-do.md` §2 [V-doc].

### `idioms`
- **Form:** The most frequent everyday idioms, selected from the EVP B1 idiom entries and learnt as wholes (selection to be made from the EVP, verify) [I].
- **Use:** Mainly recognition in speech and media; production of a few safe, frequent ones.
- **Pitfalls:** All groups translate their own idioms literally or use English idioms in the wrong register; dated idioms from textbooks sound odd.
- **Teach and prove:** Choose-the-meaning, gap-fill of the key word. One productive use = a frequent idiom used correctly in a scene; most idioms are recognition only.
- **Sources:** EVP B1 [I]; `can-do.md` §2 [V-doc].

### `sequencing-a-story`
- **Form:** *first*, *then*, *next*, *after that*, *afterwards*, *later*, *finally*, *in the end* (eventually) vs *at the end* (of something), *suddenly*, *meanwhile*, *while*, *as soon as*, *before*/*after* + *-ing*; past simple for events, past continuous for background, past perfect for earlier events.
- **Use:** Telling a story or plot in order.
- **Pitfalls:** es (*después*), pt-BR (*depois*) and fr (*après*) speakers use *after* alone as an adverb. All groups confuse *at the end* and *in the end*, and *finally* and *at last*. Tense mixing (the historic present is acceptable in informal storytelling).
- **Teach and prove:** Reorder events, Say-it story from pictures, typed short story. One productive use = a story turn with a correct sequencer and past form.
- **Sources:** CEFR B1 [I]; `can-do.md` §2 [V-doc].

### `expressing-opinion`
- **Form:** *I think*, *I believe*, *in my opinion*, *I'd say*, *I (don't) agree*, *I'm not sure*; *I think so* / *I don't think so*; negation on *think* (*I don't think* + positive clause) preferred to a negative clause after *I think*.
- **Use:** Giving and asking for opinions with a reason.
- **Pitfalls:** es (*creo que sí*), pt-BR (*acho que sim*) and fr (*je pense que oui*) speakers produce *I think yes*. es, pt-BR and fr speakers produce *I am agree*. fr (*selon moi*) and hi (Indian English) speakers use *according to me*, which sounds odd in GA [I].
- **Teach and prove:** Scene target (discuss a topic), choose-the-frame, Say-it. One productive use = an opinion with a correct frame and a reason in a scene.
- **Sources:** CEFR B1 [I]; `can-do.md` §2 [V-doc].

### `cause-and-consequence`
- **Form:** *because* + clause, *because of* + noun, *since*, *as*, *so*, *that's why*, *as a result*, *therefore* (formal), *due to* + noun (formal), *so*/*such* ... *that*.
- **Use:** Reasons and results in speech and writing.
- **Pitfalls:** zh-Hans speakers pair *because* and *so*. es (*por eso*) and fr (*c'est pour ça*) speakers produce *for that*. hi speakers use *due to which* (Indian English) [I]. All groups use *due to* + clause.
- **Teach and prove:** Transform (join cause and result), choose-the-connector. One productive use = a correctly used causal connector in a free answer.
- **Sources:** CEFR B1 [I]; `can-do.md` §2 [V-doc].

### `complaints-and-problems`
- **Form:** *I'm afraid*, *there's a problem with*, *I'd like to complain about*, *could you*, *I was wondering if*; present perfect for a current problem; *refund*, *replacement*, *exchange*.
- **Use:** Explaining a problem and asking for a solution politely.
- **Pitfalls:** es, pt-BR and fr speakers *reclaim* (*reclamar*, *réclamer*). zh-Hans and hi speakers may sound too direct or too deferential by turns [I]. All groups use the past simple for a current problem.
- **Teach and prove:** Scene target (complain in a hotel or online), Say-it. One productive use = a polite complaint with a request for a solution in a scene.
- **Sources:** CEFR B1 [I]; `can-do.md` §2 [V-doc].

### `hopes-plans-ambitions`
- **Form:** *hope* + *to* / + *that* clause (present or *will*), *plan to*, *want to*, *would like to*, *would love to*, *be going to*, *intend to*, *dream of* + *-ing*.
- **Use:** Talking about the future you want.
- **Pitfalls:** es (*esperar*) and pt-BR (*esperar*) speakers confuse *hope*, *wait* and *expect*. es and pt-BR speakers use *pretend* for *intend* (*pretender*). All groups use *wish* where *hope* is needed and *dream to*.
- **Teach and prove:** Scene target (talk about your plans), choose-the-pattern. One productive use = a hope or plan with correct verb pattern and future form in a free answer.
- **Sources:** CEFR B1 [I]; `can-do.md` §2 [V-doc].

### `online-comments-and-replies`
- **Form:** Reactions and replies (*congrats*, *thanks for sharing*, *same here*, *what do you mean by*), @-mentions, quoting, informal abbreviations (*imo*, *tbh*, *idk*), emoji; capitals read as shouting; *haha* and *lol* for laughter.
- **Use:** Commenting on posts about experiences and feelings, replying, asking for clarification.
- **Pitfalls:** pt-BR (*kkkk*), es (*jaja*) and fr (*mdr*) laughter conventions carried over [I]. hi and fr speakers write too formally. All groups use capitals for emphasis.
- **Teach and prove:** Typed reply items, choose-the-tone. One productive use = an appropriate written reply to a post.
- **Sources:** CEFR B1 online interaction [I]; `can-do.md` §2 [V-doc].

### `summarising-a-short-text`
- **Form:** *the text is about*, *it says that*, *the main point is*, *according to*, *in short*; reporting verbs in the present for texts; own words.
- **Use:** B1 mediation: passing on the content of a clear text.
- **Pitfalls:** es, pt-BR and fr speakers use *resume* for summarise (*resumir*, *résumer*) and *it speaks about* (*habla de*, *fala sobre*, *ça parle de*). All groups copy sentences.
- **Teach and prove:** Typed summary items, choose-the-best-summary. One productive use = a short summary in own words with a correct frame.
- **Sources:** CEFR B1 mediation [I]; `can-do.md` §2 [V-doc].

### `checking-understanding`
- **Form:** *sorry?*, *pardon?* (BrE), *excuse me?*, *could you repeat that*, *what do you mean by*, *do you mean*, *so you're saying*, *did you say*, *how do you spell*; tags and echo questions.
- **Use:** Repairing communication politely.
- **Pitfalls:** es (*¿cómo?*), pt-BR (*como?*) and fr (*comment ?*) speakers say *how?* to ask for repetition. zh-Hans (*shénme?*) and hi (*kyā?*) speakers say a bare *what?*, which sounds blunt [I]. *repeat please* sounds abrupt.
- **Teach and prove:** Scene target (unclear phone call), Say-it. One productive use = a polite clarification request in a scene.
- **Sources:** CEFR B1 [I]; `can-do.md` §2 [V-doc].

### `informal-go-between`
- **Form:** Reporting in the present (*she says*, *he wants to know if*, *they're asking whether*), *told me to*, paraphrase; reported speech rules (`reported-statements`, `reported-questions-requests`).
- **Use:** Relaying the main sense between people face to face or in a group chat.
- **Pitfalls:** hi speakers keep direct-speech pronouns [I]. es, pt-BR and fr speakers produce *says me*. All groups backshift unnecessarily after a present reporting verb.
- **Teach and prove:** Mediation scene (relay between two people), typed group-chat relay. One productive use = a correctly relayed message in a scene.
- **Sources:** CEFR B1 mediation [I]; `can-do.md` §2 [V-doc].

### `formal-register`
- **Form:** Openings *Dear Mr*/*Ms* + surname (GA business letters use a colon, BrE a comma), *Dear Sir or Madam* (BrE), *To whom it may concern* (GA); closings *Sincerely* (GA), *Yours sincerely* (BrE, name known), *Yours faithfully* (BrE, name unknown), *Best regards*; no contractions; fuller forms and Latinate verbs (*request*, *receive*, *assist*); letter date formats.
- **Use:** Formal letters and emails to institutions and strangers.
- **Pitfalls:** es, pt-BR and fr writers translate long formal closings. hi writers use Indian English conventions (*Respected Sir*, *kindly do the needful*), recognised and flagged "not American English" (map judgement). zh-Hans writers use *Dear Teacher*. All groups use title + first name.
- **Teach and prove:** Write-an-email typed items, choose-the-register, transform (informal to formal). One productive use = a short formal email with correct opening, closing and no contractions.
- **Sources:** CEFR B1 [I]; CI [I]; contrast notes hi in `docs/curriculum/en.md` §5 [V-doc].

### `indirectness-and-softening`
- **Form:** Hedges and softeners (*I'm afraid*, *a bit*, *quite*, *maybe*, *perhaps*, *would it be possible*, *I'd rather not*); understatement (*not bad*, *not great*); refusals that start positively (*I'd love to, but*). *quite* means "very" in GA and often "fairly" in BrE [I].
- **Use:** Making requests, refusals and criticism acceptable; understatement as a default strategy, stronger in BrE than GA [I].
- **Pitfalls:** All groups miss understatement and take *not bad* or *interesting* literally. hi and zh-Hans speakers may sound blunt in service talk or over-formal by turns (map). es speakers transfer directness norms of service talk [I]. The map's claim that English relies on indirectness more than Hindi, Chinese or Spanish in comparable exchanges is [I] and should be verified.
- **Teach and prove:** Choose-the-softer-version, transform (direct to softened), scene target (refuse an invitation). One productive use = a hedge, understatement or positive-first refusal in a scene. Past and continuous forms used as distance belong to `distancing-and-tentative-forms` (C1).
- **Sources:** PEU, entries on politeness and softening [I]; LE, Hindi, Chinese and Spanish chapters [I]; contrast notes hi in `docs/curriculum/en.md` §5 [V-doc].


## B2

### `third-conditional`
- **Form:** *if* + past perfect (*had* + past participle) in the condition; *would have* + past participle in the result, with *could have* and *might have* as modal variants. Contracted forms in speech: *I'd* (= *I had* or *I would*, both occur in this structure), *would've*, *wouldn't have*. The non-standard *would have* in the *if*-clause (*if I would have*) is common in informal American speech but not accepted in the taught standard.
- **Use:** Imagining a different past and its (unreal) past result: regret, criticism, relief and speculation about what did not happen. Both halves refer to past time and both are counterfactual. Order is free; a comma follows a fronted *if*-clause.
- **Pitfalls:** zh-Hans natives mark conditionals with conjunctions, not tense, and leave out the backshift (*if* + past simple, or *will*). es, pt-BR and fr natives transfer their own pluperfect-subjunctive / conditional-perfect pattern well but often put *would* in both clauses. All groups mishear the contracted *'d* (had vs would) and write *would of* from the sound of *would've*. hi natives may use *would have* in both clauses, a pattern also heard in Indian English [I].
- **Teach and prove:** Choose-the-form on each clause; typed fill-blank of *had* + participle and *would have* + participle; transform two past-simple facts into one third conditional; translate from the native language; Say-it with the contracted *would've*. One productive use = a correctly formed third conditional (both clauses, right forms) in a typed or spoken answer that was not a copy of the prompt.
- **Sources:** EGP, conditionals at B2 [I]; PEU, entries on *if* (unreal past) [I]; LE, chapters on Chinese and Spanish/Portuguese verb systems [I]; map row `third-conditional`, `docs/curriculum/en.md` B2 [V-doc].

### `mixed-conditionals`
- **Form:** Two mixes: past condition with present result (*if* + past perfect, *would* + base form) and present (permanent) condition with past result (*if* + past simple / *were*, *would have* + past participle). Time adverbials (*now*, *yesterday*) usually signal the mix.
- **Use:** Linking an unreal past event to a present situation, or a general unreal truth about someone to a past outcome. It lets speakers keep each clause's real time reference instead of forcing both into the past or present.
- **Pitfalls:** Learners who have just mastered the third conditional apply it everywhere and over-mark the present result with *would have* (all five groups). zh-Hans and hi natives, with no tense-driven conditionals, find the time split hardest. fr, es and pt-BR natives have equivalent mixes in their own languages and do well once they notice the time adverbial. [I]
- **Teach and prove:** Choose-the-form between second, third and mixed result clauses, cued by a time adverbial; transform a pair of facts (past cause, present result); typed fill-blank. One productive use = a mixed conditional with the correct form in each clause for the stated times.
- **Sources:** EGP, mixed conditionals at B2 [I]; PEU, entries on *if* (mixed tenses) [I]; map row `mixed-conditionals` [V-doc].

### `wish-and-if-only`
- **Form:** *wish* / *if only* + past simple (present regret; *were* for all persons in formal style, *was* informal), + past perfect (past regret), + *would* + base form (wanting someone's behaviour or a situation to change), + *could* (ability). *wish* + *to*-infinitive is a formal "want". *I hope* is the real-possibility counterpart.
- **Use:** Expressing regret and dissatisfaction about present and past states, and irritation at other people's habits (*would*). *If only* is more emphatic and emotional. The *would* form is not used about the speaker's own behaviour (*I wish I would* is avoided).
- **Pitfalls:** es, pt-BR and fr natives transfer the present subjunctive or conditional and use *would* for present states, or use *wish* where English needs *hope* (Spanish *ojalá* covers both; French *souhaiter* is closer to *hope*). zh-Hans and hi natives omit the backshift and use the present tense after *wish*. All groups confuse *wish* + past and *wish* + *would*. [I]
- **Teach and prove:** Choose-the-form (*wish* vs *hope*; past vs past perfect vs *would*); typed fill-blank; transform a complaint or fact into a wish; Say-it. One productive use = a *wish* or *if only* clause with the backshifted form that fits its time reference.
- **Sources:** EGP, *wish* at B1-B2 [I]; PEU, entries on *wish* and *if only* [I]; LE, Spanish and French chapters [I]; map row `wish-and-if-only` [V-doc].

### `past-modals-deduction`
- **Form:** Modal + *have* + past participle: *must have* (near certainty), *can't have* / *couldn't have* (impossibility), *may have*, *might have*, *could have* (possibility). Continuous variant: modal + *have been* + *-ing*. Negative certainty is *can't have*, not *mustn't have* (in GA *must not have* occurs for logical deduction [I]).
- **Use:** Drawing conclusions about past events from evidence. The modal chooses the degree of certainty; *have* + participle moves the deduction into the past. Contrasts with present deduction (*must be*) and with *could have* = unrealised past possibility.
- **Pitfalls:** All groups use *must* + past simple or *must had*. es, pt-BR and fr natives use *can* for possibility (*poder* / *pouvoir*) and say *can have* where English needs *could* or *may have*. zh-Hans natives use an adverb (probably) with the past simple instead of a modal frame. *mustn't have* for impossibility is a common error for all groups. [I]
- **Teach and prove:** Choose-the-modal by certainty scale; typed fill-blank of modal + *have* + participle; transform an adverb of certainty (*certainly*, *possibly*) into a past modal; Say-it with weak *have* (/əv/). One productive use = a past deduction with modal, *have* and the correct participle, with a modal that matches the stated certainty.
- **Sources:** EGP, modals of deduction (past) at B2 [I]; PEU, entries on *must*, *can't*, *may*, *might* (deduction) [I]; map row `past-modals-deduction` [V-doc].

### `past-modals-regret-criticism`
- **Form:** *should have* / *ought to have* + past participle (it was right but did not happen), *shouldn't have* (it happened but was wrong); *could have* (available option not taken, also reproach); *needn't have* + participle (did it, but it was unnecessary) vs *didn't need to* + base form (it was unnecessary, usually not done). *needn't have* is mainly British; GA prefers *didn't need to* / *didn't have to* for both [I].
- **Use:** Regret about one's own past actions and criticism of others' — face-threatening, so often softened (*maybe you could have*). The *needn't have* / *didn't need to* contrast distinguishes wasted effort from no action.
- **Pitfalls:** All groups use *must have* for "should have" (es *debería haber*, fr *aurais dû*, pt *deveria ter* all use one verb of obligation). zh-Hans and hi natives use *should* + past simple. The *needn't have* contrast is unknown in every native language served; recognition is enough for GA production. [I]
- **Teach and prove:** Choose-the-form (*should have* vs *must have* vs *could have*); transform a regret statement in the native language; typed fill-blank; scene target (apologising, giving feedback). One productive use = a *should have* / *shouldn't have* / *could have* clause used for regret or criticism with the correct participle. *needn't have* vs *didn't need to*: recognition item only.
- **Sources:** EGP, *should have* at B1-B2 [I]; PEU, entries on *should*, *need* [I]; map row `past-modals-regret-criticism` [V-doc].

### `non-defining-relative-clauses`
- **Form:** Clause between commas (or comma and full stop) after a noun already identified: *who* / *whom* (people), *which* (things), *whose* (possession), *where*, *when*; never *that*, and the relative pronoun can never be dropped. Sentential *which* refers back to the whole previous clause. Quantified forms: *some of whom*, *most of which*, *all of which*.
- **Use:** Adding extra information that is not needed to identify the noun; common in writing and careful speech. In speech, a pause and lower pitch mark it. Sentential *which* adds a comment on a whole situation.
- **Pitfalls:** es, pt-BR and fr natives use *that* (*que* is universal) and omit commas, or use *what* for sentential *which* (fr *ce qui*, es *lo que*, pt *o que*). zh-Hans natives, whose relative clauses come before the noun, avoid the structure or misplace it. hi natives (relative-correlative *jo... vo*) may add a resumptive pronoun. All groups mix up defining and non-defining punctuation, which changes meaning. [I]
- **Teach and prove:** Choose the pronoun (*that* not allowed); punctuate-and-choose (defining vs non-defining with meaning check); combine two sentences into one; typed fill-blank with *of whom* / *of which*. One productive use = a non-defining clause with commas, an allowed pronoun and no *that*.
- **Sources:** EGP, relative clauses at B1-B2 [I]; PEU, entries on relatives (identifying and non-identifying) [I]; LE, French and Spanish chapters [I]; map row `non-defining-relative-clauses` [V-doc].

### `relative-clauses-with-prepositions`
- **Form:** Two orders: preposition stranded at the end of the clause, with *who*, *that*, *which* or a zero pronoun (informal and neutral); preposition before *whom* or *which* (formal), never before *who* or *that*. Fixed formal frames: *in which*, *to whom*, *at which point*. Phrasal verbs keep their particle at the end.
- **Use:** The stranded order is the normal spoken and written choice; the fronted order is for formal and academic writing. *where* can replace *in which* for places, *when* for times.
- **Pitfalls:** es, pt-BR and fr natives always front the preposition (their languages require it) and so sound stiff, or produce *preposition + that* / *preposition + who*. zh-Hans and hi natives drop the preposition entirely. All groups double the preposition (one before the pronoun and one at the end). [I]
- **Teach and prove:** Transform between stranded and fronted order; choose-the-form (*whom* vs *who* after a preposition); typed fill-blank of the preposition; register choice item (formal vs chat). One productive use = a relative clause with the preposition correctly placed for its register, with no doubled preposition.
- **Sources:** EGP, relative clauses with prepositions at B2 [I]; PEU, entries on prepositions at the end of clauses [I]; map row `relative-clauses-with-prepositions` [V-doc].

### `passive-all-forms`
- **Form:** *be* in every tense and aspect + past participle: perfect (*has been* + participle), continuous (*is being* + participle), modal (*must be*, *should have been* + participle), infinitive (*to be* + participle) and *-ing* (*being* + participle). *get*-passive (*get* + participle) for events, often adverse. Two-object verbs (*give*, *send*, *offer*, *show*, *tell*) allow either object as subject; the person-subject version is more usual.
- **Use:** Focusing on the action or the affected thing when the agent is unknown, obvious or unimportant; keeping topic continuity; impersonal and formal writing. The *get*-passive is informal and suggests change or bad luck. *by* + agent only when the agent is new information.
- **Pitfalls:** zh-Hans natives over-use or under-use the passive (Mandarin *bei* is often adversative) and omit *be*. es, pt-BR and fr natives transfer the reflexive or impersonal *se* / *on* and avoid the passive, or form the continuous passive without *being*. hi natives may use the passive with *by* far more than GA prose does. All groups omit *been* in perfect passives and make intransitive verbs passive (*was happened*). [I]
- **Teach and prove:** Transform active to passive across tenses; choose-the-form (*being* vs *been*); typed fill-blank; choose active or passive for a given topic; spot-the-error with *happen*, *arrive*. One productive use = a correctly formed perfect, continuous, modal or infinitive passive (not present or past simple) in an answer.
- **Sources:** EGP, passives at B1-B2 [I]; PEU, entries on passive structures and *get* [I]; Biber et al., passive frequency by register [I]; map row `passive-all-forms` [V-doc].

### `impersonal-passive-reporting`
- **Form:** Two patterns with reporting verbs (*say*, *believe*, *think*, *report*, *expect*, *know*, *claim*, *consider*, *allege*): *it* + passive reporting verb + *that*-clause; subject + passive reporting verb + *to*-infinitive (simple *to* + base form, perfect *to have* + participle, continuous *to be* + *-ing*). Existential variant: *there is said to be*.
- **Use:** Reporting beliefs and claims without naming the source, typical of news, academic and formal writing; distances the writer from the claim. The perfect infinitive places the reported event before the reporting time.
- **Pitfalls:** es, pt-BR and fr natives transfer *se dice que* / *on dit que* and write *is said that* without *it*, or use an active with a generic subject (*people say*), which is acceptable but less formal. All groups choose the wrong infinitive (simple for an earlier event). zh-Hans natives omit *it* and *be*. [I]
- **Teach and prove:** Transform between the *it* and subject patterns; choose the infinitive by time; typed fill-blank; recognition in news texts. One productive use = one of the two patterns with *it* or a subject, a passive reporting verb and the right clause or infinitive.
- **Sources:** EGP, passive reporting structures at B2 [I]; PEU, entries on *it is said that* and *he is said to* [I]; map row `impersonal-passive-reporting` [V-doc].

### `causative-have-get`
- **Form:** *have* + object + past participle and *get* + object + past participle (arranging a service; also experiencing something bad: *have one's bag stolen*); *have* + person + base form (AmE frequent, instructing) and *get* + person + *to*-infinitive (persuading). Tense is carried by *have* / *get*.
- **Use:** Saying that someone else does a job for us (haircuts, repairs) and that we cause or persuade others to act. *get* is more informal and suggests effort. The "bad experience" use is not intentional.
- **Pitfalls:** es and pt-BR natives use *make* (*hacer*/*fazer* + infinitive) or say the speaker did it (*I cut my hair* meaning at the barber's), which English understands literally. fr natives transfer *faire* + infinitive and put the verb before the object (*have cut my hair*). zh-Hans natives use *let* or *ask*. All groups confuse *get somebody do* and *get somebody to do*. [I]
- **Teach and prove:** Choose-the-form (*have it done* vs *do it*); reorder object and participle; typed fill-blank; scene target (services: hairdresser, mechanic). One productive use = a causative with the object between *have/get* and the participle, or *get* + person + *to*-infinitive.
- **Sources:** EGP, causative *have* / *get* at B1-B2 [I]; PEU, entries on *have* + object + participle and *get* [I]; LE, Spanish and French chapters [I]; map row `causative-have-get` [V-doc].

### `future-continuous-and-perfect`
- **Form:** Future continuous *will be* + *-ing*; future perfect *will have* + past participle; future perfect continuous *will have been* + *-ing* (for duration up to a future point). Time frames with *by* (deadline), *by the time*, *this time next week*, *for*. Time clauses after *when*, *by the time* use present forms, not *will*.
- **Use:** Future continuous: an action in progress at a future moment, and a neutral "it will happen in the normal course of things", often used to ask politely about plans. Future perfect: an action completed before a future point. Both are relatively infrequent in speech compared with *will* and *going to*.
- **Pitfalls:** All groups put *will* in the *by the time* clause. es, pt-BR and fr natives have a future perfect (*habré*, *terei*, *aurai*) and do well with it but confuse *by* (deadline) with *until* (es *hasta*, fr *jusqu'à*, pt *até* cover both). zh-Hans and hi natives drop *have* or *be* in the long verb group. [I]
- **Teach and prove:** Choose-the-form against a timeline; *by* vs *until* choice; typed fill-blank; Say-it with weak *have* (*will've*). One productive use = a future continuous or future perfect with all auxiliaries, used with a matching future time frame.
- **Sources:** EGP, future continuous and future perfect at B1-B2 [I]; PEU, entries on future continuous and future perfect, *by* and *until* [I]; map row `future-continuous-and-perfect` [V-doc].

### `past-perfect-continuous`
- **Form:** *had been* + *-ing*; contracted *'d been*. With *for* and *since* for duration, and with visible results (*had been* + *-ing* followed by a result clause). Not used with state verbs (past perfect simple instead).
- **Use:** The duration of an activity up to a point in the past, or a past activity whose effects were visible at a past moment. It is the past shift of the present perfect continuous and occurs in reported speech and narrative.
- **Pitfalls:** es, pt-BR and fr natives use the imperfect (*hacía... que*, *depuis* + imperfect) and produce the past continuous or past simple with *since*/*for*. zh-Hans and hi natives drop *had* or *been*. All groups use it with state verbs (*had been knowing*); hi natives may hear this in Indian English, so feedback says "in American English" for stative uses [I].
- **Teach and prove:** Choose between past perfect simple and continuous (completion vs duration); typed fill-blank with *for*/*since*; transform a present perfect continuous into reported speech. One productive use = *had been* + *-ing* with a dynamic verb and a duration or result context.
- **Sources:** EGP, past perfect continuous at B2 [I]; PEU, entries on past perfect progressive [I]; map row `past-perfect-continuous`; map §5 Hindi note on stative continuous [V-doc].

### `reporting-verbs`
- **Form:** Pattern groups: verb + *that*-clause (*admit*, *claim*, *deny*, *explain*, *insist*, *suggest*); verb + object + *to*-infinitive (*advise*, *encourage*, *persuade*, *remind*, *warn*, *urge*); verb + *to*-infinitive (*agree*, *offer*, *promise*, *refuse*, *threaten*); verb + *-ing* (*admit*, *deny*, *recommend*, *suggest*); verb + preposition + *-ing* (*apologise for*, *insist on*, *accuse* sb *of*, *blame* sb *for*, *congratulate* sb *on*). *suggest* never takes object + *to*-infinitive.
- **Use:** Reporting the function of what was said (promise, refusal, accusation) rather than the words, which compresses and interprets speech; central to mediation and writing summaries. The choice of verb conveys the reporter's stance (*claim* distances, *explain* accepts).
- **Pitfalls:** es, pt-BR and fr natives transfer *sugerir que* / *suggérer de* and produce *suggest to* + infinitive or *suggest* + object + *to*; they also use *explain* with an indirect object without *to* (*explain me*). zh-Hans and hi natives over-use *say* and *tell*. All groups mix *accuse of* / *blame for* prepositions. [I]
- **Teach and prove:** Choose-the-pattern per verb; transform direct speech into a report with a given verb; typed fill-blank of preposition or form; mediation scene target. One productive use = a reporting verb other than *say*/*tell*/*ask* in its correct pattern.
- **Sources:** EGP, reporting verbs at B2 [I]; PEU, entries on individual verbs (*suggest*, *explain*, *accuse*) and verb patterns [I]; LE, Spanish and French chapters [I]; map row `reporting-verbs` [V-doc].

### `verb-patterns-meaning-change`
- **Form:** Verbs followed by either *-ing* or *to*-infinitive with a change of meaning: *remember* / *forget* (+ *-ing* = earlier action recalled; + *to* = action still to do), *stop* (+ *-ing* = cease; + *to* = stop in order to), *try* (+ *-ing* = experiment; + *to* = attempt), *regret* (+ *-ing* = past action; + *to* = formal announcement of bad news), *go on*, *mean*, *need* (+ *-ing* = passive meaning, BrE more than AmE [I]). *like*, *love*, *hate*, *prefer*, *begin*, *start* allow both with little change (AmE prefers the infinitive with *like* [I]).
- **Use:** Each pair encodes a time or purpose contrast: the *-ing* form tends to refer to something already happening or done, the infinitive to something future or intended.
- **Pitfalls:** es, pt-BR and fr natives have only an infinitive after these verbs (*recordar*, *parar de*, *essayer de*) and default to *to* or to bare infinitive; *stop to* for "cease" is common from all three. zh-Hans and hi natives use the base form (*stop smoke*). All groups know one meaning per verb and miss the other. [I]
- **Teach and prove:** Choose-the-form from a meaning cue or timeline; minimal-pair comprehension (which action happened first?); typed fill-blank. One productive use = one of the meaning-change verbs followed by the form that fits the context.
- **Sources:** EGP, verb patterns at B1-B2 [I]; PEU, entries on *-ing* form or infinitive [I]; map row `verb-patterns-meaning-change` [V-doc].

### `participle-clauses`
- **Form:** Present participle (*-ing*), past participle (*-ed* / irregular) and perfect participle (*having* + participle) clauses without a subject or conjunction, for time, reason, result and as reduced relatives. Negative *not* + participle. The implied subject must be the subject of the main clause; otherwise the participle "dangles".
- **Use:** Compact, mainly written style (news, narrative, reports); reduced relatives after nouns are also common in speech. *having* + participle marks an earlier action; *-ing* a simultaneous one or reason.
- **Pitfalls:** All groups produce dangling participles. es, pt-BR and fr natives transfer the gerund (*gerundio*, *gerúndio*, *en* + participle) and use *-ing* for the passive meaning or overuse *-ing* after nouns (the "Spanish gerund" style). zh-Hans natives avoid the structure; hi natives may front long participle clauses as in Hindi conjunctive participle *-kar* clauses but with a subject mismatch. [I]
- **Teach and prove:** Combine two sentences using a participle; spot-the-dangling-participle; choose active vs passive vs perfect participle; recognition in news texts. One productive use = a participle clause whose implied subject matches the main subject, with the right participle type.
- **Sources:** EGP, participle clauses at B2 [I]; PEU, entries on participle clauses and misrelated participles [I]; map row `participle-clauses` [V-doc].

### `cleft-sentences`
- **Form:** *it*-cleft: *It* + *be* + focused element + *that* / *who* clause. *what*-cleft (pseudo-cleft): *What* + clause + *be* + focused element; also *All* (= only thing), *The thing*, *The reason why*, *The place where* openers. Reversed *what*-cleft puts the focus first. *what* + subject + *do* + *be* + (*to*) base form for focus on an action.
- **Use:** Highlighting one element as new or contrastive information, correcting a misunderstanding, or setting up an explanation. In speech, the focused element carries the nucleus. More common in speech than in written formal text for the *what*-cleft [I].
- **Pitfalls:** fr natives over-use the *it*-cleft from *c'est... qui/que*, where French uses it much more often than English. es and pt-BR natives transfer *lo que* / *o que* and produce *The what* or drop *be*. zh-Hans natives use *shì... de* and omit *that*. All groups mismatch verb agreement or tense in the *be*. [I]
- **Teach and prove:** Transform a neutral statement into an *it*- or *what*-cleft focusing a given element; choose-the-focus item (which element is contrasted?); Say-it with the nucleus on the focus. One productive use = a well-formed cleft whose focus matches the cued contrast.
- **Sources:** EGP, cleft sentences at B2 [I]; PEU, entries on cleft sentences [I]; Biber et al., clefts by register [I]; map row `cleft-sentences` and its B2 placement note [V-doc].

### `be-used-to-get-used-to`
- **Form:** *be used to* + noun / pronoun / *-ing* (state of being accustomed); *get used to* + noun / *-ing* (process of becoming accustomed); all tenses (*am getting used to*, *have got/gotten used to*). *to* is a preposition here, so *-ing* follows. Distinct from *used to* + base form (past habit), pronounced /juːst tə/ in all three.
- **Use:** Talking about adapting to new places, jobs and habits. *get used to* stresses change; *be used to* the result.
- **Pitfalls:** All groups put the base form after *to* (*used to wake up* meaning accustomed) and confuse the three structures. es natives transfer *estar acostumbrado a* + infinitive, pt-BR *estar acostumado a* + infinitive, fr *être habitué à* + infinitive. zh-Hans and hi natives omit *be* or *get*. *gotten* (AmE) vs *got* (BrE) past participle: both accepted. [I]
- **Teach and prove:** Choose-the-structure (past habit vs accustomed vs becoming accustomed); typed fill-blank of *be/get* and the *-ing* form; transform. One productive use = *be used to* or *get used to* followed by a noun or *-ing*, with the right auxiliary.
- **Sources:** EGP, *be used to* at B1-B2 [I]; PEU, entries on *used to* and *be used to* [I]; map row `be-used-to-get-used-to` [V-doc].

### `would-for-past-habits`
- **Form:** *would* (contracted *'d*) + base form for repeated past actions; only with dynamic verbs, not states (*would live*, *would have* (possession), *would be* are not used in this meaning). Often follows a first sentence with *used to* that sets the time frame.
- **Use:** Nostalgic or narrative description of past routines, typical of storytelling and memoirs. *used to* can describe states and habits; *would* only habits, and needs a clear past time context to avoid a conditional reading.
- **Pitfalls:** es, pt-BR and fr natives map it onto the imperfect and extend it to states (the imperfect covers both). zh-Hans and hi natives misread it as conditional or future. Over-use without a time frame is ambiguous for all groups. [I]
- **Teach and prove:** Choose *would* vs *used to* (state verbs exclude *would*); typed fill-blank in a memory narrative frame; recognition item (habit vs conditional reading). One productive use = *would* + dynamic verb for a past habit in an established past context.
- **Sources:** EGP, *would* for past habits at B2 [I]; PEU, entries on *would* (typical behaviour) and *used to* [I]; map row `would-for-past-habits` [V-doc].

### `unreal-past-would-rather`
- **Form:** Past simple with present or future meaning after *would rather* + another subject (*would rather* + same subject takes the base form), *it's time* / *it's high time* / *it's about time* + subject + past simple, *as if* / *as though* + past (or present for real likelihood), *suppose* / *supposing* + past. *were* for all persons in formal style after *as if*; *was* informal.
- **Use:** These frames express preferences about others' actions, overdue actions and imagined comparisons; the past form marks unreality, not past time. *would sooner* is a less common equivalent of *would rather*.
- **Pitfalls:** es, pt-BR and fr natives use a present subjunctive equivalent, producing a present tense (*it's time we go*) or *would* (*I'd rather you would*). zh-Hans and hi natives use the present. All groups confuse *would rather* + base (same subject) with + past (different subject), and *had better* with *would rather*. [I]
- **Teach and prove:** Choose-the-form after each frame; typed fill-blank; transform a preference about another person. One productive use = one of the frames followed by the backshifted past (or base form for same-subject *would rather*).
- **Sources:** EGP, *would rather* and *it's time* at B2 [I]; PEU, entries on past tense with present or future meaning, *would rather*, *as if* [I]; map row `unreal-past-would-rather` [V-doc].

### `future-in-the-past`
- **Form:** *was / were going to* + base form (intention or prediction, often unfulfilled), *would* + base form (later event seen from a past point, especially in narrative and reported speech), *was / were about to* + base form (imminence), *was to* / *was to have* + participle (formal: destined, or planned but not done), past continuous for past arrangements.
- **Use:** Talking about the future as seen from a past moment: plans that changed, predictions that did or did not come true, and narrative foreshadowing. The unfulfilled *was going to* is very common in speech for excuses and changed plans.
- **Pitfalls:** All groups use *will* in past narrative or reported speech. es, pt-BR and fr natives transfer the conditional and over-use *would* where English prefers *was going to* for a cancelled plan. zh-Hans and hi natives drop the past marking on *be*. *was about to* is often confused with *was going to*. [I]
- **Teach and prove:** Choose-the-form in a timeline (plan, prediction, imminent); transform reported predictions; typed fill-blank. One productive use = one future-in-the-past form with correct past marking, fitting the plan / prediction / imminence cue.
- **Sources:** EGP, *was going to* at B1-B2 [I]; PEU, entries on future in the past [I]; map row `future-in-the-past` [V-doc].

### `news-and-media-vocab`
- **Form:** Word field of news and media, EVP B2 band [I]: media types (*broadcast*, *headline*, *coverage*, *outlet*, *anchor* (AmE) / *newsreader* (BrE), *press*, *podcast*), roles (*correspondent*, *editor*), actions (*report*, *cover*, *leak*, *break* a story), and headline vocabulary of short verbs (*slam*, *vow*, *probe*, *bid*, *axe*, *quit*). Headline grammar: present simple for past events, *to* + base for future, dropped articles and *be*.
- **Use:** Following broadcast and print news and talking about how a story was reported. Headlines use a special register that misleads learners on tense.
- **Pitfalls:** False friends: es *periódico* (newspaper, not "periodical"), fr *journal*/*journaliste* fine but *actualités* not "actualities", es/pt *actual*/*atual* = current. pt-BR and es natives confuse *editor* (es *editor* = publisher). All groups misread headline present tense as present time and headline nouns as verbs. [I]
- **Teach and prove:** Match headline to meaning; decode headline grammar (tense, missing words); cloze from news texts; translate. One productive use = using a field word correctly in a typed or spoken summary of a news item.
- **Sources:** EVP, B2 topic vocabulary (news, media) [I]; PEU, entry on headlines [I]; map row `news-and-media-vocab` [V-doc].

### `society-politics-vocab`
- **Form:** Word field EVP B2 band [I]: government and institutions (*government*, *parliament*, *Congress*, *Senate*, *House of Representatives*, *House of Commons*, *the administration* (AmE), *minister*, *secretary* (US cabinet)), elections (*campaign*, *ballot*, *vote*, *turnout*, *candidate*, *constituency* (BrE) / *district* (AmE)), rights and issues (*equality*, *discrimination*, *immigration*, *welfare*, *protest*). American and British institutions taught side by side.
- **Use:** Discussing current affairs and social issues, following political news; the AmE/BrE institutional terms differ and must be recognised in both.
- **Pitfalls:** False friends: es/pt *política* covers both *politics* and *policy*, fr *politique* likewise; learners merge the two English words. fr *manifestation* = protest (English *manifestation* is different). es/pt *partido* fine; *government* vs *the administration* vs *the state* confusion. All groups mistake British *minister* for US *secretary*. [I]
- **Teach and prove:** Match institution to country; choose *politics* / *policy* / *political*; cloze from news; translate. One productive use = a correct field word, including the *politics*/*policy* distinction, in a produced answer.
- **Sources:** EVP, B2 society and politics vocabulary [I]; LE, Spanish and French chapters (false friends) [I]; map row `society-politics-vocab` [V-doc].

### `business-and-economy-vocab`
- **Form:** Word field EVP B2 band [I]: companies (*company*, *firm*, *corporation*, *subsidiary*, *headquarters*, *CEO*, *board*, *shareholder*), markets and money (*market*, *stock* (AmE) / *shares* (BrE), *inflation*, *interest rate*, *budget*, *profit*, *loss*, *revenue*, *recession*, *growth*), work relations (*hire*, *fire*, *lay off*, *redundancy* (BrE), *union*, *contract*, *salary*, *wage*).
- **Use:** Workplace conversations, business news and personal finance. Many items have AmE/BrE pairs and formal/informal pairs (*fire* vs *dismiss*).
- **Pitfalls:** False friends: es *empresa* fine but fr/pt *entreprise*/*empresa* lead to *enterprise* over-use; es/pt *economía*/*economia* covers *economy* and *economics*; fr *budget* fine; es *éxito* = success (not exit). *money* and *advice* uncountability (fr, es, pt). zh-Hans natives confuse *salary* and *wage*. [I]
- **Teach and prove:** Collocation choice (*make a profit*, *raise prices*); cloze from business news; AmE/BrE matching; translate. One productive use = a correct field word in its usual collocation in a produced answer.
- **Sources:** EVP, B2 business vocabulary [I]; map row `business-and-economy-vocab` [V-doc].

### `science-environment-vocab`
- **Form:** Word field EVP B2 band [I]: climate and energy (*climate change*, *global warming*, *emissions*, *greenhouse gas*, *renewable*, *fossil fuels*, *carbon footprint*), environment (*pollution*, *biodiversity*, *endangered*, *recycle*, *sustainable*), health science and research (*research*, *study*, *evidence*, *trial*, *vaccine*, *data*, *findings*, *experiment*).
- **Use:** Discussing environmental issues and reading popular science and health news. *research* and *evidence* are uncountable; *data* is plural in formal style, singular uncountable in general use.
- **Pitfalls:** es, pt-BR and fr natives count *researches* and *evidences* (countable in their languages). False friends: es/pt *ambiente* in *medio ambiente*/*meio ambiente* (environment, not "ambient"), fr *expérience* = experiment and experience, es *experimento*/*experiencia* fine but pt *experiência* covers both. hi natives may say *researches* following Indian English usage [I].
- **Teach and prove:** Countability choice (*research*, *evidence*); collocation (*reduce emissions*, *conduct research*); cloze from science news. One productive use = a field word with correct countability and collocation.
- **Sources:** EVP, B2 science and environment vocabulary [I]; PEU, entries on uncountable nouns and *data* [I]; map row `science-environment-vocab` [V-doc].

### `arts-culture-vocab`
- **Form:** Word field EVP B2 band [I]: film and TV (*plot*, *cast*, *director*, *sequel*, *series*, *episode*, *trailer*), books (*novel*, *author*, *chapter*, *fiction*, *non-fiction*), music and art (*album*, *track*, *gig*, *exhibition*, *gallery*, *sculpture*), reviewing (*review*, *critic*, *critique*, *gripping*, *overrated*, *moving*, *predictable*).
- **Use:** Talking about films, books, music and art and writing or reading reviews; evaluative adjectives carry much of the meaning.
- **Pitfalls:** False friends: es/pt *novela* = soap opera (*telenovela*) or novella, not *novel*; fr *roman* = novel; es *crítica* covers *criticism*, *review* and *critic*; fr *film* fine but *séance* is a screening; es/pt/fr *argumento*/*argument* for plot. All groups confuse *critic* (person) and *critique*/*criticism*. [I]
- **Teach and prove:** Match word to definition; choose the evaluative adjective; cloze from a review; translate. One productive use = a correct field word or evaluative adjective in a produced mini-review.
- **Sources:** EVP, B2 arts vocabulary [I]; map row `arts-culture-vocab` [V-doc].

### `word-building`
- **Form:** Prefixes (negative *un-*, *in-* / *im-* / *il-* / *ir-*, *dis-*, *non-*; *re-*, *over-*, *under-*, *mis-*, *pre-*, *post-*), suffixes forming nouns (*-tion*, *-ment*, *-ness*, *-ity*, *-ance*/*-ence*, *-er*/*-or*, *-ist*), adjectives (*-ful*, *-less*, *-able*/*-ible*, *-ous*, *-ive*, *-al*), verbs (*-ise*/*-ize*, *-en*, *-ify*) and adverbs (*-ly*); conversion (noun ↔ verb with no affix: *email*, *access*; stress shift in pairs like *record* N vs V). AmE spelling *-ize*; *-ise* accepted.
- **Use:** Expanding vocabulary by recognising families and producing the right word class in writing; essential for reading and for exam-style word-formation tasks.
- **Pitfalls:** es, pt-BR and fr natives produce plausible but non-existent derivations by analogy (Latinate suffixes that English does not use for that root) and choose the wrong negative prefix (*in-* vs *un-*). zh-Hans natives, whose words do not change class by affix, use the wrong word class (noun for adjective). Stress shifts are missed by all groups (see `stress-shift-in-word-families`). [I]
- **Teach and prove:** Word-formation fill-blank (form the word in brackets to fit the gap); choose the negative prefix; family tables; Say-it for stress. One productive use = a derived form in the correct word class and with an existing affix, in a typed answer.
- **Sources:** EVP, word families at B2 [I]; PEU, entries on prefixes and suffixes and *-ise/-ize* [I]; map row `word-building` [V-doc].

### `phrasal-verbs-idiomatic`
- **Form:** Verb + particle(s) with non-compositional meaning, often several senses per verb: *put off* (postpone; repel), *take up* (start a hobby; occupy space), *turn down* (refuse; lower), *come up with*, *put up with*, *run out of*, *get over*, *bring up* (raise a child; mention), *make up* (invent; reconcile; compose). Three-part verbs are inseparable; two-part transitive ones are mostly separable, with pronoun objects between verb and particle.
- **Use:** Very frequent in informal and neutral speech and writing; often the natural choice where learners use a Latinate verb (see `phrasal-vs-latinate-register`). Meaning is learned per sense, best with typical objects.
- **Pitfalls:** es, pt-BR and fr natives avoid phrasal verbs and choose a Latinate single verb (sounding formal), and guess the meaning from parts. zh-Hans and hi natives place a pronoun after the particle in separable verbs. All groups know one sense and misread the others. [I]
- **Teach and prove:** Match phrasal verb sense to context; choose the particle; pronoun-placement item; replace a Latinate verb with a phrasal one in informal text; listening recognition. One productive use = an idiomatic phrasal verb in the intended sense with correct particle and object position.
- **Sources:** EVP, phrasal verbs at B2 [I]; PEU, entries on phrasal verbs [I]; map row `phrasal-verbs-idiomatic` [V-doc].

### `contrastive-and-emphatic-stress`
- **Form:** Moving the nuclear (tonic) stress from its default position (last content word of the intonation unit) to the word that carries contrast, correction or new information, including function words and auxiliaries (stressed *do*, *did*, *was*, full vowel in the auxiliary). Stressed auxiliaries and pronouns take their strong form.
- **Use:** Signalling what is new or contrasted, correcting a misunderstanding, and emphatic confirmation (stressed auxiliary). The Lingua Franca Core lists "contrastive stress is present" among its core features [V Wikipedia "Lingua Franca Core" (secondary, citing Jenkins 2002 pp. 96–98), en.wikipedia.org, read 2026-12-09]; that it is placed on the nuclear syllable and essential for intelligibility is Jenkins's own account [I].
- **Pitfalls:** fr natives stress the final syllable of the phrase and use word order or *c'est... qui* instead of moving stress. es and pt-BR natives use lexical means or fronting rather than stress shift. zh-Hans natives use tone and particles and give every syllable similar weight. hi natives may place nuclear stress on the last word regardless of focus [I].
- **Teach and prove:** Listen-and-choose (which word is stressed, what is being contrasted); choose the stressed word in a dialogue line; Say-it with a cued correction as practice. Proof: a receptive item (which word was stressed, or what the stress contrasts), scored exactly. Under D8: practice only (pronunciation concepts do not count for level-up); productive scoring of this feature waits for phone-level (GOP) scoring (`phonology/en.md`, Scoring).
- **Sources:** Celce-Murcia et al. 2010, prominence and contrastive stress [I]; Jenkins 2000, Lingua Franca Core, nuclear stress [I]; map row and §5 French note [V-doc].

### `stress-shift-in-word-families`
- **Form:** Stress moves with certain suffixes: stress-attracting *-ic*, *-ity*, *-ion*, *-ian*, *-ial* (stress on the syllable before), self-stressed *-ee*, *-eer*, *-ese*, *-ette*; neutral *-ness*, *-ment*, *-ful*, *-less*, *-er* (no shift). Vowel changes follow (full vowel in a stressed syllable, schwa when unstressed). Single-form examples: *photograph*, *photography*, *photographic*; noun-verb pairs *record*, *present*, *object* (noun first syllable, verb second).
- **Use:** Getting stress right in derived words, which is important for intelligibility, and recognising related words in fast speech.
- **Pitfalls:** es, pt-BR and fr natives keep the stress of the cognate in their language (often penultimate or final). fr natives stress the last syllable. zh-Hans natives give equal weight and keep full vowels. hi natives follow Indian English stress, which may differ from GA in derived words [I].
- **Teach and prove:** Stress-marking item across a family; listen-and-choose the stressed syllable; noun-verb pair choice; Say-it of family members as practice. Proof: "tap the stressed syllable" on a derived form, scored exactly. Under D8: practice only (pronunciation concepts do not count for level-up); productive scoring of this feature waits for phone-level (GOP) scoring (`phonology/en.md`, Scoring).
- **Sources:** Roach 2009, word stress in complex words [I]; Celce-Murcia et al. 2010 [I]; map row `stress-shift-in-word-families` [V-doc].

### `elision-and-assimilation`
- **Form:** Elision: loss of /t/ and /d/ between consonants (in clusters like *next*, *last*, *-ed* + consonant), loss of weak vowels (*camera*, *family*, *chocolate*). Assimilation: place assimilation of /t d n/ before bilabials and velars (*ten* before *p*, *b*, *m*), coalescence of /t/ + /j/ to /tʃ/ and /d/ + /j/ to /dʒ/ (*don't you*, *did you*). Glottal stop for /t/ before consonants and (BrE, some AmE) word-finally; GA also has /t/ → flap between vowels (see `rhotic-r-and-flap-t`).
- **Use:** Normal features of connected speech at all speeds; mostly a listening skill. Producing some (coalescence, cluster /t/ elision) makes speech sound natural, but full forms are never wrong.
- **Pitfalls:** All five groups expect citation forms and fail to segment fast speech. es and pt-BR natives add vowels to clusters (the opposite process); zh-Hans natives drop final consonants generally (not the same as elision); fr natives do well with liaison-like linking but not glottal stops. hi natives may keep full forms in all positions [I].
- **Teach and prove:** Typed fill-blank from short authentic audio chunks (full form typed); listen-and-choose (full form vs reduced). Proof: a receptive item (the reduced chunk understood and typed or chosen in full); recognition first, productive Say-it optional practice. Mastery criterion: one such receptive item correct, uncued. Under D8: practice only (pronunciation concepts do not count for level-up); productive scoring of this feature waits for phone-level (GOP) scoring (`phonology/en.md`, Scoring).
- **Sources:** Roach 2009, elision and assimilation [I]; Celce-Murcia et al. 2010, connected speech [I]; map row `elision-and-assimilation` [V-doc].

### `argument-connectors`
- **Form:** Adding (*moreover*, *furthermore*, *in addition*, *what is more*, *besides*), contrasting (*however*, *nevertheless*, *on the other hand*, *whereas*, *while*), result (*therefore*, *consequently*, *as a result*, *thus*), concluding (*in conclusion*, *to sum up*, *overall*). Punctuation: sentence adverbs (*however*, *therefore*) take a full stop or semicolon before and a comma after; conjunctions (*whereas*, *while*) join clauses with a comma.
- **Use:** Signposting logical relations in argued writing and presentations; most are neutral-to-formal and rare in casual speech, where *but*, *so*, *also*, *and* dominate.
- **Pitfalls:** All groups join two clauses with *however* and a comma (comma splice). es, pt-BR and fr natives over-use formal connectors in speech and confuse *on the other hand* with *on the contrary* (es *al contrario*, fr *au contraire*, pt *ao contrário*). zh-Hans natives pair *although* with *but*. hi natives may over-use *moreover* and *thus* in informal writing [I].
- **Teach and prove:** Choose-the-connector by relation; punctuation fix item; join two sentences; register choice (essay vs chat). One productive use = a connector with the right logical relation and punctuation in a typed text.
- **Sources:** CEFR Companion Volume, coherence and cohesion scale at B2 [I]; PEU, entries on discourse markers [I]; map row `argument-connectors` (can-do §2 shared id) [V-doc].

### `concession-and-opposition`
- **Form:** Conjunctions + clause (*although*, *though*, *even though*, *while*, *whereas*); prepositions + noun phrase or *-ing* (*despite*, *in spite of*); adverbs (*however*, *nevertheless*, *even so*, *still*, *though* at the end in speech); *despite the fact that* + clause. *despite* takes no *of*; *in spite of* needs it.
- **Use:** Admitting a point while maintaining one's own, and contrasting two facts. The grammar after the connector (clause vs noun) is what separates them.
- **Pitfalls:** All groups write *despite of* or *despite* + clause. zh-Hans natives pair *although* with *but* (Mandarin *suīrán... dànshì*); hi natives may do the same following *haalaanki... lekin* [I]. es, pt-BR and fr natives transfer *a pesar de que* / *apesar de* / *malgré* + clause, giving *despite* + clause. [I]
- **Teach and prove:** Choose-the-connector by what follows; transform between *although* + clause and *despite* + noun or *-ing*; spot-the-error (*although... but*). One productive use = a concessive connector followed by the grammatically correct element.
- **Sources:** CEFR Companion Volume, B2 [I]; PEU, entries on *although*, *despite*, *in spite of* [I]; map row `concession-and-opposition` [V-doc].

### `facilitating-a-discussion`
- **Form:** Functional exponents (labels): inviting contributions (*what do you think*, *would anyone like to add*), building on ideas (*following on from*, *to build on that*), redirecting (*getting back to*), checking agreement (*are we all agreed*), turn management (*sorry, go ahead*; *if I could just come in here*).
- **Use:** Keeping a group discussion or meeting moving in work, study and online calls. English favours indirect, inclusive forms (*shall we*, *maybe we could*) over direct instructions.
- **Pitfalls:** hi and zh-Hans natives may defer and avoid redirecting others in a group, or use direct imperatives that sound abrupt [I]. es and pt-BR natives overlap turns more freely than some English-speaking settings expect [I]. fr natives may transfer formal meeting phrases that sound stiff. [I]
- **Teach and prove:** Choose-the-response in a discussion scene; scene target (chair a short group discussion with the tutor's characters); Say-it of exponents. One productive use = an appropriate facilitating move at the right point in a scene.
- **Sources:** CEFR Companion Volume, mediation: facilitating collaborative interaction (B2) [I]; map row `facilitating-a-discussion` (can-do §2) [V-doc].

### `hedging-and-nuance`
- **Form:** Modals (*may*, *might*, *could*, *would*), adverbs (*possibly*, *probably*, *arguably*, *apparently*, *somewhat*, *relatively*), tentative verbs (*seem*, *appear*, *tend to*, *suggest*, *indicate*), quantity hedges (*to some extent*, *in most cases*), introductory frames (*it seems that*, *it could be argued that*).
- **Use:** Softening claims to show appropriate caution in academic and professional writing and politeness in speech. English academic style expects more hedging than some writing traditions [I].
- **Pitfalls:** es, pt-BR and fr natives may over-hedge with long impersonal frames or under-hedge strong claims [I]. zh-Hans natives often use categorical statements or the single hedge *maybe* at the start. hi natives may over-use *definitely* and *surely* as intensifiers where GA writing hedges [I]. Stacking several hedges in one claim is a common over-correction. [I]
- **Teach and prove:** Rewrite a categorical claim with a given hedge; choose the hedge by degree of certainty; identify hedges in a text. One productive use = a hedged claim whose hedge matches the evidence given.
- **Sources:** CEFR Companion Volume, B2 [I]; Biber et al., stance markers [I]; map row `hedging-and-nuance` [V-doc].

### `online-collaboration`
- **Form:** Functional exponents in threads, chats and shared documents: referring to previous messages (*as X said above*, *re:*), tagging (*@name*), agreeing to tasks (*I'll take*), flagging problems (*just flagging*), acronyms and conventions (*FYI*, *TL;DR*, *ETA*, *EOD*), edit and comment language (*suggesting*, *resolved*).
- **Use:** Working with others in shared online spaces: linking one's contribution, sharing tasks and fixing misunderstandings quickly and politely.
- **Pitfalls:** All groups transfer email formality into chat, or chat brevity into documents. hi and zh-Hans natives may avoid directly assigning tasks to others [I]. Acronyms differ by platform and workplace; learners over-use them. [I]
- **Teach and prove:** Choose-the-reply in a simulated thread; rewrite a message for a channel; scene target (coordinating a group task online). One productive use = a thread reply that references prior content and moves the task on in an appropriate tone.
- **Sources:** CEFR Companion Volume, online interaction: goal-oriented online transactions and collaboration (B2) [I]; map row `online-collaboration` [V-doc].

### `polite-disagreement`
- **Form:** Softened disagreement frames: partial agreement before disagreeing (*I see what you mean, but*; *that's true to some extent*), tentative phrasing (*I'm not sure that*; *I'd question whether*), questions (*but wouldn't it be*), the downtoned *I don't really agree* rather than *I disagree*.
- **Use:** Disagreeing and defending a view without sounding blunt, as English (particularly British) interaction expects; directness tolerance is higher in some American workplaces but softening is still the default [I].
- **Pitfalls:** es, pt-BR and fr natives may translate direct disagreement (*no estoy de acuerdo*, *não concordo*, *je ne suis pas d'accord*), which can sound confrontational in English [I]. zh-Hans and hi natives may avoid disagreeing at all, or use *no* with a rising-falling tone that sounds abrupt [I]. Learners also misread English softened disagreement as agreement. [I]
- **Teach and prove:** Choose the most appropriate response; rank responses by directness; scene target (disagreeing with a colleague's plan). One productive use = a disagreement move with at least one softening device, in a scene.
- **Sources:** CEFR Companion Volume, B2 [I]; map row `polite-disagreement` [V-doc].

### `reformulating`
- **Form:** Self-correction and clarification markers: *I mean*, *what I'm trying to say is*, *in other words*, *or rather*, *let me put it another way*, *sorry, I meant*; requesting reformulation (*do you mean*, *so you're saying*).
- **Use:** Repairing one's own speech, clarifying for a listener who did not follow, and checking one's understanding of others; a key strategy at B2.
- **Pitfalls:** Learners from all groups stop or switch language instead of reformulating, or use filler from their native language (es *o sea*, pt *tipo*, fr *enfin*, hi *matlab*, zh-Hans *jiùshì*) [I]. Over-use of *I mean* as a filler. [I]
- **Teach and prove:** Choose the reformulation marker; scene target where the tutor misunderstands and the learner must rephrase; Say-it. One productive use = a reformulation marker followed by a clearer restatement in a scene.
- **Sources:** CEFR Companion Volume, B2 [I]; map row `reformulating` [V-doc].

### `relaying-detailed-arguments`
- **Form:** Reporting verbs with stance (*argues*, *claims*, *maintains*, *acknowledges*, *concedes*, *dismisses*), attribution (*according to*, *in X's view*), present simple for reporting a text's argument, reported-speech backshift when relaying speech.
- **Use:** Passing on the detail and the writer's position from complex texts in one's field, in speech or writing, for someone who has not read them (mediation).
- **Pitfalls:** All groups over-use *says* and lose the source's stance. es, pt-BR and fr natives transfer reporting-verb patterns (see `reporting-verbs`). zh-Hans and hi natives may not mark attribution, so the source's view reads as the learner's own. [I]
- **Teach and prove:** Mediation task: read a short cited text and summarise its argument with stance verbs; choose the stance verb; spot unattributed claims. One productive use = a relayed argument with an appropriate stance verb and attribution.
- **Sources:** CEFR Companion Volume, mediation: relaying specific information, processing text (B2) [I]; map row `relaying-detailed-arguments` [V-doc].

### `structuring-an-argument`
- **Form:** Essay and report structure as labels: introduction with thesis statement, body paragraphs each with a topic sentence and support, signposting (*firstly*, *another point*), advantages and disadvantages layout, conclusion restating the thesis. Report conventions: headings, bullet lists, recommendations.
- **Use:** Writing essays, reports and structured spoken presentations. English academic convention is linear and states the point early [I].
- **Pitfalls:** es, pt-BR and fr natives may follow traditions with a longer introduction or a thesis–antithesis–synthesis plan (fr *dissertation*), placing the main claim late [I]. zh-Hans natives may delay the main point to the end [I]. hi natives may use long, ornate introductions [I]. All groups write paragraphs without topic sentences. [I]
- **Teach and prove:** Order-the-paragraphs; identify topic sentences; write a thesis statement for a prompt; outline task. One productive use = a written paragraph with a clear topic sentence and supporting points, or a short essay plan with thesis.
- **Sources:** CEFR Companion Volume, B2 written production and coherence [I]; map row `structuring-an-argument` [V-doc].

### `verb-noun-collocations`
- **Form:** Light verbs and their nouns: *make* (*a decision*, *a mistake*, *an effort*, *progress*, *a complaint*), *do* (*homework*, *business*, *research*, *damage*, *a favour*), *take* (*a photo*, *a break*, *a risk*, *place*), *have* (*a shower*, *a look*, *a go*; BrE uses *have* where AmE often uses *take*: *take a shower*), *give* (*a speech*, *advice*); other strong collocations (*pay attention*, *raise a question*, *meet a deadline*).
- **Use:** Natural, fluent production; collocation errors are a strong marker of non-native writing even when grammar is correct.
- **Pitfalls:** es (*hacer*), pt-BR (*fazer*) and fr (*faire*) natives use *make* for *do* and vice versa; fr and es also transfer *prendre*/*tomar* (*take a decision*, which is BrE-acceptable but less common than *make*). zh-Hans and hi natives use *do* as a general verb. All groups transfer *take a coffee* style collocations [I].
- **Teach and prove:** Choose the verb for a noun; collocation grids; typed fill-blank; spot-the-error. One productive use = a correct verb-noun collocation in a typed or spoken answer.
- **Sources:** EVP, collocations [I]; LE, all five chapters (make/do) [I]; map row `verb-noun-collocations` and §5 notes [V-doc].

### `professional-writing-register`
- **Form:** Workplace email and report conventions: subject lines, greeting (*Hi*, *Dear*, *Hello*), purpose in the first line, short paragraphs, bulleted requests, closing (*Best*, *Kind regards*, *Thanks*); plain-English preferences (active voice, short words, *we/you*); report sections (summary, findings, recommendations).
- **Use:** Clear, brief, moderately direct writing for work in American and British settings; politeness through softeners and *please* / *could you*, not elaborate formulae.
- **Pitfalls:** es, pt-BR and fr natives may transfer long formal openings and closings that read as stiff in English workplace email [I]. hi natives may use Indian English email formulae (*kindly do the needful*, *revert* for reply) that GA readers find unusual; feedback says "in American English" [I]. zh-Hans natives may delay the request to the end [I].
- **Teach and prove:** Rewrite an email for clarity; choose greetings and closings by relationship; reorder an email so the purpose comes first; scene target (writing a request to a manager). One productive use = a workplace email with purpose up front and appropriate opening, request and closing.
- **Sources:** CEFR Companion Volume, B2 writing [I]; British Council / EAQUALS Core Inventory, B2 functions [I]; map row `professional-writing-register` [V-doc].

### `phrasal-vs-latinate-register`
- **Form:** Pairs of a phrasal verb and a single Latinate verb with similar meaning: *find out* / *discover*, *put off* / *postpone*, *carry out* / *conduct*, *look into* / *investigate*, *set up* / *establish*, *go up* / *increase*, *come back* / *return*, *give up* / *abandon*.
- **Use:** Phrasal verbs are neutral to informal and dominate speech; Latinate verbs are more formal and frequent in academic, legal and official writing. Many contexts accept both; register mismatch sounds odd rather than wrong.
- **Pitfalls:** es, pt-BR and fr natives prefer the Latinate cognate in speech (sounding formal or bookish) and over-use phrasal verbs in formal essays once taught (map §5) [V-doc]. zh-Hans and hi natives tend to use the Latinate verb learned from textbooks in all settings [I].
- **Teach and prove:** Rewrite a short text for a different register; choose the verb for a chat vs a report; match pairs. One productive use = choosing the register-appropriate member of a pair in a production task.
- **Sources:** PEU, entries on phrasal verbs and formality [I]; LE, Spanish, Portuguese and French chapters [I]; map row and B2 placement note `phrasal-vs-latinate-register` [V-doc].

## C1

### `inversion-negative-adverbials`
- **Form:** Fronted negative or restrictive adverbial + auxiliary + subject (question order, with *do*-support when there is no auxiliary): *never*, *rarely*, *seldom*, *hardly... when*, *no sooner... than*, *not only... but also*, *under no circumstances*, *on no account*, *at no time*, *not until*, *only then* / *only when* / *only after*, *little* (*little did*). Only the first clause inverts in *not until* / *only when* structures.
- **Use:** Emphasis and dramatic effect in formal writing, speeches and narrative; rare in everyday speech except fixed patterns (*not only*). Without the fronting, normal word order is used.
- **Pitfalls:** All groups forget *do*-support (*never I have*) or invert both clauses. es, pt-BR and fr natives, whose languages do not require inversion after fronted negatives, keep statement order [I]. zh-Hans and hi natives avoid the structure. *hardly... than* and *no sooner... when* mix-ups are common. [I]
- **Teach and prove:** Transform a neutral statement by fronting a given adverbial; choose *when* vs *than*; spot-the-error (missing *do*, double inversion); recognition in formal texts. One productive use = a fronted negative adverbial followed by correct auxiliary-subject inversion.
- **Sources:** EGP, inversion at C1 [I]; PEU, entries on inversion after negative and restrictive expressions [I]; map row `inversion-negative-adverbials` [V-doc].

### `inverted-conditionals`
- **Form:** Conditionals without *if*, with the auxiliary first: *had* + subject + past participle (third conditional), *should* + subject + base form (first conditional, unlikely), *were* + subject + *to* + base form or *were* + subject + complement (second conditional). Negative: auxiliary + subject + *not* (no contracted *hadn't*-first form).
- **Use:** Formal written and spoken style (business letters, reports, speeches); *should* is common in formal instructions and correspondence. Meaning equals the *if* version.
- **Pitfalls:** All groups produce contracted negatives at the start or keep *if* with inversion (*if had I*). es, pt-BR and fr natives transfer their own inverted-like forms only partly (fr *Eût-il su* is literary) [I]. zh-Hans and hi natives recognise but avoid the structure. [I]
- **Teach and prove:** Transform *if* conditionals into inverted ones and back; choose the auxiliary; recognition in formal texts. One productive use = a correctly inverted conditional with *had*, *should* or *were* and no *if*.
- **Sources:** EGP, inverted conditionals at C1 [I]; PEU, entry on inversion in conditional clauses [I]; map row `inverted-conditionals` [V-doc].

### `mandative-subjunctive`
- **Form:** Base form of the verb (no *-s*, *be* for all persons, negative *not* + base) in a *that*-clause after verbs (*insist*, *demand*, *recommend*, *suggest*, *request*, *require*, *propose*), adjectives (*essential*, *vital*, *important*, *necessary*) and nouns (*the requirement that*). British alternative: *should* + base form, or indicative in informal style. GA uses the base-form subjunctive across registers [I].
- **Use:** Expressing requirements, recommendations and importance in formal and neutral American English; the form is invariable and independent of the main-clause tense.
- **Pitfalls:** es, pt-BR and fr natives have a subjunctive and transfer the idea well, but conjugate (*that he goes*) or backshift (*that he went*) [I]. zh-Hans and hi natives add *-s* or use *should* inconsistently, or use *to*-infinitive (*suggest him to*). The grader accepts the British *should* form and the indicative per the variety policy. [I]
- **Teach and prove:** Typed fill-blank after a trigger verb or adjective; choose-the-form (base vs *-s* vs past); transform an imperative request into a recommendation. One productive use = a base-form subjunctive (or *should* + base) after a mandative trigger, with no *-s* and no backshift.
- **Sources:** PEU, entry on subjunctive [I]; Quirk et al., mandative subjunctive [I]; map row and C1 placement note `mandative-subjunctive` [V-doc].

### `ellipsis-and-substitution`
- **Form:** Ellipsis after auxiliaries (*I can*, *she has*, *they will*), after *to* (*I'd like to*), in coordinated clauses (subject and auxiliary dropped), and in responses. Substitution: *so* / *not* after *think*, *hope*, *expect*, *suppose*, *I'm afraid* (*I hope not*, *I don't think so*); *do so* (formal), *do* (BrE also *do* after an auxiliary: *I might do*); *one* / *ones* for countable nouns; *the same*.
- **Use:** Avoiding repetition in speech and writing; English cohesion strongly prefers ellipsis over repeating the verb phrase.
- **Pitfalls:** es, pt-BR and fr natives repeat full verb phrases or use the object pronoun (es *lo creo*, fr *je le pense*) giving *I think it* instead of *I think so*. zh-Hans natives repeat the verb (as in Mandarin answers). hi natives may use *one* differently and repeat nouns. All groups use *one* with uncountable nouns and *not* where English needs *don't think so*. [I]
- **Teach and prove:** Shorten a repetitive text; choose-the-substitute (*so*, *not*, *one*, *do so*); response items (*I hope so* / *not*). One productive use = an appropriate ellipsis or substitute in place of a repeated element.
- **Sources:** EGP, ellipsis and substitution at B2-C1 [I]; PEU, entries on ellipsis, *so* and *not*, *one* [I]; map row `ellipsis-and-substitution` [V-doc].

### `nominalisation`
- **Form:** Turning verbs and adjectives into nouns (*decide* → *decision*, *fail* → *failure*, *available* → *availability*, *-ing* nouns), with participants expressed by *of*, possessive *-'s* or *by*; a verbal clause becomes a noun phrase, often the subject. Typical verbs then become light (*make*, *take place*, *lead to*, *result in*).
- **Use:** Packing information densely in academic, official and journalistic writing; enables abstract subjects and cause-effect chains between noun phrases. Over-use makes text heavy; plain-English guidance recommends verbs [I].
- **Pitfalls:** es, pt-BR and fr natives nominalise readily (Romance academic style does too) but choose non-existent or wrong suffixes, and over-nominalise informal writing [I]. zh-Hans natives, with no morphological change between word classes in many cases, use the verb form as a noun. hi natives may over-use nominal style in formal writing [I].
- **Teach and prove:** Transform a clause into a noun phrase and back; choose the noun form; rewrite for register (report vs chat). One productive use = a correct nominalisation with appropriate *of* / *by* in a formal sentence.
- **Sources:** EGP, C1 [I]; Biber et al., nominal style by register [I]; map row `nominalisation` [V-doc].

### `complex-noun-phrases`
- **Form:** Pre-modification: determiners, adjectives, noun modifiers (noun-noun compounds, singular modifier noun: *a three-hour delay*, *a ten-year-old*), hyphenated compounds. Post-modification: prepositional phrases, relative clauses, participle clauses, *to*-infinitive clauses, appositive noun phrases. The head noun determines agreement.
- **Use:** Dense information in academic, scientific and news writing; reading them requires finding the head noun. In writing, heavy modification moves to the right (post-modification) for readability.
- **Pitfalls:** zh-Hans natives place all modifiers before the noun (as in Mandarin), producing long pre-modified phrases with relative-clause content [I]. es, pt-BR and fr natives use *of*-chains instead of noun-noun compounds (Romance N *de* N order) and pluralise modifier nouns (*a three-hours delay*). hi natives may mismatch verb agreement with the nearest noun rather than the head. All groups mis-parse long compounds when reading. [I]
- **Teach and prove:** Identify the head noun; reorder modifiers; transform an *of*-phrase into a compound and vice versa; agreement item. One productive use = a noun phrase with at least two modifiers, correct order and agreement.
- **Sources:** Biber et al., noun phrase complexity in academic prose [I]; map row `complex-noun-phrases` and §5 Chinese note [V-doc].

### `article-nuance-advanced`
- **Form:** Generic reference three ways (*the* + singular for a class, *a* + singular for any member, zero + plural or uncountable for general statements); abstract nouns zero for general and *the* when specified (*the history of*); names (zero for most countries, people, single mountains and lakes; *the* with rivers, seas, plural names, *Republic*/*Kingdom*/*States*), illnesses (zero for most, *the flu* in AmE, *a cold*, *a headache*), institutions (*in hospital* BrE vs *in the hospital* AmE; *at school*, *in prison*), set phrases (*by car*, *at night*, *in the end* vs *at the end of*).
- **Use:** Fine control of generic vs specific reference and fixed-phrase articles distinguishes C1 writing; many points are idiomatic and differ between AmE and BrE.
- **Pitfalls:** zh-Hans and hi natives (no articles) omit *the* or over-correct by inserting it everywhere — the most persistent error to C1 (H&F [I]). es, pt-BR and fr natives use *the* for generic plurals and abstract nouns (*the life is*), and with names where their language uses an article. Over-use of *one* for *a* by hi natives (map §5) [V-doc].
- **Teach and prove:** Choose zero / *a* / *the* in academic and narrative texts; spot-and-fix article errors; AmE/BrE institutional-article recognition. One productive use = a bounded uncued cloze or short typed answer with 6 article decisions, at least one generic and one specific reference, at least 5 of 6 correct; a produced paragraph is practice.
- **Sources:** Hawkins & Filipović 2012, articles as criterial features [I]; PEU, entries on articles [I]; LE, Chinese and South Asian chapters [I]; map row `article-nuance-advanced` and §5 notes [V-doc].

### `fronting-and-end-weight`
- **Form:** Information structure principles: given before new (end focus); heavy (long) elements last (end weight), using extraposition (*it* + *be* + adjective + *that* / *to* clause), postponed subjects, *there*-constructions, passive to move a long agent to the end. Fronting of objects, complements and adverbials for contrast or linkage (object fronting: object + subject + verb, recognised as marked).
- **Use:** Making written and spoken text easy to process and linking sentences together; fronting is used sparingly for contrast and cohesion.
- **Pitfalls:** es, pt-BR and fr natives allow heavy clausal subjects at the start (Romance word order is freer with subject placement) and do not use extraposition [I]. zh-Hans natives front topics in topic-comment order, sometimes leaving an extra pronoun [I]. hi natives may front objects following Hindi's freer order [I].
- **Teach and prove:** Rewrite a sentence with extraposition; reorder a paragraph for given-new flow; choose the better-ordered version. One productive use = an extraposed or end-weighted construction chosen where the subject would otherwise be heavy.
- **Sources:** Biber et al., information packaging [I]; PEU, entries on information structure, *it* as preparatory subject [I]; map row `fronting-and-end-weight` [V-doc].

### `semi-modals-and-modal-nuance`
- **Form:** *be to* + base form (arrangement, instruction, destiny; formal and news), *be bound to* (certainty), *be supposed to* (expectation, obligation not fulfilled), *had better* + base form (strong advice, warning; negative *had better not*), *be due to*, *be likely to*, *be meant to*. Fine contrasts: *must* vs *have to* (internal vs external obligation, BrE), *may* vs *might* vs *could* (possibility shades), *will* vs *would* for habits and insistence.
- **Use:** Expressing shades of obligation, expectation and certainty precisely; *be supposed to* is very common in AmE speech for both duty and reported expectation.
- **Pitfalls:** All groups use *had better* as a polite suggestion (it is strong) or with *to*. es, pt-BR and fr natives transfer *deber/dever/devoir* to *must* for everything, missing *be supposed to*. zh-Hans and hi natives misread *be to* as purpose. *had better* and *would rather* mix-ups are common. [I]
- **Teach and prove:** Choose the semi-modal by meaning; typed fill-blank; scene target (warning, reporting an arrangement). One productive use = a semi-modal used with the intended meaning and correct form (*had better* + base, *be supposed to* + base).
- **Sources:** EGP, C1 [I]; PEU, entries on *be to*, *had better*, *supposed to*, *must* and *have to* [I]; map row `semi-modals-and-modal-nuance` [V-doc].

### `reduced-and-absolute-clauses`
- **Form:** Reduced adverbial clauses after subordinators (*while*, *when*, *once*, *if*, *although*, *unless*, *until*) with a participle or adjective and no subject or *be* (*when necessary*, *if possible*, *while waiting*); verbless clauses; absolute clauses with their own subject + participle or prepositional phrase (*weather permitting*, *all things considered*; *with* + noun + participle).
- **Use:** Compact formal and narrative writing; set absolutes occur in speech. The absolute clause has its own subject, so no dangling problem arises.
- **Pitfalls:** All groups reduce clauses whose subject differs from the main clause (dangling). es, pt-BR and fr natives use the gerund absolute (es *estando*) readily but with Romance word order [I]. zh-Hans and hi natives avoid them and write full clauses (not an error, but less dense). [I]
- **Teach and prove:** Reduce a full adverbial clause; identify the subject of an absolute; recognition in narrative and reports. One productive use = a reduced or absolute clause whose implied or explicit subject is correct.
- **Sources:** EGP, C1 [I]; Quirk et al., non-finite and verbless clauses [I]; map row `reduced-and-absolute-clauses` [V-doc].

### `distancing-and-tentative-forms`
- **Form:** Past forms with present meaning for politeness (*I wondered if*, *I was hoping*, *did you want*), continuous for tentativeness (*I'm wondering*, *I was thinking*), past continuous combined (*I was wondering if you could*), *would* + *like* / *suggest* / *say*, modal past (*could*, *might*) for requests and suggestions.
- **Use:** Softening requests, offers and suggestions in service, work and social settings; the "distance" is social, not temporal.
- **Pitfalls:** zh-Hans and hi natives interpret these forms as past time or produce present simple requests that sound abrupt [I]. es, pt-BR and fr natives use the imperfect or conditional for politeness (es *quería*/*querría*, pt-BR *queria*, fr *je voudrais*) and transfer well, but under-use the continuous [I]. hi natives may hear Indian English politeness forms (*kindly*) as the main device [I].
- **Teach and prove:** Choose the most polite of three requests (ranking once built); transform a direct request; scene target (asking a favour of a superior). One productive use = a past or continuous tentative form used for a request or suggestion in a scene.
- **Sources:** PEU, entries on distancing (past tense and progressive for politeness) [I]; EGP, C1 [I]; map row `distancing-and-tentative-forms` [V-doc].

### `academic-lexicon`
- **Form:** The general academic word stock across disciplines. The Academic Word List (Coxhead 2000) has 570 word families in ten sublists, compiled at Victoria University of Wellington [V] (https://en.wikipedia.org/wiki/Academic_Word_List, read 2026-12-09); later lists (e.g. the Academic Vocabulary List, Gardner & Davies 2014) are successors [I]. Band: beyond the most frequent 2,000 word families, EVP C1 [I]. Examples of families: *analyse*, *concept*, *establish*, *significant*, *derive*.
- **Use:** Reading and writing academic and professional texts; also frequent in serious journalism.
- **Pitfalls:** es, pt-BR and fr natives have a head start (many AWL items are Latinate cognates) but meet false friends (*eventual(ly)*, *actual(ly)*, *assist*, *pretend*) and wrong collocations [I]. zh-Hans and hi natives must learn the stock as new words and often mix word classes within families. [I]
- **Teach and prove:** Word-family tables; academic cloze; collocation choice (*conduct a study*); paraphrase a general word with an academic one. One productive use = an AWL family member used with correct form and collocation in a written answer.
- **Sources:** Wikipedia, "Academic Word List" [V] (URL above, 2026-12-09); Coxhead 2000, *TESOL Quarterly* (cited there; not read) [I]; EVP C1 [I]; map row `academic-lexicon` [V-doc].

### `proverbs-and-references`
- **Form:** Common proverbs and fixed sayings (taught as whole labels, often shortened in use), plus shared cultural, literary and media references in American and British use (classic films, TV, literature, sport and politics). EVP C1 band and beyond; selection from frequency in authentic media, not from proverb lists [I].
- **Use:** Understanding allusions in conversation, headlines and comedy; proverbs are often only half-quoted, so the learner must recognise the first half.
- **Pitfalls:** All groups translate a native proverb word for word, or use an English proverb in a formal register where it sounds trite. es, pt-BR and fr natives have many proverbs with partial equivalents and wrong word choices [I]. zh-Hans natives may transfer *chengyu* frequency, using proverbs far more than English speakers do [I].
- **Teach and prove:** Match proverb to meaning; complete a half-quoted proverb; explain a reference from a clip; recognition mainly. One productive use = explaining or using a proverb appropriately in context; many items are recognition only.
- **Sources:** EVP C1 [I]; map row `proverbs-and-references` [V-doc].

### `synonym-precision`
- **Form:** Sets of near-synonyms differing in meaning, collocation or register (labels: *big / large / great / huge*; *say / tell / state / claim*; *job / work / career / occupation*; *look / see / watch*; *rise / raise / increase*). EVP C1 band [I].
- **Use:** Choosing the precise word for meaning and collocation; a key criterion separating C1 from B2 writing.
- **Pitfalls:** All groups choose by dictionary translation and miss collocation (*great* vs *big* with *mistake*). es, pt-BR and fr natives prefer Latinate synonyms in all registers. zh-Hans and hi natives may use one general word for all contexts. [I]
- **Teach and prove:** Choose the best synonym for a collocate or register; rank synonyms by intensity; corpus-style concordance items (recognition). One productive use = selecting the collocationally and register-appropriate synonym in production.
- **Sources:** EVP C1 [I]; PEU, entries on confusable words [I]; map row `synonym-precision` [V-doc].

### `colloquial-and-slang-vocab`
- **Form:** Informal and slang vocabulary common in films, series and online speech in AmE and BrE (labels: *guy*, *kid*, *cool*, *awesome*, *gonna*, *wanna*, *kinda*, BrE *mate*, *quid*, *knackered*), online slang and abbreviations. Slang is fast-changing; selection must come from dated corpora or media, tagged by variety and date [I].
- **Use:** Understanding informal media and friends' speech; production only in appropriate informal settings. Recognition first.
- **Pitfalls:** All groups over-use dated or regional slang in the wrong setting, or mix AmE and BrE slang. hi natives may transfer Indian English colloquialisms that GA speakers do not use [I]. zh-Hans natives may learn slang from textbooks that are out of date [I].
- **Teach and prove:** Recognition: match slang to neutral meaning from clips; register-sort items (slang vs neutral). Mainly recognition; one productive use = a common colloquial word in an informal chat scene, appropriate to the setting.
- **Sources:** EVP C1 [I]; map row `colloquial-and-slang-vocab` [V-doc].

### `expressive-intonation`
- **Form:** Nuclear tones: fall (finality, statement), rise (questions, uncertainty), fall-rise (reservation, implication, contrast, partial agreement), rise-fall (surprise, strong feeling), high and low key and pitch range. In GA the fall-rise exists but is used less than in BrE [I].
- **Use:** Signalling attitude and implied meaning — reservation, surprise, irony, politeness — beyond the words. Misreading tone causes pragmatic misunderstandings.
- **Pitfalls:** zh-Hans natives use pitch lexically and may use a flat or wide-ranged contour that sounds bored or excited [I]. fr natives use a rising contour at phrase ends that can sound questioning [I]. es and pt-BR natives use a narrower range; hi natives a different set of nuclear placements, both of which can be misread [I].
- **Teach and prove:** Listen-and-choose the attitude; minimal-pair tone items (same words, different tone); Say-it with a target tone as practice. Proof: a hear-and-choose item on the attitude, scored exactly. Under D8: practice only (pronunciation concepts do not count for level-up); productive scoring of this feature waits for phone-level (GOP) scoring (`phonology/en.md`, Scoring).
- **Sources:** Celce-Murcia et al. 2010, intonation [I]; Wells 2006, *English Intonation* [I]; map row `expressive-intonation` [V-doc].

### `fast-speech-reduction`
- **Form:** Reduced forms of fast casual speech: weak forms everywhere, contractions beyond the written ones (*gonna*, *wanna*, *gotta*, *lemme*, *kinda*, *dunno*, *y'all* regional), dropped *h* in pronouns, schwa deletion, flapping and glottal replacement, *-ing* as /ɪn/. AmE and BrE reductions differ (flap vs glottal stop) [I].
- **Use:** Understanding films, series, podcasts and fast conversation; producing a few reductions in casual speech is natural, but unreduced forms are always acceptable.
- **Pitfalls:** All groups fail to segment reduced chains; written-form expectations block recognition. Learners who adopt *gonna* may use it in formal writing. [I]
- **Teach and prove:** Typed fill-blank from audio (reduced chunk typed in full form); listen-and-choose; recognition first. Proof: a reduced chunk typed or chosen in full. Productive use optional (Say-it of a reduced chunk in an informal scene), practice only. Under D8: practice only (pronunciation concepts do not count for level-up); productive scoring of this feature waits for phone-level (GOP) scoring (`phonology/en.md`, Scoring).
- **Sources:** Celce-Murcia et al. 2010, connected speech [I]; Roach 2009 [I]; map row `fast-speech-reduction` [V-doc].

### `major-varieties-recognition`
- **Form:** Recognition features of GA (rhotic, flap /t/, *lot*–*palm* merger, /æ/ in *bath*), Southern British (non-rhotic, /ɑː/ in *bath* words, rounded *lot* vowel, glottal /t/ in casual speech), and other major varieties: Australian, Irish, Scottish, Indian English (retroflex /t d/, syllable-based rhythm, *v*/*w* merger), Nigerian and others. Labels and single words only.
- **Use:** Following speakers of several accents in media and international workplaces; taught for listening, not production.
- **Pitfalls:** Learners who learned only one model misjudge other varieties as wrong or fail to understand them. hi natives are familiar with Indian English and may find GA or BrE rhythm harder [I]. zh-Hans natives may have learned one model only [I].
- **Teach and prove:** Identify the variety from a short clip; listen-and-choose words across accents. Recognition only. Under D8: practice only (pronunciation concepts do not count for level-up); productive scoring of this feature waits for phone-level (GOP) scoring (`phonology/en.md`, Scoring).
- **Sources:** Wells 1982, *Accents of English* [I]; map row and C1 placement note `major-varieties-recognition` [V-doc].

### `debate-and-persuasion`
- **Form:** Functional exponents: rebuttal (a concession frame with *but*; a frame naming the problem with the other argument), strategic concession (*granted*, *admittedly*), rhetorical devices (rhetorical questions, tricolon, contrast), appeals to evidence and values, intensifiers.
- **Use:** Persuading and rebutting in debate, meetings and argued writing; strategic concession increases credibility.
- **Pitfalls:** zh-Hans and hi natives may avoid direct rebuttal in public [I]; es, pt-BR and fr natives may sound confrontational when transferring native rebuttal style [I]. All groups over-use *I think* and under-use evidence frames. [I]
- **Teach and prove:** Rebut a short argument; choose the most persuasive move; scene target (debate with the tutor). One productive use = a rebuttal or strategic concession that addresses the opposing point in a scene.
- **Sources:** CEFR Companion Volume, C1 formal discussion and argument [I]; map row `debate-and-persuasion` (can-do §2) [V-doc].

### `explaining-cultural-references`
- **Form:** Functional exponents: introducing a reference (*it's a reference to*), explaining (*basically, it's*), relating to the listener's culture (*it's a bit like... in your country*), checking understanding.
- **Use:** Mediating a reference, custom or implication to someone who does not share it, online or face to face.
- **Pitfalls:** All groups assume shared knowledge or translate literally. Learners may explain their own culture's references with native-language terms left untranslated. [I]
- **Teach and prove:** Mediation task: explain a reference in a clip to a character; choose the best explanation; scene target. One productive use = an explanation that identifies the reference and its meaning or implication for a listener.
- **Sources:** CEFR Companion Volume, mediation: facilitating pluricultural space (C1) [I]; map row `explaining-cultural-references` [V-doc].

### `idiomatic-fluency`
- **Form:** Idioms and fixed expressions used naturally in context (labels drawn from EVP C1 idioms [I]); circumlocution strategies (*it's a kind of*, *the thing you use for*, *what's the word*).
- **Use:** Sounding natural; getting round a vocabulary gap without stopping. Idioms are used sparingly by natives; overuse sounds unnatural.
- **Pitfalls:** All groups over-use idioms learned from lists, use dated ones, or alter fixed wording. es, pt-BR and fr natives translate native idioms literally [I]. zh-Hans natives over-use set phrases [I].
- **Teach and prove:** Complete an idiom; choose an idiom for a context; circumlocution task (describe an unknown word). One productive use = an idiom used with fixed wording in an appropriate context, or a successful circumlocution.
- **Sources:** CEFR Companion Volume, C1 vocabulary range and compensating [I]; map row `idiomatic-fluency` [V-doc].

### `irony-and-understatement`
- **Form:** Devices: understatement (*not bad*, *a bit*, *quite* in BrE), litotes (*not un-*), sarcastic praise, ironic tone (flat or exaggerated intonation), hyperbole for humour. BrE *quite* = fairly; AmE *quite* = very [I].
- **Use:** Much English humour and politeness depends on these devices, especially in British English; misreading them causes misunderstandings in both directions.
- **Pitfalls:** All groups take understatement literally. zh-Hans and hi natives may miss sarcasm in text without tone cues [I]. es, pt-BR and fr natives may read BrE understatement as lack of enthusiasm [I]. AmE/BrE *quite* confusion affects all. [I]
- **Teach and prove:** Listen-and-choose literal vs intended meaning; read and interpret; recognition mainly. One productive use = interpreting or producing understatement appropriately in a scene; mostly recognition.
- **Sources:** CEFR Companion Volume, C1 understanding implicit meaning [I]; map row `irony-and-understatement` [V-doc].

### `steering-a-discussion`
- **Form:** Functional exponents (labels): open questions that widen the discussion (asking how others see it), interim summaries (a summarising frame with *so*), weighing viewpoints (*on balance*, *on the one hand... on the other*), refocusing (*lose sight of*, *coming back to*), bringing in quieter participants by name, and closing moves (a *shall we* proposal to stop).
- **Use:** Leading a group towards a productive outcome in meetings, seminars and online calls. It extends `facilitating-a-discussion` (B2) with summarising and evaluating positions, which requires accurate paraphrase of others. English-speaking meeting culture expects the chair to sound inclusive rather than directive [I].
- **Pitfalls:** zh-Hans and hi natives may hesitate to interrupt or redirect senior participants and so lose control of the discussion [I]. es, pt-BR and fr natives may redirect with imperatives translated from their language, which sound abrupt in English [I]. All groups summarise inaccurately or slip their own view into a "neutral" summary. [I]
- **Teach and prove:** Choose the steering move for a point in a discussion transcript; summarise two positions fairly; scene target (chair a three-character discussion with the tutor's characters and close it). One productive use = an interim summary or refocusing move that represents others' positions accurately and moves the discussion on.
- **Sources:** CEFR Companion Volume, mediation: leading group work, managing interaction (C1) [I]; map row `steering-a-discussion` (can-do §2 shared id) [V-doc].

### `storytelling-and-anecdote`
- **Form:** Narrative structure as labels (abstract, orientation, complication, evaluation, resolution, coda); the historic (narrative) present for vividness; informal *this* + noun as an indefinite introducer of a new character or thing; quotative *be like* and *go* (informal) alongside *say*; timing devices (pause before the punchline, a *what*-cleft for the climax); evaluation phrases (*you'll never guess*, *the funny thing was*).
- **Use:** Telling engaging personal stories in conversation and presentations. The narrative present and quotatives are informal and common in AmE storytelling; a rounded ending (coda) returns to the present conversation.
- **Pitfalls:** All groups switch between present and past mid-story without control. es, pt-BR and fr natives map their imperfect/preterite contrast onto past continuous/past simple imperfectly (over-using the past continuous for background states) [I]. zh-Hans natives drop tense marking when a time word is present (map §5) [V-doc]. Quotative *be like* in formal settings is a register error. [I]
- **Teach and prove:** Order the parts of a story; fix tense consistency in a narrative; choose the quotative by register; scene target (tell an anecdote prompted by the tutor, with a clear ending). One productive use = an anecdote with recognisable structure and consistent tense choice (all past or controlled historic present).
- **Sources:** CEFR Companion Volume, sustained monologue: describing experience (C1) [I]; Labov's narrative structure as taught in discourse analysis [I]; map row `storytelling-and-anecdote` [V-doc].

### `synthesis-of-sources`
- **Form:** Attribution frames (*according to*, *X argues*, *X and Y both find*), comparison and contrast between sources (*whereas X..., Y...*, *in contrast to*, *similarly*), synthesis connectors (*taken together*, *overall*, a frame naming a common thread), paraphrase and condensation (nominalisation, reporting verbs).
- **Use:** Combining several sources into one coherent account in written reports and spoken briefings, organised by theme rather than by source. A mediation skill central to study and professional work.
- **Pitfalls:** All groups summarise sources one after another without integrating them, or copy wording (patchwriting). zh-Hans and hi natives may omit attribution so sources merge with the writer's view [I]. es, pt-BR and fr natives may produce long nominal sentences that obscure which source says what [I].
- **Teach and prove:** Mediation task combining two or three short cited texts into one paragraph; choose synthesis connectors; identify which claim comes from which source. One productive use = a paragraph organised by theme that integrates at least two attributed sources in the learner's own words.
- **Sources:** CEFR Companion Volume, mediation: processing text in writing, synthesising (C1) [I]; map row `synthesis-of-sources` [V-doc].

### `wordplay-and-humour`
- **Form:** Puns built on homophones and homographs, polysemy and phrasal-verb double meanings; headline wordplay (puns on idioms and titles); garden-path and set-up/punchline structure; humour styles such as deadpan, self-deprecation and absurdity. Taught through cited examples from media only, never invented jokes.
- **Use:** Understanding jokes, headlines, adverts, memes and comedy, which often rely on a second meaning; producing light wordplay in informal settings is optional.
- **Pitfalls:** All groups miss puns that depend on sound contrasts they do not hear (vowel length, *th*, final consonants — see the A1 pronunciation concepts). zh-Hans natives may miss puns that hinge on stress or reduced forms [I]. es, pt-BR and fr natives may read cognate-based puns with the wrong sense [I]. Humour norms (self-deprecation, teasing) differ by culture, and learners may take teasing as hostility [I].
- **Teach and prove:** Explain the two meanings of a cited pun; match headline to its double meaning; recognition mainly. One productive use = a correct explanation of a pun's two meanings; producing wordplay is not required.
- **Sources:** CEFR Companion Volume, C1 understanding implicit meaning and humour [I]; map row `wordplay-and-humour` [V-doc].

### `written-cohesion`
- **Form:** Reference (pronouns, *this* / *these* + summary noun, *the former* / *the latter*, *such*), substitution and ellipsis, lexical chains (repetition, synonyms, superordinates, general nouns: *issue*, *problem*, *approach*, *trend*), connectors, paragraphing with topic sentences, and given-new ordering (see `fronting-and-end-weight`).
- **Use:** Making long texts easy to follow. *this* + summary noun at the start of a sentence is a key English cohesive device in academic and professional writing; bare *this* is often ambiguous.
- **Pitfalls:** es, pt-BR and fr natives use bare *this* or *it* for whole ideas (*esto*, *isso*, *cela*), making reference vague [I]. zh-Hans natives may over-use connectors and under-use reference [I]. hi natives may use *the same* as a pronoun, an Indian English feature unusual in GA [I]. All groups repeat the same noun where a synonym or general noun would vary the chain. [I]
- **Teach and prove:** Fix cohesion in a paragraph (replace repeated nouns, add summary nouns); choose the reference item; reorder sentences into a coherent paragraph. One productive use = a written paragraph that uses at least one *this* + summary noun and has no ambiguous reference.
- **Sources:** CEFR Companion Volume, coherence and cohesion (C1) [I]; Halliday & Hasan, *Cohesion in English* (1976) [I]; map row `written-cohesion` [V-doc].

### `register-switching`
- **Form:** Markers of formal, neutral and informal English: vocabulary (Latinate vs phrasal verbs, see `phrasal-vs-latinate-register`), contractions, passive and nominal style vs active and verbal style, sentence length and complexity, address terms and greetings, hedging and directness, ellipsis (informal) and full forms (formal).
- **Use:** Moving between registers in speech and writing as context, audience and medium change, within one conversation or task. C1 users adjust consistently; mixing registers in one text is the main error.
- **Pitfalls:** es, pt-BR and fr natives over-formalise speech through Latinate vocabulary [I]. hi natives may combine Indian English formal markers with informal vocabulary [I]. zh-Hans natives may write informal messages in a textbook-formal style [I]. All groups mix contractions with very formal vocabulary in the same text. [I]
- **Teach and prove:** Rewrite a short text in another register; identify the register markers in a text; scene target where the interlocutor changes (friend to manager). One productive use = a register transformation of a short text that changes at least vocabulary and grammar markers consistently.
- **Sources:** CEFR Companion Volume, sociolinguistic appropriateness (C1) [I]; Biber et al., register variation [I]; map row `register-switching` [V-doc].

### `online-tone-and-register`
- **Form:** Tone markers in writing online: punctuation (a full stop at the end of a short chat message can read as curt or cold in informal use [I]; multiple exclamation marks; all capitals read as shouting), emoji and emoticons, softeners (*just*, *maybe*, *no worries*), abbreviations (*lol*, *tbh*, *imo*), greetings and sign-offs by platform; misunderstanding repair (an apology for tone: *came out wrong*).
- **Use:** Adapting tone across platforms (work chat, email, social media comments, group messages) and resolving misunderstandings in writing, where intonation and facial cues are missing.
- **Pitfalls:** All groups transfer native online conventions, which differ by culture [I]. Learners may sound abrupt (no softeners, bare imperatives) or over-familiar (slang in work chat). hi and zh-Hans natives may write online messages more formally than peers expect [I].
- **Teach and prove:** Rewrite a message for a given platform and relationship; choose which version is likely to be read as rude; scene target (repair a misunderstanding in a chat). One productive use = a message with tone appropriate to platform and relationship, or a successful repair message.
- **Sources:** CEFR Companion Volume, online interaction: online conversation and discussion (C1) [I]; map row `online-tone-and-register` [V-doc].

### `strong-language-awareness`
- **Form:** Swear words, slurs and taboo words, taught by category (mild, moderate, strong; insult vs exclamation; slur targeting a group) and by variety, since the strength of some words differs between AmE and BrE [I]. Content shows the words only where the owner's content policy allows; a slur is never a practice item.
- **Use:** Recognising how strong and how offensive a word is when met in films, series and online speech, and understanding the social consequences of using it. Never required in production.
- **Pitfalls:** All groups underestimate the strength of swear words in a foreign language and use them casually, or treat a word that is mild in one variety as mild in the other [I]. Slurs are far more offensive than learners realise; some reclaimed in-group uses are not available to outsiders [I].
- **Teach and prove:** Recognition only: rate the strength of a word in a cited media context; choose whether a word is acceptable in a given setting. Recognition only.
- **Sources:** CEFR Companion Volume, C1 sociolinguistic appropriateness [I]; Ofcom audience research on offensive language (UK) as a candidate source to verify [I]; map row `strong-language-awareness` [V-doc].

### `literary-and-journalistic-register`
- **Form:** Literary prose features (free indirect speech, varied sentence rhythm, inversion, unusual collocations, past perfect for flashback, the narrative past) and journalistic features (headline grammar, the lead paragraph with who-what-when-where, attribution with *said* placed after the quote, broadsheet vs tabloid vocabulary, nominal style).
- **Use:** Recognising and reading these styles: knowing that headline shortcuts and literary deviations are deliberate, not errors. Recognition first; learners do not need to write literary prose.
- **Pitfalls:** All groups read headline shortcuts (present tense for past, dropped articles) as errors or misread their time reference. es, pt-BR and fr natives may misread free indirect speech as the narrator's view [I]. zh-Hans and hi natives may find dense broadsheet noun phrases hard to parse (see `complex-noun-phrases`). [I]
- **Teach and prove:** Identify style features in a cited text; decode a headline; recognise free indirect speech. Recognition only (map description); one practice use = correctly identifying a feature and its effect.
- **Sources:** CEFR Companion Volume, C1 reading [I]; PEU, entry on headlines [I]; map row `literary-and-journalistic-register` [V-doc].

### `world-englishes-awareness`
- **Form:** Concepts as labels: Kachru's inner, outer and expanding circles; English as a lingua franca (ELF); national standards such as Indian, Nigerian and Singaporean English, with distinctive features named as labels (for example invariant question tags, stative continuous, *the same* as pronoun in Indian English [I]).
- **Use:** Understanding that these varieties have their own norms; adjusting expectations and accommodation strategies in international communication. Carries the map's variety policy at C1.
- **Pitfalls:** All groups treat non-GA/BrE forms as errors or rank varieties by prestige. hi natives may have been told their Indian English is "wrong"; the map's policy is to say "in American English" rather than "wrong" (map header, §5 Hindi) [V-doc]. Learners from all groups may also over-accommodate and copy features they cannot yet control. [I]
- **Teach and prove:** Recognition only: identify the variety of a feature, match features to varieties, decide whether a form is a variety feature or a learner error under the map's policy. Recognition only.
- **Sources:** Kachru, three circles model [I]; Jenkins 2000 [I]; map row, C1 placement note and header variety policy [V-doc].

## C2

### `literary-and-archaic-grammar`
- **Form:** Formulaic subjunctives (*be that as it may*, *so be it*, *come what may*, *suffice it to say*, *long live*), older pronoun and verb forms (*thou*, *thee*, *thy*, *ye*; *-est* and *-eth* endings; *hath*, *doth*), *were* subjunctive in all persons, older negatives without *do* (*I know not*), and poetic word order (adjective after noun, object or complement fronted).
- **Use:** Recognising older and literary forms in classic literature, the King James Bible and Shakespeare quotations, legal formulae and fixed phrases still used today. The formulaic subjunctives are the only productive part; the rest is for reading.
- **Pitfalls:** All groups misread *-eth* / *-est* forms and *thou* as plurals or as errors. es, pt-BR and fr natives may misread *thou* / *you* as a polite / familiar contrast equivalent to their own *tú/usted*, *tu/você*, *tu/vous*; historically it was partly so, but the modern effect is archaic, not familiar [I]. Using archaic forms in modern writing sounds comic. [I]
- **Teach and prove:** Recognition: match an archaic form to its modern equivalent; identify the formulaic subjunctive in a cited text. Mostly recognition only; one productive use = a formulaic subjunctive used in an appropriate formal context.
- **Sources:** PEU, entry on subjunctive [I]; Quirk et al., subjunctive and archaic forms [I]; map row `literary-and-archaic-grammar` [V-doc].

### `marked-syntax-for-effect`
- **Form:** Deliberate departures from neutral order: fronted objects and complements, inversion after fronted adverbials of place (*here comes*, *down came*-type orders), verbless fragments, very short sentences after long ones, parallelism and tricolon, cleft and pseudo-cleft for drama.
- **Use:** Creating rhythm, emphasis and voice in persuasive writing, speeches, journalism and fiction; a C2 writer chooses these sparingly and knows the effect.
- **Pitfalls:** Over-use makes text mannered; uncontrolled fragments are read as errors in formal assessment. Learners from all groups transfer native rhetorical patterns: fr natives long periodic sentences, es and pt-BR natives long subordinated chains [I], zh-Hans natives parallel four-part structures [I].
- **Teach and prove:** Identify the effect of a marked structure in a cited text; rewrite a neutral passage for a stated effect; compare two versions. One productive use = a marked structure chosen for a stated effect and executed grammatically.
- **Sources:** Biber et al., information structure and marked word order [I]; map row `marked-syntax-for-effect` [V-doc].

### `contested-usage`
- **Form:** Points where prescriptive rules and usage diverge: singular *they* (widely accepted; recommended by major style guides [I]), split infinitives (accepted), *who* vs *whom* (*whom* formal and receding), *less* vs *fewer* (*less* with count nouns common in speech, criticised in writing), sentence-final prepositions (normal), *data* as singular or plural, sentence adverb *hopefully*, *between you and I*, *literally* as an intensifier.
- **Use:** Knowing which choices readers notice and judge in formal and edited writing, and which are acceptable everywhere; choosing safely for the audience.
- **Pitfalls:** All groups follow textbook rules rigidly (avoiding stranded prepositions, using *whom* in speech), which sounds stiff, or ignore formal expectations in edited writing. Learners from gendered-pronoun languages (es, pt-BR, fr, hi) may find singular *they* odd; zh-Hans spoken pronouns do not mark gender, so the concept is familiar but the written form is new [I].
- **Teach and prove:** Choose the safest option for a formal vs informal context; explain which choice a strict editor would change; spot usage that would be flagged. One productive use = a register-appropriate choice on a contested point in a produced text.
- **Sources:** PEU, entries on the contested points [I]; Huddleston & Pullum, *The Cambridge Grammar of the English Language* (2002) [I]; map row `contested-usage` [V-doc].

### `connotation-and-nuance`
- **Form:** Near-synonym sets differing in connotation, evaluation and register (labels: *slim / skinny / thin / slender*; *thrifty / frugal / stingy / mean* (stingy sense mainly BrE); *determined / stubborn / pig-headed*; *famous / notorious*; *childlike / childish*). EVP C2 band [I].
- **Use:** Choosing words for their evaluative loading — positive, neutral or negative — and recognising a writer's slant through word choice.
- **Pitfalls:** All groups choose by denotation from a bilingual dictionary and miss the evaluation. es, pt-BR and fr natives meet cognates whose connotation differs (*notorious*, *sensible*, *ambitious* can carry different loading) [I]. *mean* = stingy is mainly BrE, *mean* = unkind is normal in both; the stingy sense confuses everyone [I].
- **Teach and prove:** Rank words on a positive-negative scale; choose the word that fits a stated attitude; identify the slant in a cited text. One productive use = a word chosen for its intended connotation in a produced text.
- **Sources:** EVP C2 [I]; map row `connotation-and-nuance` [V-doc].

### `rare-and-literary-lexicon`
- **Form:** Low-frequency, literary and specialised vocabulary well beyond the Okiri C1 target (~8,000 lemmas, map §1) [V-doc]: literary adjectives and verbs, older words still met in literature, and specialised terms of law, medicine and science met in general reading. Selected from frequency in literary and quality-press corpora, not from "difficult word" lists [I].
- **Use:** Reading literary works and specialist texts with full understanding; productive use is selective and must fit the register.
- **Pitfalls:** All groups attempt to impress with rare words in the wrong register. es, pt-BR and fr natives recognise many rare Latinate words easily but over-use them in writing [I]; zh-Hans and hi natives must learn them as new forms. [I]
- **Teach and prove:** Recognition mainly: meaning from context in cited literary passages; choose a definition. One productive use = a rare word used correctly and appropriately in a produced text; most items are recognition only.
- **Sources:** EVP C2 [I]; map §1 vocabulary targets [V-doc]; map row `rare-and-literary-lexicon` [V-doc].

### `prosody-for-precision`
- **Form:** Full control of nuclear placement, tone choice, pitch range, pausing and tempo to make fine distinctions: defining vs non-defining clauses in speech, scope of negation and of *only*, contrastive and implied meanings, list closure vs continuation.
- **Use:** Making meaning precise in speech where punctuation is not available; distinguishing what is said from what is implied.
- **Pitfalls:** Residual native prosody in all groups: French phrase-final prominence, Spanish and Portuguese narrower pitch range, Mandarin lexical tone interference, Indian English nuclear placement (map §5) [V-doc]. These rarely block understanding but can change implied meaning. [I]
- **Teach and prove:** Listen-and-choose the intended reading (same words, different meaning); Say-it with a cued meaning as practice. Proof: a hear-and-choose item on the intended meaning, scored exactly. Under D8: practice only (pronunciation concepts do not count for level-up); productive scoring of this feature waits for phone-level (GOP) scoring (`phonology/en.md`, Scoring).
- **Sources:** Celce-Murcia et al. 2010, intonation [I]; Wells 2006 [I]; map row `prosody-for-precision` [V-doc].

### `regional-accents`
- **Form:** Regional and social accents across the English-speaking world: within the US (Southern, New York, African American English), within the UK and Ireland (Scottish, Irish, Northern English, London), and Australian, New Zealand, South African, Caribbean, West African and South Asian varieties. Features as labels (rhoticity, vowel shifts, *h*-dropping, *th*-fronting).
- **Use:** Following speakers of any accent after brief exposure; recognition only. Extends `major-varieties-recognition` (C1) to less familiar accents and social variation.
- **Pitfalls:** All groups struggle with unfamiliar accents in fast speech and may judge non-standard accents negatively. Learners who learned one model may misread features like *th*-fronting as mistakes. [I]
- **Teach and prove:** Recognition only: identify a region from a clip; type a short cited chunk from audio; match feature to accent. Under D8: practice only (pronunciation concepts do not count for level-up); productive scoring of this feature waits for phone-level (GOP) scoring (`phonology/en.md`, Scoring).
- **Sources:** Wells 1982, *Accents of English* [I]; map row `regional-accents` [V-doc].

### `allusion-and-wordplay`
- **Form:** Allusions to literature (Shakespeare, the Bible, nursery rhymes), films, TV, politics and advertising; altered quotations and titles in headlines; sustained punning and literary reference.
- **Use:** Following allusion and wordplay in quality journalism, literature, comedy and speeches, and using a well-known allusion appropriately. Builds on `proverbs-and-references` and `wordplay-and-humour`.
- **Pitfalls:** All groups miss allusions to texts not shared across cultures; learners may over-use famous quotations as decoration. es, pt-BR and fr natives may know the source in translation but not the English wording [I].
- **Teach and prove:** Identify the source of an allusion in a cited headline; explain the effect; recognition mainly. One productive use = explaining an allusion's source and effect, or using a common allusion appropriately.
- **Sources:** CEFR Companion Volume, C2 reading and listening [I]; map row `allusion-and-wordplay` [V-doc].

### `building-consensus`
- **Form:** Functional exponents (labels): identifying common ground (a pseudo-cleft naming where all agree), reframing a disagreement as a shared problem, proposing compromises (*what if*), testing agreement (*live with*), recording decisions.
- **Use:** Guiding discussion of complex or sensitive topics towards agreement in work, community and online settings; the C2 step beyond `steering-a-discussion`.
- **Pitfalls:** All groups may push their own view while claiming neutrality. Directness and deference norms transfer (see `polite-disagreement`) [I]. Learners may declare consensus too early, using *we all agree* where agreement is partial. [I]
- **Teach and prove:** Scene target (guide three characters with different positions to a compromise); choose the move that reframes a conflict. One productive use = a consensus move that names common ground or a compromise accepted in the scene.
- **Sources:** CEFR Companion Volume, mediation: facilitating collaborative interaction, managing conflict (C2) [I]; map row `building-consensus` [V-doc].

### `explaining-how-a-text-works`
- **Form:** Metalanguage for analysing texts: slant and bias (*loaded*, *one-sided*), register (*formal*, *colloquial*), devices (*understatement*, *irony*, *rhetorical question*, *hedging*), structure and implied reader; reporting frames (*the writer implies*, *the tone suggests*).
- **Use:** Explaining to someone else how a text achieves its effect — its slant, register, understatement and irony — in mediation, education and media literacy.
- **Pitfalls:** All groups summarise the content instead of analysing how it works. Learners may misread British understatement or irony (see `irony-and-understatement`) and therefore misexplain the slant. [I]
- **Teach and prove:** Mediation task: explain the slant or tone of a cited text to a character; identify the device behind an effect. One productive use = an explanation naming a device in the text and its effect on the reader.
- **Sources:** CEFR Companion Volume, mediation: analysis and criticism of creative texts, explaining data (C2) [I]; map row `explaining-how-a-text-works` [V-doc].

### `fine-modification`
- **Form:** Intensifiers (*utterly*, *thoroughly*, *highly*, *deeply*, *entirely*) and their collocational limits; downtoners (*slightly*, *somewhat*, *fairly*, *rather*, *a touch*); approximators and qualifiers (*virtually*, *more or less*, *to a degree*); BrE vs AmE *quite* and *rather*; gradable vs non-gradable adjectives (*very* with gradable, *absolutely* with extreme adjectives).
- **Use:** Precise intensifying, downtoning and qualifying of claims in speech and writing; the C2 extension of `hedging-and-nuance`.
- **Pitfalls:** All groups over-use *very* and *really*, and combine *very* with extreme adjectives. es, pt-BR and fr natives transfer *muy*, *muito*, *très* collocations [I]. zh-Hans natives may stack intensifiers [I]. hi natives may use *too* as "very", an Indian English feature [I].
- **Teach and prove:** Choose the modifier that collocates and fits the degree; gradable vs extreme adjective items; rewrite a claim with a precise qualifier. One productive use = a collocationally correct, precisely chosen modifier in a produced answer.
- **Sources:** CEFR Companion Volume, C2 [I]; PEU, entries on *quite*, *rather*, *very* and extreme adjectives [I]; map row `fine-modification` [V-doc].

### `genre-conventions`
- **Form:** Conventions (labels) of reports (headings, executive summary, recommendations), reviews (evaluation, recommendation, star ratings), complex formal letters (purpose, background, request, closing formula), feature and opinion articles (hook, standfirst, argument, ending that returns to the hook); AmE vs BrE letter and date conventions.
- **Use:** Writing and speaking in a genre with full control, and bending conventions deliberately for effect.
- **Pitfalls:** All groups transfer native genre conventions (letter openings, essay structure — see `structuring-an-argument`) [I]. Learners may follow a template rigidly and lose voice. [I]
- **Teach and prove:** Identify genre features in a cited text; reorder a text into its genre structure; genre writing task. One productive use = a short text that meets the conventions of the stated genre.
- **Sources:** CEFR Companion Volume, C2 written production [I]; map row `genre-conventions` [V-doc].

### `managing-online-friction`
- **Form:** De-escalation and repair moves in writing (labels): acknowledging feelings, restating the other person's point, apologising for the effect without conceding the point, moving to private channels, clarifying intent; avoiding tone triggers (capitals, sarcasm, bare imperatives).
- **Use:** Anticipating and defusing misunderstanding and emotional reactions in comment threads, group chats and work channels; the C2 extension of `online-tone-and-register`.
- **Pitfalls:** All groups misread tone in writing and respond to the literal text. Directness norms transfer [I]. Learners may over-apologise or use formulas that read as passive-aggressive in English. [I]
- **Teach and prove:** Choose the reply most likely to de-escalate; rewrite an inflammatory reply; scene target (a heated thread). One productive use = a reply that acknowledges the other side and moves the exchange to a calmer footing.
- **Sources:** CEFR Companion Volume, online interaction (C2) [I]; map row `managing-online-friction` [V-doc].

### `self-repair-and-restructuring`
- **Form:** Restructuring strategies: abandoning a structure and restarting smoothly (*or rather*, *let me put that differently*), switching to a paraphrase or synonym, using a general word plus description, and planning ahead to avoid dead ends.
- **Use:** Getting round a difficulty so smoothly that the listener hardly notices; the C2 extension of `reformulating`.
- **Pitfalls:** All groups stop, apologise or switch to the native language at a gap. Filler transfer from the native language (map discussion under `reformulating`) [I].
- **Teach and prove:** Scene target with a planned gap (a word the learner is told not to use); circumlocution task. One productive use = a restructured utterance that completes the meaning without a visible breakdown.
- **Sources:** CEFR Companion Volume, compensating and monitoring and repair (C2) [I]; map row `self-repair-and-restructuring` [V-doc].

### `social-meaning-of-variation`
- **Form:** Concepts (labels): accent and dialect prestige, standard vs non-standard, covert prestige, code-switching and code-mixing (Hindi-English mixing included), style shifting, identity signalling through variety.
- **Use:** Understanding what accent, dialect and variety choices signal in the English-speaking world and mediating those meanings; the C2 extension of `world-englishes-awareness`.
- **Pitfalls:** All groups may stereotype accents or rank them. hi natives may see Hindi-English code-mixing as incorrect English rather than as a normal bilingual practice (map §5 Hindi) [V-doc].
- **Teach and prove:** Recognition only: identify what a variety choice signals in a cited clip; discuss code-mixing as a practice. Recognition only.
- **Sources:** Kachru [I]; map row `social-meaning-of-variation` and §5 Hindi strand [V-doc].

### `institutional-and-diplomatic-register`
- **Form:** Features of official, legal-adjacent and diplomatic English: impersonal and passive constructions, *shall* for obligation in legal texts, defined terms, formulaic openings and closings, hedged and face-saving phrasing (formulae of noting and regret, recognised as labels), nominal style.
- **Use:** Reading and writing official correspondence, policy documents and diplomatic statements; recognising what is meant behind the formulae.
- **Pitfalls:** All groups over- or under-formalise. es, pt-BR and fr natives may transfer their own bureaucratic register, which is often more elaborate than plain-English official style [I]. hi natives may transfer Indian English official formulae [I].
- **Teach and prove:** Rewrite a text into institutional register; decode the meaning behind a diplomatic formula in a cited statement. One productive use = a short institutional text with appropriate impersonal and formulaic features.
- **Sources:** CEFR Companion Volume, C2 [I]; map row `institutional-and-diplomatic-register` [V-doc].

### `cross-cultural-mediation`
- **Form:** Mediation strategies (labels): explaining different expectations, reframing a remark for another community, anticipating misunderstanding, building bridges between conventions of politeness, directness and time.
- **Use:** Mediating between people of different communities and expectations in work, study and everyday situations, in English and between English and the learner's language.
- **Pitfalls:** All groups assume their own norms are shared, or stereotype the other culture. Learners may mediate literally, passing on words without the intended force. [I]
- **Teach and prove:** Mediation scene where two characters misunderstand each other; choose the best bridging move. One productive use = a mediation move that explains the misunderstanding and makes the intent clear to both sides.
- **Sources:** CEFR Companion Volume, mediation: facilitating pluricultural space, acting as intermediary (C2) [I]; map row `cross-cultural-mediation` [V-doc].
