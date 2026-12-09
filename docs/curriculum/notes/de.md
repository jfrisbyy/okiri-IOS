# German (de): grammar and usage notes

```gate
language: de
concepts: 246
written_by: workflow notes agents, 2026-12-09
```

This file holds one grammar and usage entry per concept of the German map
(`docs/curriculum/de.md`), in map order and grouped by level, in the format of
`docs/languages/STANDARD.md` §2.2: Form, Use, Pitfalls (with the native languages en, es, zh-Hans,
hi, pt-BR and fr in mind), Teach and prove, and Sources. It was written by AI notes agents on
9 December 2026 from the references listed in the map's §7: "PD" is *Profile deutsch* (the
level inventories), "DG" the Duden grammar (*Die Grammatik*, Duden vol. 4), "HB" Helbig and
Buscha, *Deutsche Grammatik*, and "RdR" the Rat für deutsche Rechtschreibung (*Amtliches
Regelwerk*); these are cited from the writers' knowledge ([I]) unless an entry says it was read
today. The map (`docs/curriculum/de.md`) and its contrast notes are cited as [V-doc]. Every factual claim carries an evidence tag: [V] verified today with the source
named, [V-doc] taken from an Okiri doc, [V-att] attested in a named corpus, [I] the writer's own
knowledge, not verified. No native speaker has checked this file; [I] claims should be reviewed
before they are treated as settled. Target-language material is limited to labels, morphemes,
function words and single forms; there are no invented example sentences.

**Item kinds.** Teach-and-prove fields name items descriptively; a production prompt renders them
with the app's item kinds only: `multipleChoice`, `fillBlank`, `trueFalse`, `translation`,
`arrange`, `match`, `speaking`, `converse` [V-doc: `ios/Okiri/Models/FSRS.swift`,
`LessonQuestion.swift`]. Mapping: sorting, labelling, matching and "match the variant" → `match`;
tiles, bracket tiles and ordering → `arrange`; choose-the-form, mark-the-stress (options are the
syllables), picture prompts, emoji-to-word, perspective pictures, map-following listening and
listening discrimination → `multipleChoice` (with image or audio); typed fill-blank → `fillBlank`;
transform → `fillBlank` or `translation`; Say-it → `speaking`; scene target → `converse`.

**Pronunciation proof.** Until phoneme scoring exists (owner decision D8), mastery of a
pronunciation concept is proved by a scored listening-discrimination item; Say-it gives feedback
only, except where `phonology/de.md` says the error yields a different word in isolation
[V-doc: `phonology/de.md` Scoring fields; review resolution 2026-12-09].

## A1

### `noun-gender-der-die-das`
- **Form:** Three genders, shown by the article: masculine *der*, feminine *die*, neuter *das*. Gender is lexical and is learnt with each noun as a unit (article + noun + plural). Reliable suffix cues: *-ung*, *-heit*, *-keit*, *-schaft*, *-ion*, *-tät* are feminine; the diminutives *-chen* and *-lein* are always neuter (*das Mädchen*); nouns from infinitives are neuter (*das Essen*). Weaker tendencies (most *-e* nouns feminine, days, months and seasons masculine) are cues, not rules.
- **Use:** Gender drives everything that agrees with the noun: articles, adjective endings, the pronouns *er*, *sie*, *es* and relative pronouns. Grammatical gender of things is not natural sex; *das Mädchen* is neuter although it refers to a girl.
- **Pitfalls:** Learning nouns without their article, then guessing later. es, pt-BR, fr and hi speakers carry their own two-way gender across (sun and moon have opposite genders in German and Spanish); they also have no neuter. en and zh-Hans speakers have no grammatical gender at all and tend to default to *die* or *der* for everything. Over-applying the *-e* = feminine tendency (*der Name*, *das Auge*).
- **Teach and prove:** Colour-coded article with every new noun; choose-the-article items, sorting by suffix cue, then typed fill-blank of the article. One productive use = a correct definite or indefinite article typed or said for a noun in a free or scene answer (not in a pure choose item).
- **Sources:** PD grammar inventory A1, noun gender [I]; DG, chapter on the noun, gender assignment [I]; contrast notes in `docs/curriculum/de.md` §5 (en, es, hi, pt-BR, fr) [V-doc].

### `noun-capitalisation`
- **Form:** Every noun is written with a capital letter, as are nominalised words of any class (*das Essen*, *das Gute*, *beim Laufen*) and the formal *Sie* with its forms *Ihnen*, *Ihr*. Adjectives from place names in *-er* are capitalised (*Berliner*); adjectives of nationality are not (*deutsch*), but language names used as nouns are (*Deutsch*).
- **Use:** A spelling rule with a reading benefit: capitals mark the nouns, which helps a reader find the heads of phrases and the subject and object.
- **Pitfalls:** Lower-case nouns from en, es, pt-BR, fr writers; over-capitalising adjectives of nationality and days used as adverbs (*montags* is lower-case) by en writers, who capitalise these in English. zh-Hans and hi writers have no case distinction in their scripts and may ignore capitals in typing. Confusing the polite *Sie* with *sie* (she, they) when reading.
- **Teach and prove:** Spot-the-nouns reading items; typed answers graded for capitals with a separate, gentle feedback line. One productive use = a typed answer with all nouns correctly capitalised.
- **Sources:** Rat für deutsche Rechtschreibung, *Amtliches Regelwerk* 2024 (current version, binding since 1 July 2024, confirmed at rechtschreibrat.com/regeln-und-woerterverzeichnis, 9 December 2026), section on Groß- und Kleinschreibung [V for the version; rule content I]; PD A1 orthography [I].

### `articles-nominative`
- **Form:** Definite: *der*, *die*, *das*, plural *die*. Indefinite: *ein* (masculine and neuter), *eine* (feminine); no plural indefinite article (bare plural). Negative article *kein*, *keine* follows the *ein* pattern (see `kein-vs-nicht`).
- **Use:** Definite for known or unique things, indefinite for a first mention; bare plurals and mass nouns for indefinite quantities. Jobs, nationalities and religions after *sein* take no article (`jobs-vocab`).
- **Pitfalls:** *ein* for a feminine noun or *eine* for a neuter one. Adding a plural indefinite article modelled on es/pt-BR/fr *unos*, *uns*, *des*. zh-Hans speakers drop articles altogether; hi speakers (no articles in Hindi) too. en speakers say *ein* before a job after *sein*.
- **Teach and prove:** Choose-the-form, typed fill-blank of the article from a picture prompt, Say-it of article + noun. One productive use = a correct nominative article in a typed or spoken answer.
- **Sources:** PD grammar inventory A1, Artikelwörter [I]; HB, article chapter [I]; `docs/curriculum/de.md` §5 zh-Hans notes [V-doc].

### `personal-pronouns-nominative`
- **Form:** *ich*, *du*, *er*, *sie*, *es*, *wir*, *ihr*, *sie* (they), *Sie* (formal, singular and plural). *er* replaces any masculine noun, *sie* any feminine one, *es* any neuter one, persons or things.
- **Use:** The subject is always expressed: German is not a pro-drop language. A dummy *es* fills the subject slot in weather and existential expressions (`es-gibt-existential`, `weather-vocab`).
- **Pitfalls:** es and pt-BR speakers drop the subject pronoun. en speakers use *es* for every thing instead of *er* or *sie* according to gender. Confusing *sie* (she), *sie* (they) and *Sie* (you): the verb ending and capital are the cues. hi and zh-Hans speakers may mis-map their single third-person pronoun.
- **Teach and prove:** Replace-the-noun transform items (noun to pronoun by gender), choose-the-pronoun. One productive use = a correct pronoun replacing a noun of the right gender in a typed answer.
- **Sources:** PD grammar inventory A1, Personalpronomen [I]; `docs/curriculum/de.md` §5 (en, es, pt-BR) [V-doc].

### `present-regular-verbs`
- **Form:** Stem + endings *-e*, *-st*, *-t*, *-en*, *-t*, *-en* (ich, du, er/sie/es, wir, ihr, sie/Sie). Stems in *-t*, *-d* (and some in consonant + *m*/*n*) insert *-e-*: *arbeitest*, *arbeitet*, *öffnet*. Stems in *-s*, *-ß*, *-z*, *-x* take just *-t* in the du form: *heißt*, *tanzt*. Verbs in *-eln*, *-ern* have *-n* in wir/sie forms (*sammeln*, *wandern*).
- **Use:** One present tense covers habitual, ongoing (English progressive) and near-future meanings, and with *seit* states that began in the past and continue (`time-prepositions-seit-vor-ab`).
- **Pitfalls:** zh-Hans speakers (no verb inflection) leave the infinitive or one form for all persons. en speakers try to build a progressive. Forgetting the *-e-* insertion (*arbeitst*). Using the *-en* ending with *ihr* instead of *-t*.
- **Teach and prove:** Conjugation tables shown once, then typed fill-blank of the verb in context, choose-the-ending, Say-it. One productive use = a correctly inflected present-tense regular verb agreeing with its subject in a free answer.
- **Sources:** PD grammar inventory A1, Präsens [I]; DG, verb conjugation [I]; `docs/curriculum/de.md` §5 (en, zh-Hans) [V-doc].

### `sein-and-haben`
- **Form:** *sein*: *bin*, *bist*, *ist*, *sind*, *seid*, *sind*. *haben*: *habe*, *hast*, *hat*, *haben*, *habt*, *haben*.
- **Use:** *sein* for identity, origin, job, age (*sein* + number + *Jahre alt*), states and adjectives. *haben* for possession, family members, and bodily states expressed by nouns: *Hunger*, *Durst*, *Zeit*, *Angst*. Both are also Perfekt auxiliaries later (`perfekt-haben-sein`).
- **Pitfalls:** es, pt-BR and fr speakers use *haben* for age (from *tener*, *ter*, *avoir*). es speakers look for a *ser*/*estar* split; both are *sein*. en speakers say *sein* + adjective for hunger and thirst (*hungrig sein* exists but *Hunger haben* is the normal form). Confusing *hast* and *hat*.
- **Teach and prove:** Choose-the-form, typed fill-blank, Say-it introductions. One productive use = a correct form of *sein* or *haben* chosen and inflected for the meaning (age, job, possession, hunger) in a free answer.
- **Sources:** PD grammar inventory A1 [I]; `docs/curriculum/de.md` §5 (es) [V-doc]; the *Hunger haben* pattern [I].

### `present-stem-vowel-change`
- **Form:** Many strong verbs change the stem vowel in the du and er/sie/es forms only: *e* > *i* (*geben* > *gibt*, *sprechen* > *spricht*, *essen* > *isst*, *nehmen* > *nimmt*), *e* > *ie* (*sehen* > *sieht*, *lesen* > *liest*), *a* > *ä* (*fahren* > *fährt*, *schlafen* > *schläft*), *au* > *äu* (*laufen* > *läuft*). Irregular: *wissen* (*weiß*, *weißt*, *weiß*), *werden* (*wirst*, *wird*).
- **Use:** Purely formal: the meaning is unchanged. The changing verbs are high frequency, so learners meet them from the first lessons.
- **Pitfalls:** Regularising (*fahrt*, *gebt* for the third person singular) is the commonest error for all native languages; applying the change to *ich* or the plural (*ich gibe*). *wissen* singular forms confused with the regular pattern.
- **Teach and prove:** Verb cards mark the change (e > i); typed fill-blank in du and er/sie/es contexts, choose-the-form. One productive use = a correct changed form in the du or third-person singular in a free answer.
- **Sources:** PD grammar inventory A1, starke Verben im Präsens [I]; DG, strong verbs [I].

### `verb-second-word-order`
- **Form:** In a main statement the finite verb is the second constituent (not the second word). Position 1 (Vorfeld) holds exactly one constituent: subject, time phrase, object or a whole subordinate clause; if it is not the subject, the subject follows the verb. *und*, *aber*, *oder*, *denn*, *sondern* stand before position 1 and do not count (`coordinating-conjunctions`).
- **Use:** Position 1 carries the topic or a contrast; fronting a time or place expression is very common and neutral. Other verb parts (participles, infinitives, separable prefixes) go to the end, forming the verb bracket.
- **Pitfalls:** The most persistent error for en speakers: adverb + subject + verb, copying English order. es, pt-BR, fr speakers also put the subject before the verb after a fronted adverb. hi speakers (verb-final language) may put the finite verb at the end of a main clause. zh-Hans speakers keep subject-first order. Counting words instead of constituents.
- **Teach and prove:** Sentence-building from tiles where the first tile is a time word; transform items (move the time phrase to the front); choose the correct order. One productive use = a typed or spoken main clause with a non-subject in position 1 and correct verb-subject inversion.
- **Sources:** DG, topological field model (Vorfeld, linke Satzklammer) [I]; PD A1 sentence structure [I]; `docs/curriculum/de.md` §5 (en, hi) [V-doc].

### `questions-w-and-verb-first`
- **Form:** W-questions: W-word in position 1, finite verb second: *wer*, *was*, *wo*, *woher*, *wohin*, *wann*, *wie*, *wie viel* (also *wie viele* before plurals), *warum*. Yes/no questions: finite verb first, then subject. No auxiliary like English *do*.
- **Use:** *wo* asks location, *woher* origin, *wohin* direction (prepares `two-way-prepositions`). Statement order with a rising tone is also used in speech for checking (`question-intonation`).
- **Pitfalls:** en speakers insert a form of *tun* as an auxiliary or keep subject-verb order after the W-word. zh-Hans speakers leave the W-word in place and add no inversion (Mandarin keeps question words in situ). es/pt-BR/fr speakers confuse *wo* and *wohin*. Look-alike traps: *wer* (who) vs English *where*, *wo* (where) vs Portuguese/Spanish nothing, *was* (what) vs English *was*.
- **Teach and prove:** Choose-the-W-word for an answer shown, build-the-question from tiles, Say-it. One productive use = a correctly formed W- or yes/no question in a scene or interaction item.
- **Sources:** PD grammar inventory A1, Fragesätze [I]; `docs/curriculum/de.md` §5 (zh-Hans) [V-doc].

### `kein-vs-nicht`
- **Form:** *kein* negates a noun that would otherwise have *ein* or no article; it takes *ein*-type endings (*kein*, *keine*, *keinen*). *nicht* negates everything else: verbs, adjectives, nouns with a definite or possessive article, names, adverbs. Basic positions of *nicht*: at the end of a simple clause, before a predicate adjective or noun, before a separable prefix, participle or infinitive, before prepositional phrases of place.
- **Use:** Default negation of statements. *nicht* before a specific constituent gives contrastive negation, often with *sondern* (`sondern-vs-aber`).
- **Pitfalls:** *nicht ein* where *kein* is required: es, pt-BR, fr, en speakers (from *no*, *não*, *ne pas*, *not a*). Putting *nicht* directly after the subject or before the finite verb (en, es, fr, pt-BR), or a double negation copied from es/pt-BR/fr. Forgetting the accusative *keinen*.
- **Teach and prove:** Choose kein/nicht, transform affirmative to negative, typed fill-blank. One productive use = a correct choice and form of *kein* or *nicht* in a free negative answer.
- **Sources:** PD grammar inventory A1, Negation [I]; HB, negation [I].

### `ja-nein-doch`
- **Form:** Three answer words: *ja*, *nein*, and *doch*, which answers "yes" to a negative question or contradicts a negative statement.
- **Use:** *doch* is obligatory where English uses a stressed "yes, I do": after a question containing *nicht* or *kein*, *ja* sounds wrong or confusing and *doch* asserts the positive.
- **Pitfalls:** en, es, pt-BR, hi, zh-Hans speakers answer *ja* to a negative question. zh-Hans (and many hi) speakers use agreement logic: they answer *ja* ("right, I am not") to confirm a negative question, where German says *nein* (confirming) or *doch* (contradicting) [I]. fr speakers have *si*, a direct positive transfer.
- **Teach and prove:** Answer-the-question items with negative prompts (choose *ja*, *nein*, *doch*), Say-it in dialogue. One productive use = *doch* used correctly to contradict a negative prompt; a second proof item checks *nein* used correctly to confirm a negative question (the case where the zh-Hans and hi transfer error shows).
- **Sources:** PD A1 [I]; HW, answer particles [I]; fr *si* parallel [I].

### `nominative-accusative-case`
- **Form:** In the accusative only the masculine singular changes: *der* > *den*, *ein* > *einen*, *kein* > *keinen*; feminine, neuter and plural forms equal the nominative. Verbs such as *haben*, *brauchen*, *kaufen*, *möchte* take an accusative object; *sein* takes the nominative (predicate nominative).
- **Use:** Case, not word order, shows subject and object, so the object may come first (`verb-second-word-order`). The accusative also follows `accusative-prepositions` and some time expressions (*jeden Tag*).
- **Pitfalls:** zh-Hans speakers (no case) and en speakers (case only on pronouns) misread object-first sentences as subject-first; production error *einen* forgotten or extended to feminine/neuter (*einen Auto*). hi speakers know object marking from *ko*, but as a postposition. Accusative after *sein*.
- **Teach and prove:** Comprehension items with object-first order (who does what), choose-the-form, typed fill-blank. One productive use = a correct masculine accusative article in a free answer.
- **Sources:** PD grammar inventory A1, Akkusativ [I]; `docs/curriculum/de.md` §5 (en, zh-Hans, hi) [V-doc].

### `plural-patterns`
- **Form:** Main types: *-e* (often with umlaut in masculines: *Tag/Tage*, *Stuhl/Stühle*), *-er* always with umlaut where possible (*Kind/Kinder*, *Buch/Bücher*), *-(e)n* (most feminines: *Frau/Frauen*, *Lampe/Lampen*), *-s* (loans and words ending in a full vowel: *Auto/Autos*), no ending, sometimes umlaut only (*-er*, *-el*, *-en* masculines and neuters: *Lehrer*, *Vater/Väter*). Plural article *die* for all genders.
- **Use:** Plural is learnt with the noun. The dative plural adds *-n* unless the plural already ends in *-n* or *-s* (`dative-case`).
- **Pitfalls:** Over-using *-s* by en, es, pt-BR, fr speakers. zh-Hans speakers (no number marking on nouns) omit plural forms after numbers. Leaving out the umlaut. Feminine *-in* nouns double the n: *-innen*.
- **Teach and prove:** Each vocabulary card shows article + plural; choose-the-plural, typed plural fill-blank. One productive use = a correct plural form typed for a known noun in a free answer.
- **Sources:** PD grammar inventory A1, Pluralbildung [I]; DG, noun plural classes [I].

### `possessive-determiners-by-case`
- **Form:** *mein*, *dein*, *sein* (his, its), *ihr* (her), *unser*, *euer* (drops the *e*: *eure*), *ihr* (their), *Ihr* (formal). Endings as *ein*/*kein*: no ending in masculine and neuter nominative, *-e* in feminine and plural, *-en* in masculine accusative.
- **Use:** The stem shows the owner (*sein* for a masculine or neuter owner, *ihr* for a feminine or plural one); the ending shows the gender, number and case of the thing owned.
- **Pitfalls:** es, pt-BR, fr speakers choose by the owned noun or use one form for his/her (*su*, *seu*, *son*) and confuse *sein* and *ihr*. en speakers choose correctly by owner but forget the endings. *eure* is the usual form (*euere* accepted) and *unsere* is standard (*unsre* accepted): accept the variants in grading [I]; *Ihr* without a capital.
- **Teach and prove:** Family-tree items choosing *sein*/*ihr*, typed fill-blank with endings. One productive use = a correct stem and ending in a free description.
- **Sources:** PD grammar inventory A1, Possessivartikel [I]; `docs/curriculum/de.md` §5 [V-doc].

### `separable-verbs`
- **Form:** Stressed prefixes such as *an-*, *auf-*, *aus-*, *ein-*, *mit-*, *zu-*, *ab-*, *vor-*, *zurück-*, *fern-* separate in main clauses in the present and simple past: the prefix goes to the end of the clause (right bracket). The infinitive is written as one word (*anrufen*, *einkaufen*). In verb-final clauses and with modals the verb stays whole.
- **Use:** Very frequent in daily-routine verbs (*aufstehen*, *einkaufen*, *fernsehen*, *anrufen*). The prefix often changes the meaning entirely (`separable-prefix-meanings`).
- **Pitfalls:** All native languages: leaving the prefix attached or placing it right after the verb (en speakers by analogy with phrasal verbs; es, pt-BR, fr, zh-Hans, hi have no model). Missing the prefix at the end when listening and misreading the verb.
- **Teach and prove:** Highlight the bracket visually; build-the-sentence from tiles, transform infinitive to finite sentence, listening items that ask for the full verb. One productive use = a main clause with the prefix correctly at the end.
- **Sources:** PD grammar inventory A1, trennbare Verben [I]; DG, verb bracket [I].

### `modal-verb-final-infinitive`
- **Form:** *können* (*kann*), *müssen* (*muss*), *wollen* (*will*) change the vowel in the singular; *möchte* (*möchtest*, *möchte*) keeps its vowel (it is itself a Konjunktiv II form of *mögen*, see `gern-and-moegen`); all four have no ending in ich and er/sie/es. The infinitive goes to the end of the clause without *zu*.
- **Use:** Ability and possibility (*können*), necessity (*müssen*), will and intention (*wollen*), polite wish (*möchte*, the normal choice in shops). A modal may stand alone when the verb is obvious.
- **Pitfalls:** *er kannt*, *er musst* (adding *-t*) by all learners. en speakers put the infinitive right after the modal and use *zu*. Using *will* (want) as English *will* (future) by en speakers. *wollen* sounds blunt in requests where *möchte* is expected.
- **Teach and prove:** Bracket tiles, typed fill-blank of the modal and the final infinitive, Say-it in a shop scene. One productive use = a modal correctly inflected with the infinitive at the end.
- **Sources:** PD grammar inventory A1, Modalverben [I]; `docs/curriculum/de.md` §5 (en) [V-doc].

### `gern-and-moegen`
- **Form:** *gern* (also *gerne*) after the verb for liking an activity, *nicht gern* for disliking it; *mögen* (*mag*, *magst*, *mag*) with a noun object; *möchte* (originally a Konjunktiv II form of *mögen*) for wanting.
- **Use:** Liking doing something: verb + *gern*. Liking a thing, food or person: *mögen* + accusative. *möchte* is a polite want, not a liking.
- **Pitfalls:** en speakers translate "like" always with *mögen* plus an infinitive; es and pt-BR speakers look for a *gustar*-type verb (that is *gefallen*, A2 `dative-verbs`). Mixing up *mag* and *möchte*. Placing *gern* before the verb.
- **Teach and prove:** Picture prompts to choose *gern*/*mögen*/*möchte*, typed answers about likes. One productive use = a correct choice between *gern*, *mögen* and *möchte* in a free answer.
- **Sources:** PD A1 [I]; `docs/curriculum/de.md` §5 (es *gustar* note) [V-doc].

### `imperative-forms`
- **Form:** *Sie* imperative: infinitive + *Sie* (verb first). *ihr*: the ihr-form without the pronoun. *du*: the stem, optional *-e* in writing, no pronoun; *e* > *i*/*ie* verbs keep the change (*gib*, *lies*, *nimm*), *a* > *ä* verbs do not (*fahr*). *sein*: *sei*, *seid*, *seien Sie*. Separable prefix at the end.
- **Use:** Instructions, directions, recipes, signs (signs often use an infinitive instead). Softened with *bitte*, and at A2 with *mal* and *doch* (`softening-with-mal-and-doch`).
- **Pitfalls:** Keeping *du* in the du-imperative (en, es, pt-BR, fr carry subject-less forms correctly, but zh-Hans and hi learners often add the pronoun). Using *ä* in du-imperatives (*fähr*). Using *Sie* without the pronoun. A bare imperative to a stranger sounds rude without *bitte*.
- **Teach and prove:** Transform statement to imperative for each address form, choose-the-form, Say-it giving directions. One productive use = a correct imperative in the right address form in a scene.
- **Sources:** PD grammar inventory A1, Imperativ [I]; DG, imperative [I].

### `basic-prepositions-time-place`
- **Form:** Taught as chunks before the dative: *um* + clock time, *am* + day or date, *im* + month or season, *von ... bis*, *aus* + country or town of origin, *nach* + town or country without an article, *in* + country with an article (*in die Schweiz*, *in der Schweiz*), *zu* (*zum*, *zur*) for going to people and places, *nach Hause* vs *zu Hause*. Contractions *im*, *am*, *zum*, *zur* as units.
- **Use:** Arranging times, saying where one is from and going to. The case logic is explained later (`dative-prepositions`, `two-way-prepositions`).
- **Pitfalls:** es, pt-BR, fr speakers use one preposition for both "to" and "in" (*a*, *em*, *à*) and confuse *nach* and *in*. en speakers say *nach* for going to a building. Confusing *nach Hause* (direction) and *zu Hause* (location) in all groups.
- **Teach and prove:** Choose-the-chunk items with timetables and maps, typed fill-blank. One productive use = a correct time or place chunk in a free answer.
- **Sources:** PD A1 Präpositionen, as chunks [I] (placement to verify, `docs/curriculum/de.md` §6 item 2) [V-doc].

### `es-gibt-existential`
- **Form:** *es gibt* + accusative object, invariant for singular and plural (*es gibt einen*, *es gibt keine*); question *gibt es*. *es* stays even when something else is in position 1.
- **Use:** Existence or availability in a place or in general. Different from *da ist* / *da sind* for something concrete in view.
- **Pitfalls:** es and pt-BR speakers drop *es* (from *hay*, *tem*); fr speakers translate *il y a* literally. en speakers make the verb plural for plural objects (*es geben*) and use the nominative. Dropping *es* after inversion.
- **Teach and prove:** Picture of a room or town: typed fill-blank, choose nominative or accusative. One productive use = *es gibt* with a correct accusative object in a free description.
- **Sources:** PD A1 [I]; `docs/curriculum/de.md` §5 (es) [V-doc].

### `compound-nouns`
- **Form:** Compounds are written as one word. The last element (head) gives meaning class, gender and plural: *die Tür* + *das Haus* gives *die Haustür*. Linking elements: *-s-* (after *-ung*, *-heit*, *-keit*, *-tion*, *-tät* and others), *-n-*/*-en-*, *-e-*, *-er-*, or none.
- **Use:** Extremely productive; learners must decode compounds from right to left rather than learn each one. Frequency counting treats transparent compounds as known once parts are known (`docs/curriculum/de.md` §3).
- **Pitfalls:** Taking the gender of the first element (all native languages). es, pt-BR, fr speakers read left-to-right as in their *N de N* constructions and invert the meaning. en speakers write compounds as separate words. Adding or omitting the linking *-s-* by guess.
- **Teach and prove:** Split-the-compound and choose-the-article items; match compound to picture. Mostly receptive at A1; one productive use = the correct article for a compound whose head is known.
- **Sources:** DG, word formation, Komposition and Fugenelemente [I]; `docs/curriculum/de.md` §3 compound counting [V-doc].

### `coordinating-conjunctions`
- **Form:** *und*, *aber*, *oder* (and later *denn*, *sondern*) stand in position 0: they join main clauses without changing word order. Comma before *aber*; before *und*/*oder* joining two main clauses the comma is optional.
- **Use:** Linking two facts, contrasting, offering alternatives. Contrast with `verb-final-subordinate-clauses` (*weil*, *dass*) and `connector-adverbs-and-inversion` (*deshalb*), which change order.
- **Pitfalls:** Inverting subject and verb after *und* or *aber* (all learners who have just learnt V2). Omitting the repeated subject is allowed only if the subject is the same and nothing else is fronted; learners over-apply.
- **Teach and prove:** Join-two-sentences transform items, choose the correct order. One productive use = two main clauses correctly joined with *und*, *aber* or *oder*.
- **Sources:** PD A1 Konnektoren [I]; DG, coordination [I]; RdR 2024 comma rules [I].

### `perfekt-haben-sein`
- **Form:** Finite *haben* or *sein* in position 2 + past participle at the clause end. Regular participles *ge-* + stem + *-t* (*gemacht*, *gearbeitet*); frequent strong ones in *-en* often with vowel change (*gegessen*, *getrunken*, *gegangen*, *gefahren*, *geschlafen*, *gesehen*). *sein* with intransitive verbs of change of place or state (*gehen*, *fahren*, *kommen*, *fliegen*, *werden*) and with *sein* and *bleiben*.
- **Use:** The normal spoken past for completed events, and the usual past in informal writing and messages.
- **Pitfalls:** Wrong auxiliary: es, en, pt-BR, hi, zh-Hans speakers use *haben* for everything (one auxiliary in their languages, or none); fr speakers transfer the *être* list but use *sein* with reflexive verbs (German uses *haben*). pt-BR speakers read the Perfekt as repeated or ongoing (Portuguese *pretérito perfeito composto*). en speakers avoid it because it resembles the English present perfect, and overuse the Präteritum in speech. Participle placed next to the auxiliary.
- **Teach and prove:** Choose the auxiliary, typed participle, transform present to Perfekt, Say-it about the weekend. One productive use = a Perfekt clause with correct auxiliary, participle form and end position in a free answer.
- **Sources:** PD grammar inventory, Perfekt (late A1 placement to verify, `docs/curriculum/de.md` §6 items 1–2) [V-doc]; DG, Perfekt auxiliary selection [I]; `docs/curriculum/de.md` §5 (en, es, pt-BR, fr) [V-doc].

### `war-and-hatte`
- **Form:** Simple past of *sein*: *war*, *warst*, *war*, *waren*, *wart*, *waren*; of *haben*: *hatte*, *hattest*, *hatte*, *hatten*, *hattet*, *hatten*. No ending in ich and er/sie/es.
- **Use:** In northern and central speech *war* and *hatte* are preferred to *bin gewesen* and *habe gehabt*; in the south, Austria and Switzerland the Perfekt is common even for these, and both are accepted.
- **Pitfalls:** Adding *-t* in the third person singular (*er wart*). en speakers mix *war* with English *were*/*was* person patterns. Using the Perfekt of *sein* where *war* is idiomatic is not wrong, just marked in the north.
- **Teach and prove:** Typed fill-blank, choose-the-form, Say-it about yesterday. One productive use = a correct *war* or *hatte* form in a free answer about the past.
- **Sources:** PD A1 [I]; regional preference, `docs/curriculum/de.md` header (Variety) and `praeteritum-modals-and-spoken-past` [V-doc].

### `everyday-vocab`
- **Form:** The core of the Goethe-Institut *Start Deutsch 1* word list (about 650 entries, roughly half for active use), top of the frequency band: people, objects, time words, function words. Each noun with article and plural. Band: bands 1–2 (ranks 1–1,000), only lemmas also in the Goethe Start Deutsch 1 or A2 list, rank-ordered inside that set; crime and violence words held back below B1 [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** All A1 situations: introductions, shopping, home, travel basics.
- **Pitfalls:** Learning nouns without articles. False friends start here: *also* (so, therefore), *bekommen* (to receive), *Gift* (poison), *Handy* (mobile phone), *Chef* (boss) — en speakers above all. es, pt-BR, fr and hi speakers carry their own gender across to cognates.
- **Teach and prove:** Picture-word matching, typed recall with article, Say-it. One productive use = a word recalled with its correct article in typing or speech.
- **Sources:** Goethe-Institut, *Start Deutsch 1: Wortliste*, size as verified in `docs/curriculum/de.md` §3 [V-doc]; false-friend list from `docs/curriculum/de.md` §5 [V-doc].

### `numbers-time`
- **Form:** 0–1,000,000; units before tens in 21–99 (*einundzwanzig*), written as one word; *eins* vs *ein*; *zwo* for *zwei* on the phone; *-zehn*, *-zig*, irregular *sechzehn*, *siebzehn*, *dreißig*. Prices: *Euro* and *Cent*, Swiss *Franken* and *Rappen*. Clock: 24-hour official time, informal *halb* (*halb drei* = 2:30), *Viertel vor*, *Viertel nach*, *vor*/*nach*. Ordinals in dates: *-te* to 19 with *erste*, *dritte*, *siebte* (also *siebente*) and *achte* (not *achtte*) as the exceptions, *-ste* from 20 [I]; after *am*/*im* in dates the ordinal takes *-en* (*am dritten*), learnt as a chunk. Decimal comma. Band: hand-pinned closed set, taught whatever its rank [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** Prices, phone numbers, timetables, appointments, dates of birth on forms.
- **Pitfalls:** All groups reverse the order of units and tens when hearing or writing numbers. en, es, pt-BR, fr, hi speakers read *halb drei* as 3:30 (by analogy with *half three* or *tres y media*). Decimal point vs comma. *Viertel drei* and *dreiviertel drei* (regional, east and south) only for recognition [I]. The ordinal ending after *am* in dates (*am dritten*) left as *-e* by all learners.
- **Teach and prove:** Listen-and-type numbers, clock-reading choose items, Say-it prices. One productive use = a number, price or time correctly typed from audio or said.
- **Sources:** PD A1 Zahlen und Uhrzeit [I]; regional clock forms [I].

### `family-vocab`
- **Form:** *Mutter*, *Vater*, *Eltern* (plural only), *Kind*, *Sohn*, *Tochter*, *Bruder*, *Schwester*, *Geschwister*, *Großeltern*, *Oma*, *Opa*, *Mann*, *Frau* (also husband, wife), *ledig*, *verheiratet*, *geschieden*; high frequency, *Start Deutsch 1* core. Band: topic list, rank-ordered inside the topic; words above rank 3,000 allowed (survival exception) [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** Introductions, forms (*Familienstand*), describing one's family with possessives.
- **Pitfalls:** *Mann*/*Frau* meaning husband/wife confuses en speakers; *Geschwister* has no exact equivalent in en. *Eltern* has no singular; *Verwandte* for relatives (not *Eltern*: es *parientes*, pt *parentes*, fr *parents* are false friends for es, pt-BR and fr speakers).
- **Teach and prove:** Family-tree items, typed recall with articles, Say-it. One productive use = a family word with correct article or possessive in a free answer.
- **Sources:** Goethe-Institut *Start Deutsch 1* topic list as cited in `docs/curriculum/de.md` §3 [V-doc]; false-friend note [I].

### `food-drink-vocab`
- **Form:** Foods, drinks, meals (*Frühstück*, *Mittagessen*, *Abendessen*), menu words, packaging basics; Austrian and Swiss names recognised (e.g. *Erdäpfel*, *Paradeiser*, *Semmel*, *Marille* in Austria). A1 core, high frequency. Band: topic list, rank-ordered inside the topic; words above rank 3,000 allowed (survival exception) [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** Menus, ordering, shopping lists.
- **Pitfalls:** Gender traps: *die Butter*, *der Käse*, *das Brot*, *die Milch* differ from es/pt-BR/fr genders. *Getränk* is neuter. Uncountables (*Obst*, *Gemüse*) are singular.
- **Teach and prove:** Menu reading, picture match, typed order with *möchte*. One productive use = a food or drink noun with the correct article in an order.
- **Sources:** *Start Deutsch 1* [V-doc via `docs/curriculum/de.md` §3]; Austrian words, VWB [I].

### `home-vocab`
- **Form:** Rooms (*Küche*, *Bad*, *Schlafzimmer*, *Wohnzimmer*), furniture (*Tisch*, *Stuhl*, *Bett*, *Schrank*, *Sofa*), household objects; many compounds with *-zimmer*. A1 core. Band: topic list, rank-ordered inside the topic; words above rank 3,000 allowed (survival exception) [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** Describing a flat, *es gibt*, saying where things are.
- **Pitfalls:** Compound gender from the head: all *-zimmer* compounds are neuter. *Wohnung* (flat) vs *Haus*; *Stock*/*Etage* counting (the *erster Stock* is the floor above the ground floor), confusing for en (American) and hi speakers.
- **Teach and prove:** Floor-plan labelling, typed fill-blank with *es gibt*. One productive use = a home noun with correct article in a free description.
- **Sources:** *Start Deutsch 1* [V-doc via `docs/curriculum/de.md` §3]; floor counting [I].

### `colors-vocab`
- **Form:** *rot*, *blau*, *grün*, *gelb*, *schwarz*, *weiß*, *grau*, *braun*, *orange*, *rosa*, *lila*, *hell-*, *dunkel-*. At A1 only after *sein* (no endings). Band: hand-pinned closed set, taught whatever its rank [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** Describing clothes and objects; attributive colour adjectives with endings come at A2.
- **Pitfalls:** Adding endings after *sein* (es, pt-BR, fr speakers who mark agreement). *rosa* and *lila* stay uninflected in the standard (inflected forms are colloquial). *blau* also means drunk in colloquial speech [I].
- **Teach and prove:** Colour picture match, typed answer after *sein*. One productive use = a colour adjective used correctly after *sein*.
- **Sources:** *Start Deutsch 1* [V-doc via `docs/curriculum/de.md` §3]; *rosa*/*lila* inflection, DG [I].

### `body-vocab`
- **Form:** *Kopf*, *Auge* (pl. *Augen*), *Ohr*, *Nase*, *Mund*, *Zahn* (*Zähne*), *Hals*, *Arm*, *Hand* (*Hände*), *Bauch*, *Rücken*, *Bein*, *Fuß* (*Füße*), *Haar*; A1/A2 core. Band: topic list, rank-ordered inside the topic; words above rank 3,000 allowed (survival exception) [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** Describing people, and health at A2 (`health-vocab`, pains with *-schmerzen* compounds).
- **Pitfalls:** Gender traps (*das Auge*, *die Hand*, *der Fuß*). Plurals with umlaut. Body parts with a dative possessor rather than a possessive determiner come at A2/B1 (`dative-reflexives`); en speakers overuse possessives.
- **Teach and prove:** Picture labelling with article and plural. One productive use = a body noun with correct article or plural.
- **Sources:** *Start Deutsch 1* [V-doc via `docs/curriculum/de.md` §3]; dative possessor, HB [I].

### `clothing-vocab`
- **Form:** *Hose* (singular in German), *Hemd*, *Jacke*, *Mantel*, *Kleid*, *Rock*, *Pullover*, *T-Shirt*, *Schuhe*, *Größe*; A1 core. Band: topic list, rank-ordered inside the topic; words above rank 3,000 allowed (survival exception) [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** Shopping for clothes: sizes, colours, prices.
- **Pitfalls:** *die Hose* and *die Brille* are singular where en has plurals (*trousers*, *glasses*). en speakers misread *Rock* and *Mantel*. Gender of loans (*das T-Shirt*, *der Pullover*).
- **Teach and prove:** Shop scene with choose and typed items. One productive use = a clothing noun with correct article and number in a shop request.
- **Sources:** *Start Deutsch 1* [V-doc via `docs/curriculum/de.md` §3]; singular *Hose* [I].

### `weather-vocab`
- **Form:** *Sonne*, *Regen*, *Schnee*, *Wind*, *Wolke*, *Grad*; adjectives *sonnig*, *warm*, *kalt*, *heiß*; impersonal *es* with weather verbs (*es regnet*, *es schneit*); temperature with *Grad* (singular after numbers). Band: topic list, rank-ordered inside the topic; words above rank 3,000 allowed (survival exception) [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** Small talk, weather reports, planning.
- **Pitfalls:** es, pt-BR, hi speakers drop *es* (*regnet*). feeling cold is dative *mir* + *kalt* with *sein* (A2, `dative-verbs`); nominative *ich* + *kalt* + *sein*, transferred from en, es and pt-BR, describes a person's character or body temperature, not the feeling. *Grad* pluralised.
- **Teach and prove:** Weather-map items, typed short answers. One productive use = a weather statement with impersonal *es* or a correct adjective.
- **Sources:** PD A1 [I]; *Start Deutsch 1* [V-doc via `docs/curriculum/de.md` §3].

### `places-town-vocab`
- **Form:** *Bahnhof*, *Haltestelle*, *Bank*, *Post*, *Apotheke*, *Supermarkt*, *Bäckerei*, *Kiosk*, *Rathaus*, *Krankenhaus*, *Kino*, *Schule*; sign words (*Eingang*, *Ausgang*, *geöffnet*, *geschlossen*). A1 core. Band: topic list, rank-ordered inside the topic; words above rank 3,000 allowed (survival exception) [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** Reading signs, asking the way, saying where one goes (*zum*, *zur*).
- **Pitfalls:** *Bank* (bank or bench), *Kiosk* (small shop); *Apotheke* (pharmacy) vs *Drogerie* (toiletries). Gender drives *zum*/*zur* choice. fr *librairie* type false friends: *Bibliothek* is library, *Buchhandlung* bookshop.
- **Teach and prove:** Sign recognition, map items, typed *zum*/*zur* + place. One productive use = a place noun with correct article or contraction.
- **Sources:** *Start Deutsch 1* [V-doc via `docs/curriculum/de.md` §3]; false friends [I].

### `directions-vocab`
- **Form:** *links*, *rechts*, *geradeaus*, *hier*, *da*, *dort*, *nah*, *weit*, *die erste/zweite Straße*, *über die Kreuzung*, *an der Ampel* (chunks); imperative verbs *gehen*, *fahren*, *abbiegen*. Band: hand-pinned closed set, taught whatever its rank [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** Asking for and giving the way (`imperative-forms`).
- **Pitfalls:** *rechts*/*links* confusion in listening; the separable *abbiegen* prefix at the end. Ordinal *erste* endings mis-formed.
- **Teach and prove:** Map-following listening items, Say-it giving directions. One productive use = a direction given with a correct imperative and direction word.
- **Sources:** PD A1 [I].

### `jobs-vocab`
- **Form:** Job titles with masculine base and feminine *-in* (plural *-innen*), sometimes with umlaut (*Arzt*/*Ärztin*); *Lehrer*/*Lehrerin*, *Verkäufer*/*Verkäuferin*, *Student*/*Studentin*; *Kaufmann*/*Kauffrau*. No article after *sein* or *werden* with a job. Band: topic list, rank-ordered inside the topic; words above rank 3,000 allowed (survival exception) [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** Introductions and forms. Gender-inclusive forms are treated later (`gender-inclusive-forms`).
- **Pitfalls:** en speakers use only the masculine for women, and insert *ein* after *sein*. es, pt-BR, fr speakers insert an article less often (they also omit it) but mis-form the feminine. Forgetting umlaut in *Ärztin*.
- **Teach and prove:** Choose masculine or feminine form, typed introduction. One productive use = a job title in the correct gender with no article after *sein*.
- **Sources:** PD A1 [I]; feminine *-in* formation, DG word formation [I].

### `days-months-seasons`
- **Form:** *Montag* … *Sonntag* (all masculine), months (masculine), seasons (masculine); with *am* (days, parts of the day) and *im* (months, seasons); *in der Nacht*. Adverbs *montags*, *morgens* (lower case). Austrian *Jänner* for *Januar* recognised. Band: hand-pinned closed set, taught whatever its rank [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** Appointments, schedules, dates.
- **Pitfalls:** Wrong preposition (*in Montag*: es, pt-BR, fr; *on* > *an* without contraction for en). Capitalising *montags* (en writers). *Samstag* vs northern *Sonnabend* (recognition).
- **Teach and prove:** Calendar items, typed fill-blank with *am*/*im*. One productive use = a day, month or season with the right preposition.
- **Sources:** PD A1 [I]; *Jänner* per `docs/curriculum/de.md` Variety [V-doc].

### `common-adjectives`
- **Form:** Frequent adjectives in A1 lists: *gut*, *schlecht*, *groß*, *klein*, *neu*, *alt*, *jung*, *teuer*, *billig*, *schön*, *lang*, *kurz*, *richtig*, *falsch*. Only predicative (after *sein*) at A1, so no endings. Band: bands 1–2 (ranks 1–1,000), only lemmas also in the Goethe Start Deutsch 1 or A2 list, rank-ordered inside that set; crime and violence words held back below B1 [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** Describing people, things, prices.
- **Pitfalls:** Adding agreement endings after *sein* (es, pt-BR, fr, hi speakers). *billig* means cheap, can sound low-quality; *günstig* is neutral [I].
- **Teach and prove:** Opposite pairs, typed descriptions after *sein*. One productive use = a predicative adjective without an ending, chosen for the meaning.
- **Sources:** *Start Deutsch 1* [V-doc via `docs/curriculum/de.md` §3]; PD A1 [I].

### `common-verbs`
- **Form:** The most frequent verbs (*sein*, *haben*, *werden*, *gehen*, *kommen*, *machen*, *sagen*, *geben*, *sehen*, *wissen*, *nehmen*, *essen*, *trinken*, *fahren*, *wohnen*, *arbeiten*, *kaufen* and separable *anrufen*, *einkaufen*, *aufstehen*); cards mark stem change and separability. Band: bands 1–2 (ranks 1–1,000), only lemmas also in the Goethe Start Deutsch 1 or A2 list, rank-ordered inside that set; crime and violence words held back below B1 [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** All A1 situations.
- **Pitfalls:** *gehen* (on foot) vs *fahren* (by vehicle) for en, es, pt-BR, fr speakers (`confusable-verbs`); *wohnen* vs *leben*. Missing the stem change.
- **Teach and prove:** Typed conjugation in context, picture-verb match. One productive use = a common verb correctly inflected in a free answer.
- **Sources:** *Start Deutsch 1* [V-doc via `docs/curriculum/de.md` §3]; frequency ranks to be taken from the frequency plan (file 4) [I].

### `vowel-length`
- **Form:** Long tense vs short lax vowels: *a*, *e*, *i*, *o*, *u*, *ä*, *ö*, *ü*. Spelling cues: double consonant (*Bett*) or *ck*/*tz* after a short vowel; *h* (*Sohn*), *ie* (*Miete*), doubled vowel (*Meer*, *Boot*) after a long one; a single consonant before another vowel usually means long. Minimal pairs: *Staat*/*Stadt*, *Miete*/*Mitte*, *Ofen*/*offen*.
- **Use:** Length distinguishes words, so it matters for intelligibility.
- **Pitfalls:** es, pt-BR, fr, zh-Hans speakers have no phonemic length and produce all vowels at one length; en speakers have length tied to quality and diphthongise long *e* and *o*. hi has vowel length (positive transfer).
- **Teach and prove:** Minimal-pair listening, sort-by-length, Say-it as feedback. Mastery = a scored listening-discrimination item (which word did you hear); a scored Say-it counts only for minimal pairs that yield a different word in isolation (*Miete*/*Mitte*), per `phonology/de.md` Scoring.
- **Sources:** DA pronunciation dictionaries [I]; `docs/curriculum/de.md` §4 and §5 [V-doc]. Full notes in the phonology file.

### `umlauts`
- **Form:** *ü* (long, short), *ö* (long, short) and *ä*; umlaut alternation in plurals (*Buch*/*Bücher*) and present stem changes (*fährt*); substitute spellings *ue*, *oe*, *ae* when umlauts are unavailable.
- **Use:** Umlaut distinguishes words (*schon*/*schön*, *Mutter*/*Mütter*) and marks grammar (plural, Konjunktiv II: *hatte*/*hätte*).
- **Pitfalls:** es, pt-BR, hi, en speakers replace *ü* with *u* or *i* and *ö* with *o* or *e*. zh-Hans speakers know *ü* from pinyin, but not *ö*. fr speakers have both (positive). Typing without umlauts loses meaning.
- **Teach and prove:** Minimal-pair listening, Say-it as feedback, typed answers accepting *ue* substitutes. Mastery = a scored listening-discrimination item; a scored Say-it counts only where the error yields another word in isolation (*schon*/*schön*), per `phonology/de.md` Scoring.
- **Sources:** DA [I]; `docs/curriculum/de.md` §4–§5 [V-doc].

### `ich-and-ach-sounds`
- **Form:** *ch* is palatal after front vowels, after *l*, *n*, *r* and in *-chen* (*ich*, *Milch*, *Mädchen*); velar/uvular after *a*, *o*, *u*, *au* (*ach*, *Buch*, *auch*). Final *-ig*: palatal in the northern standard, voiceless [ɡ̊] (k-like) in the south (both accepted). Only the suffix *-ig* takes the palatal: final *g* elsewhere is *k* (*Tag*), and the northern and central fricative for it is regional, recognised but not taught [V, secondary: WP "Standard German phonology", read 2026-12-09]. Initial *ch* in loans varies (*Chef* with *sch*, *Chor* with *k*).
- **Use:** Phonetic; errors rarely change meaning but strongly mark an accent.
- **Pitfalls:** en and fr speakers use *k* or *sch* for both. es speakers have the *ach* sound (*j*) but substitute it for *ich* too. zh-Hans: pinyin *x* and *h* are close (positive). hi: the *ach* sound from Urdu-origin words helps.
- **Teach and prove:** Sort words by sound, Say-it as feedback. Mastery = a scored listening-discrimination item; transcript matching cannot see the wrong allophone, so a scored Say-it counts only for *Kirche*/*Kirsche* type pairs in isolation (`phonology/de.md` Scoring).
- **Sources:** DA [I]; `docs/curriculum/de.md` §4–§5 [V-doc].

### `final-devoicing`
- **Form:** *b*, *d*, *g*, *s*, *v* are pronounced voiceless at the end of a word or syllable: *Hund* with *t*, *Tag* with *k*, *gelb* with *p*; voicing returns before a vowel (*Hunde*, *Tage*). Spelling keeps the voiced letter.
- **Use:** Automatic; affects singular/plural pairs and compounds.
- **Pitfalls:** en and fr speakers voice final consonants. pt-BR and zh-Hans speakers add a vowel after the final consonant. Spelling errors in the reverse direction (writing *t* for *d*).
- **Teach and prove:** Listen to singular/plural pairs, Say-it as feedback. Mastery = a scored listening item (which ending did you hear, or devoiced vs voiced); final devoicing is invisible to transcript matching (`phonology/de.md` Scoring), so Say-it is not scored until D8.
- **Sources:** DA [I]; `docs/curriculum/de.md` §4–§5 [V-doc].

### `uvular-and-vocalised-r`
- **Form:** Before a vowel: uvular fricative or approximant (alveolar trill or tap accepted). After vowels in the syllable coda and in the ending *-er*: vocalised to an open central vowel (*Vater*, *wir*, *Uhr*).
- **Use:** Vocalised *-er* vs *-e* carries grammatical information (*diese*/*dieser*), see `schwa-and-reduced-endings`.
- **Pitfalls:** en speakers use the English approximant and pronounce coda *r* (US). es and hi speakers use a tap or trill; pt-BR speakers use a tap [ɾ] between vowels and [x]/[h] for the strong r, and pronounce coda r (tap, [h] or retroflex in some regions) rather than vocalising it [I]. fr speakers have the uvular *r* (positive) but must vocalise after vowels. zh-Hans speakers use the retroflex pinyin *r*.
- **Teach and prove:** Listening for *-e*/*-er* endings, Say-it as feedback (alveolar not penalised). One productive use = a scored listening item telling *-e* from *-er* (transcript matching often repairs the ending from grammar, `phonology/de.md`).
- **Sources:** DA [I]; `docs/curriculum/de.md` §4–§5 [V-doc].

### `sound-spelling-patterns`
- **Form:** *ei*/*ai* as in English *eye*, *ie* long *i*, *eu*/*äu* as *oy*, *sch*, *sp*/*st* at stem start as *schp*/*scht*, *z* as *ts*, *v* mostly as *f* (*Vater*; *v* in loans like *Vase*), *w* as English *v*, *j* as English *y*, *ß* as voiceless *s*, *qu* as *kv*, *h* after a vowel silent (length mark).
- **Use:** German spelling is close to phonemic in reading direction; these patterns let learners read aloud new words.
- **Pitfalls:** *ie*/*ei* swapped by everyone. en speakers read *w* as English *w*, *v* as *v*, *j* as *dj*. es speakers merge *b* and *v*. hi speakers have one sound for *w* and *v*. zh-Hans speakers read *z*, *ch*, *ei* with pinyin values. fr speakers drop *h*.
- **Teach and prove:** Read-aloud of new words (Say-it), sound-to-spelling typed items. One productive use = a correctly scored unseen word read aloud.
- **Sources:** DA and RdR [I]; `docs/curriculum/de.md` §5 [V-doc].

### `word-stress-first-syllable`
- **Form:** Native words stress the first stem syllable (*arbeiten*); separable prefixes are stressed (*anrufen*), inseparable ones are not (*bekommen*, *verstehen*); loan suffixes *-ion*, *-ieren*, *-ei*, *-tät*, *-ur* take the stress (*Information*, *studieren*, *Bäckerei*).
- **Use:** Stress helps recognise words and separates separable from inseparable verbs.
- **Pitfalls:** fr speakers stress the final syllable. es and pt-BR speakers stress the penultimate. en speakers stress loans the English way (*Information* on the third syllable). zh-Hans speakers map stress to tone.
- **Teach and prove:** Mark-the-stress items, Say-it as feedback. Mastery = a correct mark-the-stress or stress-discrimination listening item; transcript matching almost never sees stress (`phonology/de.md` Scoring).
- **Sources:** DA [I]; `docs/curriculum/de.md` §4–§5 [V-doc].

### `alphabet-and-spelling-aloud`
- **Form:** Letter names: *a*, *be*, *ce* (*tse*), *de*, *e*, *ef*, *ge*, *ha*, *i*, *jot*, *ka*, *el*, *em*, *en*, *o*, *pe*, *ku*, *er*, *es*, *te*, *u*, *fau*, *we*, *ix*, *ypsilon*, *zett*; *ä*, *ö*, *ü*, *eszett* (*scharfes s*); email symbols *at* (*Klammeraffe*), *Punkt*, *Bindestrich*, *Unterstrich*.
- **Use:** Spelling one's name and email on the phone or at a desk.
- **Pitfalls:** *e* and *i* letter names confused by en speakers (English names are the reverse). *ge*/*jot* confusion for fr and en speakers; *v*/*w* names (*fau*, *we*) for all.
- **Teach and prove:** Dictation (listen, type the letters), Say-it spelling one's name. One productive use = a name or email correctly spelt aloud or typed from audio.
- **Sources:** PD A1 [I]; DIN 5009 spelling alphabet exists (verify current version) [I].

### `question-intonation`
- **Form:** Rising final melody for yes/no questions and for statement-order questions; usually falling for neutral W-questions; rising W-questions sound friendly or are echo questions.
- **Use:** A rise alone can turn a statement into a question in speech.
- **Pitfalls:** en: W-questions fall as in German (positive); the risk is uptalk on statements and over-rising on neutral W-questions in some varieties [I]. zh-Hans speakers use particles and tone rather than final pitch [I]. Others transfer patterns broadly correctly [I].
- **Teach and prove:** Listening: statement or question? Say-it with intonation feedback (not scored, `docs/curriculum/de.md` §4). Productive use counted from scene items with a correct question form.
- **Sources:** DA, intonation [I]; `docs/curriculum/de.md` §4 scoring notes [V-doc].

### `introducing-yourself`
- **Form:** Chunks: *ich heiße*, *mein Name ist*, *ich komme aus*, *ich wohne in*, *ich bin ... Jahre alt*, *ich bin* + job, *ich spreche*; the matching questions with *wie heißen* and *woher kommen* in the du and Sie forms.
- **Use:** First meetings, forms, online profiles; choice of *du* or *Sie* (`du-vs-sie`).
- **Pitfalls:** Age with *haben* (es, pt-BR, fr). Article before job (en). Mixing *du* and *Sie* forms in one exchange.
- **Teach and prove:** Scene target: introduce oneself and ask the partner; typed self-description. One productive use = a scene turn giving one personal detail correctly.
- **Sources:** CEFR A1 can-do via `docs/curriculum/can-do.md` §1 [V-doc]; PD Kann-Beschreibungen A1 [I].

### `likes-and-dislikes`
- **Form:** Verb + *gern* / *nicht gern* / *lieber* (A2), *mögen* + noun, *Lieblings-* compounds (*Lieblingsessen*), *toll*, *super*, *doof* as reactions.
- **Use:** Small talk, profiles, food.
- **Pitfalls:** See `gern-and-moegen`; *Lieblings-* written separately by en speakers.
- **Teach and prove:** Scene target: say two likes and one dislike. One productive use = a correct like or dislike statement in a scene.
- **Sources:** CEFR via `docs/curriculum/can-do.md` [V-doc]; PD A1 [I].

### `everyday-transactions`
- **Form:** *ich möchte* / *ich hätte gern* (chunk) + accusative, the price chunks *was kostet* and *wie viel kostet*, *das macht* + amount at the till, *bar*, *mit Karte*, *zum Mitnehmen*, *Stück*, *noch etwas*.
- **Use:** Shops, cafés, bakeries, kiosks; cash is still common [I].
- **Pitfalls:** Bare imperatives or *ich will* sound rude (en speakers). Accusative *einen* forgotten. Price numbers inverted.
- **Teach and prove:** Scene target: order and pay. One productive use = a successful order turn with *möchte* and a correct accusative.
- **Sources:** CEFR via `docs/curriculum/can-do.md` [V-doc]; RC everyday domains [I].

### `simple-online-posts`
- **Form:** Short Perfekt clauses, reactions (*cool*, *toll*, *schade*, *Glückwunsch*), emojis; form labels *Vorname*, *Nachname*, *Geburtsdatum*, *PLZ* (*Postleitzahl*), *Straße*, *Hausnummer*, *Wohnort*.
- **Use:** Posting about a day, commenting, filling simple online forms.
- **Pitfalls:** *Vorname*/*Nachname* order on forms; date format day.month.year (en US speakers). Postcode before town.
- **Teach and prove:** Fill a mock form; write a one-line post. One productive use = a correctly filled form field set or a one-line post with a correct verb.
- **Sources:** CEFR via `docs/curriculum/can-do.md` [V-doc]; German address format [I].

### `relaying-simple-information`
- **Form:** Numbers, times, prices, names and places taken from a sign or speaker, with *um*, *am*, *in*, *bis*.
- **Use:** Mediation at A1: passing on a detail to someone else.
- **Pitfalls:** Number order and *halb* times (see `numbers-time`).
- **Teach and prove:** Read a sign, answer a friend's question (typed or spoken). One productive use = a detail correctly relayed in a mediation item.
- **Sources:** CEFR mediation via `docs/curriculum/can-do.md` [V-doc].

### `greetings-politeness`
- **Form:** *Hallo*, *Guten Morgen/Tag/Abend*, *Gute Nacht*, *Tschüss*, *Auf Wiedersehen*, *Auf Wiederhören* (phone); the exchange *Wie geht's?* / *Wie geht es Ihnen/dir?* and its answer with *mir* (*gut*, *danke*), taught as a fixed chunk with *mir* and *dir* as frozen forms (the dative system comes at A2, `personal-pronouns-acc-dat`); regional *Moin* (north), *Grüß Gott*, *Servus* (south, Austria), *Grüezi*, *Salü*, *Ciao* (Switzerland) for recognition; *danke*, *bitte*, *Entschuldigung*, *Verzeihung*.
- **Use:** Formality by setting: *Tschüss* and *Hallo* are informal to neutral; *Guten Tag* and *Auf Wiedersehen* formal [I]. *bitte* also answers *danke* [I]. Austrian and Swiss greetings are recognised from text at A1 (reading and matching), since the feed holds AT/CH clips back until B1 (map A2 placement note) [V-doc].
- **Pitfalls:** es and pt-BR speakers (*buenas noches*, *boa noite*) use *Gute Nacht* on arrival in the evening; German uses *Guten Abend* and keeps *Gute Nacht* for leave-taking [I]. *bitte* vs *danke* responses. Over-using *Hallo* in formal emails.
- **Teach and prove:** Choose the greeting for a picture of a situation, Say-it. One productive use = a fitting greeting or leave-taking in a scene.
- **Sources:** PD A1 [I]; regional greetings, VWB [I].

### `du-vs-sie`
- **Form:** *du* (singular informal), *ihr* (plural informal), *Sie* (formal singular and plural, capitalised, verb in third-person plural: *Sie haben*). Address: first name with *du*; *Herr*/*Frau* + surname with *Sie*.
- **Use:** *du* for family, friends, children, peers among young people and many workplaces and online communities; *Sie* for strangers, officials, service settings, older adults [I]. The switch is offered (*duzen*, *siezen*), usually by the older or senior person [I].
- **Pitfalls:** en speakers have no T/V and default to *du*. es: *usted* takes the third person singular, so learners write *Sie* + *-t* (*Sie hat*); teach *Sie* + *-en* as the plural form; *tú*/*usted* norms vary by region, so teach the German social rule explicitly [I]. pt-BR speakers: *você* is informal in Brazil but takes third-person verbs, so learners mix forms. hi speakers map three levels onto two. fr speakers transfer well, but must use third-person plural verbs. zh-Hans *nín* is a partial positive transfer.
- **Teach and prove:** Choose *du*/*Sie* for a situation card, transform between forms, scene targets in both. One productive use = a consistent, appropriate address form across a scene.
- **Sources:** PD A1 [I]; `docs/curriculum/de.md` §5 (en, es, hi, pt-BR, fr, zh-Hans) [V-doc].

## A2

### `dative-case`
- **Form:** Articles: *dem* (masculine, neuter), *der* (feminine), *den* (plural); *einem*, *einer*, *einem*; possessives and *kein* alike (*meinem*, *meiner*). Dative plural nouns add *-n* unless the plural ends in *-n* or *-s* (*den Kindern*, *den Autos*). The old dative *-e* (*nach Hause*, *zu Hause*) survives in fixed chunks.
- **Use:** The indirect object (recipient or beneficiary) of *geben*, *schenken*, *zeigen*, *bringen*, *erklären*; with two noun objects, dative before accusative in the neutral order (`midfield-word-order`). Also after dative verbs and prepositions (`dative-verbs`, `dative-prepositions`).
- **Pitfalls:** zh-Hans speakers (no case) and en speakers (word order only) omit dative marking; en speakers use *zu* for the recipient. hi speakers' *ko* covers both object and recipient, so they confuse accusative and dative. Forgetting plural *-n*. Feminine dative *der* confused with nominative masculine *der*.
- **Teach and prove:** Who gets what picture items, choose-the-form, typed fill-blank, transform with two objects. One productive use = a correct dative article or possessive for a recipient in a free answer.
- **Sources:** PD grammar inventory A2, Dativ (placement to verify, `docs/curriculum/de.md` §6 item 2) [V-doc]; HB, case government [I]; `docs/curriculum/de.md` §5 (en, zh-Hans, hi) [V-doc].

### `personal-pronouns-acc-dat`
- **Form:** Accusative: *mich*, *dich*, *ihn*, *sie*, *es*, *uns*, *euch*, *sie*, *Sie*. Dative: *mir*, *dir*, *ihm*, *ihr*, *ihm*, *uns*, *euch*, *ihnen*, *Ihnen*. Order: pronoun objects before noun objects; with two pronouns, accusative before dative.
- **Use:** Replacing known objects; *ihn* and *ihm* follow grammatical gender, so a masculine thing is *ihn*.
- **Pitfalls:** *ihn*/*ihm* and *ihr*/*ihnen* confusion for all. fr speakers have the direct/indirect split (positive bridge) but place pronouns before the verb. es and pt-BR speakers put clitics before the verb. en speakers keep noun-before-pronoun order.
- **Teach and prove:** Replace-the-noun transforms, choose-the-form, word-order tiles. One productive use = a correct object pronoun in case and position in a free answer.
- **Sources:** PD A2 [I]; `docs/curriculum/de.md` §5 (fr) [V-doc].

### `dative-verbs`
- **Form:** Verbs whose only object is dative: *helfen*, *danken*, *gehören*, *gefallen*, *schmecken*, *passen*, *stehen* (suit), *gratulieren*, *antworten*, *folgen*, *fehlen*. Impersonal dative frames: dative + *sein* + adjective (*kalt*, *warm*, *schlecht*), *es geht* + dative + adverb.
- **Use:** The person affected or experiencing is dative; *gefallen* works like es *gustar*, pt-BR *agradar*: the thing liked is the subject.
- **Pitfalls:** en speakers use the accusative (*helfen* + *mich*) and make the person the subject of *gefallen*. es speakers transfer *gustar* positively. Agreement error: the verb agrees with the thing liked (plural *gefallen*), not the person.
- **Teach and prove:** Choose accusative or dative, typed fill-blank, scene (clothes shop: *passen*, *stehen*). One productive use = a dative verb with a correct dative object in a free answer.
- **Sources:** HB, verbs with dative objects [I]; PD A2 [I]; `docs/curriculum/de.md` §5 (es) [V-doc].

### `dative-prepositions`
- **Form:** *aus*, *bei*, *mit*, *nach*, *seit*, *von*, *zu*, *gegenüber* always take the dative; contractions *beim*, *vom*, *zum*, *zur*.
- **Use:** Origin (*aus*), at someone's place or workplace (*bei*), with and means of transport (*mit*), to towns and countries (*nach*), since (*seit*), from (*von*), to a person or place (*zu*).
- **Pitfalls:** Accusative after *mit* or *zu* by analogy with direction (all groups). *bei* misread as English *by*. *zu* vs *nach* vs *in* for destinations (es, pt-BR, fr). *gegenüber* often follows its noun phrase (*dem Bahnhof gegenüber* is also possible), which surprises learners.
- **Teach and prove:** Sorting prepositions by case, typed fill-blank of article after preposition, choose-the-contraction. One productive use = a dative preposition with a correctly declined article.
- **Sources:** PD A2 [I] (placement to verify, `docs/curriculum/de.md` §6 item 2) [V-doc]; HB prepositions [I].

### `accusative-prepositions`
- **Form:** *durch*, *für*, *gegen*, *ohne*, *um* (also *bis* and *entlang* when it follows its noun); contractions *durchs*, *fürs*, *ums* in speech.
- **Use:** Through, for, against or around (time), without, around (place) or at (clock time).
- **Pitfalls:** Dative after *für* by analogy with *für* + person meaning recipient. *ohne* followed by an article where the language drops it differently. en speakers use *für* for duration in the past (German uses no preposition or *lang*: `time-prepositions-seit-vor-ab`).
- **Teach and prove:** Mnemonic list, typed fill-blank, choose-the-case. One productive use = an accusative preposition with correct article.
- **Sources:** PD A2 [I]; HB prepositions [I].

### `two-way-prepositions`
- **Form:** *an*, *auf*, *hinter*, *in*, *neben*, *über*, *unter*, *vor*, *zwischen*: accusative for movement to a destination (*wohin*), dative for location (*wo*); contractions *ins*, *ans* (accusative) and *im*, *am* (dative).
- **Use:** Saying where something is vs where it goes; pairs with `positional-verb-pairs` at B1. Time uses of *in*, *an*, *vor* take the dative (`time-prepositions-seit-vor-ab`). In prepositional objects the case is lexical (`prepositional-object-verbs`).
- **Pitfalls:** All learners default to one case. en speakers have *into*/*in* only for some verbs. es, pt-BR, fr use one preposition (*en*, *em*, *dans*) for both. zh-Hans and hi use postposition-like locatives without case. *an* vs *auf* (vertical vs horizontal surface) is a further trap.
- **Teach and prove:** Picture items asking *wo* or *wohin*, choose the case, typed fill-blank. One productive use = a two-way preposition with the correct case for direction or location in a free answer.
- **Sources:** PD A2 Wechselpräpositionen [I]; HB [I].

### `perfekt-participle-types`
- **Form:** Separable verbs put *ge-* between prefix and stem (*eingekauft*, *angekommen*). Inseparable prefixes *be-*, *ver-*, *er-*, *ent-*, *zer-*, *ge-*, *miss-*, *emp-* take no *ge-* (*bezahlt*, *verstanden*). Verbs in *-ieren* take no *ge-* (*studiert*, *telefoniert*). Mixed verbs: *-t* ending with vowel change (*gebracht*, *gedacht*, *gewusst*, *gekannt*, *genannt*, *gerannt*). Strong participles in *-en* with stem-vowel change (*gesprochen*, *geschrieben*, *getroffen*, *geblieben*), learnt as principal parts in frequency order, ranks from `frequency/de.md` Lessons and feed [V-doc].
- **Use:** All Perfekt and later passive forms depend on these participles.
- **Pitfalls:** Over-generalising *ge-* (*gebezahlt*, *gestudiert*) for all learners; putting *ge-* before the separable prefix (*geeinkauft*). Mixed verbs given *-en* or regular forms.
- **Teach and prove:** Sorting verbs by participle type, typed participle, transform present to Perfekt. One productive use = a correctly formed participle of a separable, inseparable or *-ieren* verb in a free answer.
- **Sources:** PD A2 [I]; DG, participle formation [I].

### `praeteritum-modals-and-spoken-past`
- **Form:** Modal Präteritum without umlaut: *konnte*, *musste*, *durfte*, *wollte*, *sollte*, *mochte*; endings as *war* (no ending in ich, er/sie/es). In speech, *war*, *hatte* and the modals are used in the Präteritum, most other verbs in the Perfekt.
- **Use:** The spoken past system. Regional: the south, Austria and Switzerland prefer the Perfekt even for *sein*; both are accepted.
- **Pitfalls:** Keeping the umlaut (*könnte* for *konnte*), which produces Konjunktiv II (`konjunktiv-ii-politeness`), a meaning change, for all learners. Using the Perfekt of modals with a double infinitive at this level (correct but complex; recognised only).
- **Teach and prove:** Choose Präteritum or Perfekt for a spoken context, typed modal past forms. One productive use = a correct modal Präteritum in a free past-tense answer.
- **Sources:** PD A2 [I]; regional preference, `docs/curriculum/de.md` Variety [V-doc].

### `verb-final-subordinate-clauses`
- **Form:** After the subordinators *weil*, *dass*, *wenn* (and later *ob*, *obwohl*, *als*, relative pronouns), the finite verb goes to the end; separable verbs rejoin (*weil* ... *anruft*); with an auxiliary or modal the finite verb is last (*gegessen hat*, *kommen kann*). A fronted subordinate clause fills position 1, so the main clause starts with its finite verb. Comma always separates the clauses.
- **Use:** Reasons, reported content, conditions; essential for B1 connected speech.
- **Pitfalls:** No model in en, es, pt-BR, fr, zh-Hans: keeping V2 after *weil* and *dass*. hi speakers find verb-final natural (positive) but may carry it into main clauses. Spoken *weil* with main-clause order exists in casual speech (`spoken-vs-written-german`) but is not taught for production. After a fronted clause, learners add the subject before the verb.
- **Teach and prove:** Join-the-clauses transforms, tile ordering, typed answers to *warum* questions. One productive use = a subordinate clause with the verb correctly at the end, or a fronted one followed by verb-first main clause.
- **Sources:** DG, topological fields, verb-final clauses [I]; PD A2 [I]; `docs/curriculum/de.md` §5 (hi, es) [V-doc].

### `adjective-endings-nom-acc`
- **Form:** After *der*-words (weak): *-e* in all nominative singular and feminine/neuter accusative, *-en* in masculine accusative and all plurals. After *ein*-words (mixed): *-er* (masculine nominative), *-e* (feminine), *-es* (neuter) where the article has no ending, otherwise as weak. No article (strong): the ending shows the case like the definite article (*-er*, *-e*, *-es*, plural *-e*; masculine accusative *-en*).
- **Use:** Attributive adjectives before nouns; predicative adjectives (after *sein*) remain endingless.
- **Pitfalls:** Heaviest for zh-Hans and hi speakers (no agreement system of this kind); en speakers omit endings. es, pt-BR, fr speakers apply gender/number agreement on the predicative too. Typical error: *-e* everywhere.
- **Teach and prove:** Ending tables as a support, choose-the-ending items, typed fill-blank in shop and description contexts. One productive use = a correct adjective ending in the nominative or accusative in a free answer.
- **Sources:** PD A2 (split placement to verify, `docs/curriculum/de.md` §6 item 3) [V-doc]; DG adjective declension [I].

### `comparative-superlative`
- **Form:** Comparative *-er*, superlative *am -(e)sten* (predicative) or *der/die/das -(e)ste* (attributive); umlaut in many one-syllable adjectives (*alt*, *älter*; *groß*, *größer*, *am größten*); irregular *gut*, *besser*, *am besten*; *viel*, *mehr*, *am meisten*; *gern*, *lieber*, *am liebsten*; *hoch*, *höher*; *nah*, *näher*, *am nächsten*. Comparison with *als* (unequal) and *so* ... *wie* (equal).
- **Use:** Comparing prices, people, places.
- **Pitfalls:** *mehr* + adjective (from es *más*, pt-BR *mais*, fr *plus*) instead of *-er*. *wie* for unequal comparison (common native error too; colloquial). en speakers forget the umlaut. *am* omitted.
- **Teach and prove:** Compare-two-pictures items, typed forms, choose *als*/*wie*; *lieber* for `likes-and-dislikes` is taught here. One productive use = a correct comparative with *als* or a superlative in a free answer.
- **Sources:** PD A2 [I]; DG comparison [I].

### `reflexive-verbs`
- **Form:** Accusative reflexive pronouns *mich*, *dich*, *sich*, *uns*, *euch*, *sich*, *Sie*-form *sich*. Verbs reflexive in German but not in all L1s: *sich freuen*, *sich beeilen*, *sich erinnern*, *sich interessieren*, *sich ärgern*, *sich treffen*, *sich anziehen*.
- **Use:** Routine (getting dressed, washing), feelings, meeting. Perfekt with *haben*.
- **Pitfalls:** en speakers omit the reflexive pronoun. es, pt-BR, fr have reflexives (positive) but sets differ, and fr speakers choose *sein* in the Perfekt. Placing *sich* after the noun subject in inverted clauses wrongly.
- **Teach and prove:** Routine picture sequence, typed fill-blank of pronoun, choose reflexive or not. One productive use = a reflexive verb with the correct pronoun in a free answer.
- **Sources:** PD A2 [I]; `docs/curriculum/de.md` §5 (fr) [V-doc].

### `duerfen-sollen-and-nicht-muessen`
- **Form:** *dürfen* (*darf*), *sollen* (*soll*), *mögen* (*mag*); *nicht müssen* = not having to; *nicht dürfen* = must not.
- **Use:** Permission and prohibition on signs and rules (*dürfen*), someone else's instruction or advice reported (*sollen*), absence of obligation (*nicht müssen*, also *nicht brauchen zu*).
- **Pitfalls:** en speakers (and hi speakers who know English) read *nicht müssen* as prohibition (English *must not*). es, pt-BR, fr speakers translate *deber*/*dever*/*devoir* as *müssen* where *sollen* is meant. *sollen* vs *sollte* (advice) mixed up.
- **Teach and prove:** Sign and rule pictures: choose the modal; meaning-choice items for *nicht müssen*/*nicht dürfen*. One productive use = a correct choice between *nicht müssen* and *nicht dürfen*, or a correct *sollen* in a free answer.
- **Sources:** PD A2 [I]; `docs/curriculum/de.md` §5 (en, hi) [V-doc].

### `present-for-future-and-werden`
- **Form:** Present tense + time expression (*morgen*, *nächste Woche*) as the default future; *werden* (*werde*, *wirst*, *wird*, *werden*, *werdet*) + infinitive at the end.
- **Use:** *werden* + infinitive for predictions, promises and firm intentions, and with *wohl* for assumptions (B1/B2). Plans with a time phrase use the present.
- **Pitfalls:** en speakers overuse *werden* for every future and confuse *will* (*wollen*) with English *will*. es, pt-BR, fr speakers look for a synthetic future. Forgetting the infinitive goes to the end.
- **Teach and prove:** Choose present or *werden* for a context; typed plans. One productive use = a future meaning expressed correctly with either form.
- **Sources:** PD A2 [I]; DG, Futur I [I].

### `time-prepositions-seit-vor-ab`
- **Form:** *vor* + dative = ago (*vor zwei Jahren*); *seit* + dative with the present tense for something still going on; *in* + dative = in (future) time; *ab* + time = from (starting point); *für* + accusative for a planned duration; a plain accusative or *lang* for completed durations.
- **Use:** Narrating and planning in time.
- **Pitfalls:** en speakers use a past or perfect tense with *seit* (from English *have been ... for*) and *für* for past duration. es, pt-BR, fr use the present with *desde*/*há*/*depuis* (positive). zh-Hans speakers misplace the time phrase. *vor* placed after the noun phrase (from en *ago*).
- **Teach and prove:** Timeline items, choose the preposition and tense, typed fill-blank. One productive use = a correct *seit*-present or *vor*-dative expression in a free answer.
- **Sources:** PD A2 [I]; `docs/curriculum/de.md` §5 (en, pt-BR, fr) [V-doc].

### `konjunktiv-ii-politeness`
- **Form:** *hätte* (*hätte gern*), *wäre*, *könnte*, *würde* (+ infinitive), with person endings as Präteritum (*hättest*, *wärst*/*wärest*, *könntest*, *würdest*), umlaut in *hätte*, *wäre*, *könnte*.
- **Use:** Fixed polite requests and wishes in shops and service settings and politely asking for help; full Konjunktiv II (unreal conditions) waits for B1.
- **Pitfalls:** Dropping the umlaut gives the past (*hatte*, *konnte*): all learners, especially in typing. en speakers use *will* (*wollen*) or bare imperatives. es and pt-BR speakers map onto their conditional, a partial positive transfer.
- **Teach and prove:** Scene (café, ticket office) with polite request targets; choose polite vs blunt form. One productive use = a request with a correctly formed Konjunktiv II politeness form.
- **Sources:** PD A2 (placement to verify, `docs/curriculum/de.md` §6 item 4) [V-doc]; DG Konjunktiv II [I].

### `possession-s-and-von`
- **Form:** Proper names + *-s* without apostrophe (*Annas*), apostrophe only after names ending in an s-sound (*Hans'*); *von* + dative as the spoken alternative (*das Auto von* + name or noun phrase). Genitive with articles comes at B1.
- **Use:** Expressing possession in everyday speech.
- **Pitfalls:** en speakers add an apostrophe; the official rules allow it only to make a name's base form clear (*Andrea's* vs *Andreas*) [I]. es, pt-BR, fr speakers use *von* everywhere and invert the order, which is acceptable. Using *-s* on common nouns with articles.
- **Teach and prove:** Family-tree items, typed possessive. One productive use = a correct name + *-s* or *von* + dative in a free answer.
- **Sources:** RdR, apostrophe rule [I]; PD A2 [I].

### `man-and-indefinite-pronouns`
- **Form:** *man* (only nominative; accusative *einen*, dative *einem*) with a third-person singular verb; *jemand*, *niemand*, *etwas*, *nichts*, *alles*, *viele*, *alle*.
- **Use:** General statements, rules, instructions (*man* + modal on signs), recipes.
- **Pitfalls:** Writing *man* as *Mann* (all). en speakers use *du* or *sie* for generic "you"/"they" (colloquially *du* also exists). fr speakers transfer *on* well but use it for "we", which *man* does not mean. *nichts* vs *nicht*.
- **Teach and prove:** Rules and signs: transform to *man*; choose *etwas*/*nichts*/*jemand*/*niemand*. One productive use = *man* with a correct third-person verb in a free answer.
- **Sources:** PD A2 [I]; DG indefinite pronouns [I].

### `der-words-dieser-welcher-jeder`
- **Form:** *dieser*, *welcher*, *jeder* (singular only), *mancher*, *solcher* decline like *der*: *-er*, *-e*, *-es*, plural *-e*; accusative masculine *-en*; dative *-em*, *-er*, *-em*, plural *-en*.
- **Use:** Pointing and choosing (*welcher* in shops), every (*jeder*).
- **Pitfalls:** Uninflected *dies* used everywhere (colloquial *dies* exists but not as a determiner in all cases). *jeder* with plural. Ending mismatches like *dieses* for masculine.
- **Teach and prove:** Shop scene choosing items, typed fill-blank. One productive use = a correctly declined *dieser*/*welcher*/*jeder* in a free answer.
- **Sources:** PD A2 [I]; DG determiners [I].

### `sondern-vs-aber`
- **Form:** *sondern* (but rather) after a negation with *nicht* or *kein*, correcting; *aber* for contrast; *denn* (because) as a coordinating conjunction in position 0 with main-clause order.
- **Use:** Correction vs contrast; *denn* gives a reason, more written and formal in tone than *weil* (`everyday-connectors`).
- **Pitfalls:** es and pt-BR speakers have *sino*/*mas*/*senão* partially (positive for es *sino*); en and fr speakers use *aber* for both (*but*, *mais*). Verb-final order after *denn* by analogy with *weil*.
- **Teach and prove:** Choose *aber*/*sondern*/*denn*, join-two-clauses transforms. One productive use = a correct *sondern* after a negation in a free answer.
- **Sources:** PD A2 [I]; HB conjunctions [I].

### `noch-schon-erst-mehr`
- **Form:** *schon* (already), *noch* (still), *noch nicht* (not yet), *nicht mehr* (no longer), *kein* ... *mehr* (no more), *noch kein* (no ... yet), *erst* (only so far, not until), *nur* (only, limitation).
- **Use:** Time and degree contrasts; *erst* implies more is expected, *nur* that it is little.
- **Pitfalls:** *nicht mehr* read as "not more" by en speakers; *noch nicht* vs *nicht mehr* inverted. *erst* vs *nur* confused by en, es, pt-BR, fr speakers (one word *only*, *solo*, *só*, *seulement*). *schon* also a modal particle (`modal-particles`).
- **Teach and prove:** Timeline items with meaning choice, choose-the-particle, typed fill-blank. One productive use = a correct choice among these particles in a free answer.
- **Sources:** HW particles [I]; added in the completeness pass, `docs/curriculum/de.md` header [V-doc].

### `quantity-and-measure-expressions`
- **Form:** Measure noun + noun with no preposition or partitive (*ein Glas Wasser*, *eine Flasche*, *ein Stück*); masculine and neuter units stay singular after numbers (*zwei Kilo*, *drei Liter*, *500 Gramm*), feminine units pluralise (*zwei Flaschen*, *Tassen*). *viel*/*wenig* uninflected before mass nouns in the singular, inflected before plurals (*viele*); *ein bisschen*; *ein paar* (a few) vs *ein Paar* (a pair); *einige*, *mehrere*.
- **Use:** Shopping, recipes, quantities.
- **Pitfalls:** Inserting *von* (from en *of*, es/pt-BR *de*, fr *de*). Pluralising *Kilo*. *ein paar* vs *ein Paar* capital. *viele* before singular mass nouns.
- **Teach and prove:** Shopping-list items, choose-the-form, typed fill-blank. One productive use = a measure expression without preposition and with correct number in a free answer.
- **Sources:** DG [I]; added in the completeness pass, `docs/curriculum/de.md` header [V-doc].

### `adjectives-as-adverbs`
- **Form:** Most adjectives serve as manner adverbs unchanged, without ending or suffix; *gut* as both (the comparison *gern*, *lieber*, *am liebsten* is owned by `comparative-superlative`). True adverbs: time (*heute*, *jetzt*, *bald*), frequency (*oft*, *manchmal*, *immer*, *nie*), place (*hier*, *dort*, *oben*); they sit in the middle field or position 1.
- **Use:** Describing how something is done; frequency and time adverbs organise narration.
- **Pitfalls:** en speakers look for an *-ly* equivalent; es, pt-BR, fr speakers for *-mente*/*-ment* (German *-weise* exists but is not general). Adding adjective endings to adverbs. *gut* vs *wohl*.
- **Teach and prove:** Choose adjective or adverb position, typed description of how someone does something. One productive use = an adjective used correctly as an adverb or a frequency adverb correctly placed.
- **Sources:** DG adverbs [I]; added in the completeness pass, `docs/curriculum/de.md` header [V-doc].

### `shopping-money-vocab`
- **Form:** *Geld*, *Bargeld*, *Karte*, *Kasse*, *Quittung*, *Kassenbon*, *Angebot*, *Rabatt*, *Preis*, *teuer*, *günstig*, *Pfand*, *Tüte*, *Packung*, *Dose*. Band: band 3 (ranks 1,001–2,000) primary, with review from 1–1,000; situational overflow (survival words, any rank) at most 20% of a lesson's new words [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** Shopping, supermarket checkout, markets; cash is still widely used, and bottle deposit (*Pfand*) is a common topic.
- **Pitfalls:** *billig* vs *günstig* connotation; *Rezept* (prescription or recipe) vs *Quittung* (receipt): en and es speakers say *Rezept* for receipt. *Kasse* vs *Kassa* (Austrian) recognised.
- **Teach and prove:** Supermarket scene, receipt reading. One productive use = a shopping noun used correctly in a transaction scene.
- **Sources:** Goethe A2 word list (size not verified, `docs/curriculum/de.md` §3) [V-doc]; *Pfand* [I].

### `travel-transport-vocab`
- **Form:** *Fahrkarte*/*Ticket*, *Gleis*, *Bahnsteig*, *Abfahrt*, *Ankunft*, *Verspätung*, *umsteigen*, *Anschluss*, *Haltestelle*, *Zug*, *Bus*, *U-Bahn*, *S-Bahn*, *Straßenbahn* (*Tram* in Switzerland and Austria); *mit* + dative for means. Band: band 3 (ranks 1,001–2,000) primary, with review from 1–1,000; situational overflow (survival words, any rank) at most 20% of a lesson's new words [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** Tickets, timetables, announcements, delays.
- **Pitfalls:** *mit dem Zug* (not *im*) for all. Separable *umsteigen*, *einsteigen*, *aussteigen* placement. *Gleis* vs *Bahnsteig*. es and pt-BR speakers use *in* for means of transport.
- **Teach and prove:** Departure-board reading, announcement listening, scene buying a ticket. One productive use = a transport noun with *mit* + dative or a correct separable travel verb.
- **Sources:** Goethe A2 list [V-doc via `docs/curriculum/de.md` §3]; Swiss/Austrian variants VWB [I].

### `health-vocab`
- **Form:** *krank*, *Schmerzen* (plural), *-schmerzen* compounds (*Kopfschmerzen*, *Bauchschmerzen*), *Fieber*, *Erkältung*, *Husten*, *Arzt*/*Ärztin*, *Termin*, *Praxis*, *Apotheke*, *Rezept*, *Krankmeldung*/*Krankschreibung*; dative of the person (*es tut* + dative + *weh*). Band: band 3 (ranks 1,001–2,000) primary, with review from 1–1,000; situational overflow (survival words, any rank) at most 20% of a lesson's new words [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** Doctor's appointments, pharmacy, calling in sick.
- **Pitfalls:** *Schmerzen* singular. *weh tun* with nominative person (en, es, pt-BR speakers). *Rezept* false friend for receipt. *Praxis* vs *Krankenhaus*.
- **Teach and prove:** Doctor scene, typed symptom answers. One productive use = a health expression with correct dative or *-schmerzen* compound.
- **Sources:** Goethe A2 list [V-doc via `docs/curriculum/de.md` §3]; RC health domain [I].

### `daily-routine-vocab`
- **Form:** *aufstehen*, *sich waschen*, *sich anziehen*, *frühstücken*, *losgehen*, *einkaufen*, *kochen*, *fernsehen*, *ins Bett gehen*, *einschlafen*; clock and frequency words. Band: band 3 (ranks 1,001–2,000) primary, with review from 1–1,000; situational overflow (survival words, any rank) at most 20% of a lesson's new words [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** Describing a typical day (present) and a past day (Perfekt).
- **Pitfalls:** Separable prefix placement and reflexive pronoun omission (en). *sein*-Perfekt of *aufstehen*, *einschlafen*.
- **Teach and prove:** Picture sequence ordering, typed day description. One productive use = a routine verb with correct separable or reflexive form.
- **Sources:** PD A2 [I]; Goethe A2 list [V-doc via `docs/curriculum/de.md` §3].

### `leisure-sports-vocab`
- **Form:** *Hobby*, *Freizeit*, *Verein*, *Sport treiben*, *Fußball spielen*, *schwimmen*, *wandern*, *Rad fahren*, *ins Kino gehen*, *Konzert*, *Mannschaft*. Band: band 3 (ranks 1,001–2,000) primary, with review from 1–1,000; situational overflow (survival words, any rank) at most 20% of a lesson's new words [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** Small talk, invitations, profiles; clubs (*Verein*) are a central social institution.
- **Pitfalls:** *spielen* vs *machen* vs *treiben* collocations; *Rad fahren* spelling (separate). *Training* gender. en speakers say *gehen* for all activities.
- **Teach and prove:** Collocation matching, typed hobby descriptions. One productive use = a leisure collocation used correctly.
- **Sources:** Goethe A2 list [V-doc via `docs/curriculum/de.md` §3]; *Verein* culture [I].

### `describing-people`
- **Form:** Appearance (*groß*, *klein*, *schlank*, *blond*, *Brille*, *Bart*, *lange/kurze Haare*) and character (*nett*, *freundlich*, *lustig*, *ruhig*, *fleißig*, *ehrlich*); attributive with endings. Band: band 3 (ranks 1,001–2,000) primary, with review from 1–1,000; situational overflow (survival words, any rank) at most 20% of a lesson's new words [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** Describing family, friends, people in pictures.
- **Pitfalls:** *die Haare* plural where en uses uncountable *hair*. Adjective endings. *sympathisch* means likeable, not sympathetic (en false friend). *fleißig* vs *eifrig*.
- **Teach and prove:** Picture description, typed adjective + noun. One productive use = a description with a correct attributive adjective ending.
- **Sources:** Goethe A2 list [V-doc via `docs/curriculum/de.md` §3]; *sympathisch* false friend [I].

### `feelings-vocab`
- **Form:** *froh*, *glücklich*, *traurig*, *müde*, *nervös*, *wütend*, *sauer*, *Angst haben*, *sich freuen*, *sich ärgern*, *sich langweilen*; dative states (*es geht* + dative). Band: band 3 (ranks 1,001–2,000) primary, with review from 1–1,000; situational overflow (survival words, any rank) at most 20% of a lesson's new words [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** Saying how one feels, reacting in messages.
- **Pitfalls:** *glücklich* vs *froh* nuance; *Glück haben* = be lucky. Reflexive pronouns omitted (en). es and pt-BR *estar* + adjective mapped to *sein*, which is correct, but *Angst haben* with *sein*.
- **Teach and prove:** Emoji-to-word matching, typed reactions. One productive use = a feeling expressed with correct verb frame.
- **Sources:** Goethe A2 list [V-doc via `docs/curriculum/de.md` §3]; PD A2 [I].

### `nature-and-animals-vocab`
- **Form:** *Berg*, *See* (der, lake) vs *die See* (sea), *Meer*, *Fluss*, *Wald*, *Baum*, *Blume*, *Tier*, *Hund*, *Katze*, *Vogel* (*Vögel*), *Pferd*; with plurals. Band: band 3 (ranks 1,001–2,000) primary, with review from 1–1,000; situational overflow (survival words, any rank) at most 20% of a lesson's new words [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** Describing places, holidays, the countryside.
- **Pitfalls:** *der See*/*die See* gender distinguishes meaning. Plural umlauts. *Tier* vs English *deer* false friend.
- **Teach and prove:** Picture match with plural, typed descriptions. One productive use = a nature noun with correct article and plural.
- **Sources:** Goethe A2 list [V-doc via `docs/curriculum/de.md` §3]; *See* genders, DG [I].

### `confusable-verbs`
- **Form:** *wissen* (a fact) vs *kennen* (a person, place, thing); *lernen* (study, learn) vs *studieren* (at university); *fragen* (ask a question) vs *bitten* (ask for); *gehen* (on foot) vs *fahren* (by vehicle); *bringen* (bring there) vs *holen* (fetch); *wohnen* (reside at an address) vs *leben* (live, be alive, live a life). Band: fixed pairs from the map, all within the top 2,000 forms [I] [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** Choosing the precise verb; position and placing verbs are handled in `positional-verb-pairs`.
- **Pitfalls:** es, pt-BR, fr have *saber*/*conocer*, *saber*/*conhecer*, *savoir*/*connaître* (positive transfer); en speakers use one verb (*know*, *ask*, *go*, *live*). *studieren* for school learning (en, es, pt-BR). *gehen* for travel by car or train (en, es, fr).
- **Teach and prove:** Choose-the-verb in context, typed fill-blank. One productive use = a correct choice in a pair in a free answer.
- **Sources:** Added in the completeness pass, `docs/curriculum/de.md` header [V-doc]; HB [I].

### `glottal-stop-onsets`
- **Form:** A glottal stop before vowel-initial words and stems, including after prefixes and in compounds (*be-achten*, *Ver-ein*), no linking across word boundaries.
- **Use:** It marks word and morpheme boundaries and is a key feature of the German sound.
- **Pitfalls:** fr speakers link (liaison/enchaînement), es and pt-BR speakers resyllabify across words. en speakers use it only sometimes. Reading compounds with the consonant linked across the boundary.
- **Teach and prove:** Listening contrast, Say-it as feedback. Mastery = a scored listening-discrimination item (*vereisen*/*verreisen* type); the onset is mostly invisible to transcript matching (`phonology/de.md` Scoring).
- **Sources:** DA [I]; `docs/curriculum/de.md` §4–§5 (fr) [V-doc].

### `schwa-and-reduced-endings`
- **Form:** Unstressed *e* as schwa; *-en* often a syllabic *n* (*m* after *b*/*p*, velar after *g*/*k*); *-er* as vocalised r; *-el* as syllabic *l*.
- **Use:** The endings *-e*, *-en*, *-er*, *-em*, *-es* carry case, number and person; hearing them is needed for grammar.
- **Pitfalls:** es, pt-BR speakers give full vowels; pt-BR speakers nasalise *-en*; fr speakers drop the schwa or nasalise. zh-Hans speakers drop endings. Mishearing *-e* vs *-er* vs *-en* leads to ending errors in writing.
- **Teach and prove:** Ending-discrimination listening (which ending did you hear), Say-it with care scoring. One productive use = correct ending identification in listening (receptive) and a scored Say-it.
- **Sources:** DA [I]; `docs/curriculum/de.md` §4–§5 [V-doc].

### `affricates-and-clusters`
- **Form:** *pf* (*Pferd*, *Apfel*), *z*/*tz* as *ts* (*Zeit*, *Katze*), clusters like *str*, *schr*, *pfl*, final *-rbst*, *-nfts*.
- **Use:** Common in frequent words; inserted vowels hurt intelligibility.
- **Pitfalls:** es, pt-BR and hi speakers insert a vowel before *sp*/*st* (*esp-*) or between consonants. zh-Hans speakers add vowels after final consonants. en speakers simplify *pf* to *f*. *z* read as *s* or English *z* by en, es, fr speakers.
- **Teach and prove:** Listening discrimination of cluster and affricate words, Say-it as feedback. Mastery = a scored listening item, or a scored Say-it only where the error yields another word in isolation (*Pfund*/*Fund*, *Zoll*/*soll*) (`phonology/de.md` Scoring).
- **Sources:** DA [I]; `docs/curriculum/de.md` §4–§5 [V-doc].

### `s-sounds`
- **Form:** *s* before a vowel: voiced in the northern and central standard, voiceless in the south, Austria and Switzerland (both accepted); *ß* (voiceless) after long vowels and diphthongs (*Straße*, *heißen*), *ss* after short vowels (*Wasser*, *muss*); Switzerland writes *ss* for all *ß*; *z* = *ts*.
- **Use:** Spelling *ß*/*ss* depends on vowel length (rules of 1996, unchanged in the 2024 version as far as known).
- **Pitfalls:** es speakers have no voiced *s*. Writing *ß* after short vowels (*muß*: old spelling) or *ss* after long ones. Thinking *ß* is a *B*. Swiss *ss* is not an error.
- **Teach and prove:** Spelling choice *ß*/*ss*, listening for voiced *s* (not scored for region). One productive use = a correct *ß*/*ss* choice in a typed answer.
- **Sources:** RdR *Amtliches Regelwerk* 2024 (version confirmed at rechtschreibrat.com, 9 December 2026) [V for the version; ß/ss rule content I]; `docs/curriculum/de.md` Variety [V-doc].

### `aspirated-fortis-plosives`
- **Form:** Fortis *p*, *t*, *k* aspirated at the start of a word or stressed syllable; lenis *b*, *d*, *g* unaspirated. Minimal pairs as single words: *Paar*/*Bar*, *Tank*/*Dank*, *Kasse*/*Gasse* [I]. Southern, Austrian and Swiss speakers aspirate little or not at all; their stops are accepted [V-doc: `phonology/de.md` Inventory, WP secondary].
- **Use:** At the start of words the fortis/lenis contrast is heard mainly as aspiration, so it keeps frequent words apart [I].
- **Pitfalls:** es, fr and pt-BR speakers produce unaspirated *p*, *t*, *k*, which German listeners hear as *b*, *d*, *g* [I]. hi speakers have phonemic aspiration (positive) but may breathe-voice *b*, *d*, *g* [I]. zh-Hans pinyin *p t k* vs *b d g* is an aspiration contrast (positive) [I]. en speakers aspirate as in English (positive).
- **Teach and prove:** Minimal-pair listening (which word did you hear), Say-it as feedback. Mastery = a scored listening-discrimination item; Say-it is not scored until phoneme scoring (D8), except where the recogniser writes the other word in isolation (`phonology/de.md` Scoring). Excluded from level-up (D8).
- **Sources:** DA [I]; `docs/curriculum/phonology/de.md` `aspirated-fortis-plosives` [V-doc]; added in the review resolution, `docs/curriculum/reviews/de.md` [V-doc].

### `everyday-connectors`
- **Form:** *und*, *aber*, *oder*, *denn* (position 0), *weil*, *dass*, *wenn* (verb-final), *dann* (adverb in position 1, verb follows).
- **Use:** Linking simple sentences into a short text; tracking word order per connector.
- **Pitfalls:** Mixing up order types: *denn* with verb-final, *weil* with V2, *dann* with subject before verb (en, es, pt-BR, fr).
- **Teach and prove:** Join-the-clauses items with the three order types, short typed text. One productive use = two clauses correctly joined with the right order.
- **Sources:** CEFR via `docs/curriculum/can-do.md` [V-doc]; PD A2 Konnektoren [I].

### `invitations-and-arrangements`
- **Form:** *Lust haben* + *zu*-infinitive or *auf* + noun, *wollen wir* + infinitive (verb-first proposal), *wie wäre es mit* + dative, *sich treffen* + time and place, *gern*, *leider*, *keine Zeit haben*, *verschieben*.
- **Use:** Inviting, accepting, declining with a reason, rearranging.
- **Pitfalls:** Declining without *leider* + reason sounds abrupt. *um* vs *am* for times and days. *Zeit haben* vs *frei sein*.
- **Teach and prove:** Scene target: arrange a meeting. One productive use = a scene turn that invites, accepts or declines appropriately.
- **Sources:** CEFR via `docs/curriculum/can-do.md` [V-doc]; PD A2 [I].

### `online-transactions`
- **Form:** *bestellen*, *buchen*, *anmelden*, *registrieren*, *Bestätigung*, *Warenkorb*, *Kasse*, *Lieferung*, *Rücksendung*, *Passwort*, *Konto*.
- **Use:** Ordering, booking and registering online, reading confirmation emails.
- **Pitfalls:** *Konto* (account) vs *Kontakt*; *bekommen* vs *become* (en). Separable *anmelden*.
- **Teach and prove:** Mock checkout and confirmation reading. One productive use = a correct form completion or a message about an order.
- **Sources:** CEFR via `docs/curriculum/can-do.md` [V-doc].

### `relaying-the-main-point`
- **Form:** *dass*-clauses after *sagen*, *schreiben*, *steht da*; *laut* + dative; reported short notices.
- **Use:** Passing on the main point of a notice, message or announcement.
- **Pitfalls:** V2 after *dass*; quoting word for word instead of summarising.
- **Teach and prove:** Read or hear a notice, relay it to a friend in one sentence (typed or spoken). One productive use = a correct *dass*-relay of the main point.
- **Sources:** CEFR mediation via `docs/curriculum/can-do.md` [V-doc].

### `group-task-language`
- **Form:** *meinen* and *denken* in opinion questions, *könnten* for suggestions, *vorschlagen*, *einverstanden*, *gute Idee*, *übernehmen* for taking on a part.
- **Use:** Simple collaboration: asking opinions, suggesting, agreeing, dividing work.
- **Pitfalls:** Bare imperatives to peers sound bossy; Konjunktiv II politeness (*könnten*) softens.
- **Teach and prove:** Collaborative scene with a simple task. One productive use = a suggestion or opinion question used appropriately in the scene.
- **Sources:** CEFR via `docs/curriculum/can-do.md` [V-doc].

### `telling-what-you-did`
- **Form:** Perfekt for most verbs, *war*/*hatte* and modal Präteritum, time words *zuerst*, *dann*, *danach*, *am Ende*, *gestern*, *letztes Wochenende*.
- **Use:** A short series of past events in speech and informal writing.
- **Pitfalls:** Auxiliary errors (`perfekt-haben-sein`), V2 after *dann* and *danach*, participle placement.
- **Teach and prove:** Scene or Say-it target: tell your weekend in three events. One productive use = a past event told with correct Perfekt and V2 after a time word.
- **Sources:** CEFR via `docs/curriculum/can-do.md` [V-doc]; PD A2 [I].

### `polite-requests`
- **Form:** *Könnten Sie*, *Würden Sie*, *Hätten Sie*, *Wäre es möglich*, *bitte*, indirect questions (*Wissen Sie, ob*, B1), with *Sie* and *du*.
- **Use:** Softening requests to strangers, staff and colleagues; with friends, *mal* and *kannst du* suffice.
- **Pitfalls:** en speakers translate *can I have* as *kann ich* + *haben*, which sounds blunt; bare imperatives. Over-formality with friends.
- **Teach and prove:** Choose the politeness level for a situation; scene requests. One productive use = a request with an appropriate softener.
- **Sources:** CEFR via `docs/curriculum/can-do.md` [V-doc]; `konjunktiv-ii-politeness` [V-doc].

### `informal-messages`
- **Form:** Openings *Hi*, *Hallo*, *Hey*, *Liebe*/*Lieber* + name; closings *LG* (*liebe Grüße*), *VG* (*viele Grüße*), *bis bald*, *bis dann*; abbreviations *lg*, *vlt* (*vielleicht*), *kp* (*kein Plan*) [I]; *du* lower case in messages (capital *Du* allowed in letters).
- **Use:** Chats, notes and thank-you messages to friends.
- **Pitfalls:** *Liebe*/*Lieber* agreement with the addressee's gender. Using *Sehr geehrte* in a chat or *LG* in a formal email. Chats often drop *ich*/*es* and auxiliaries, so a statement starts with the verb: recognise it, do not produce it in formal texts; full treatment in `topic-drop-and-ellipsis` (C1) [I].
- **Teach and prove:** Write a short thank-you message; choose opening and closing. One productive use = a message with fitting opening and closing.
- **Sources:** RdR on *du*/*Du* in letters [I]; abbreviations [I].

### `softening-with-mal-and-doch`
- **Form:** Unstressed *mal* and *doch* in the middle field of imperatives and requests, right after the verb or the pronoun object, often combined as *doch mal*.
- **Use:** *mal* makes a request casual and light; *doch* adds encouragement or mild urging. Full modal particles at B1.
- **Pitfalls:** Learners stress *doch* (turning it into contradiction) or place it first. en, es, pt-BR, fr, zh-Hans, hi have no direct equivalent; zh-Hans sentence-final particles (*ba*) are a partial analogue [I].
- **Teach and prove:** Choose the friendlier version, Say-it requests. One productive use = an imperative or request with correctly placed *mal* or *doch*.
- **Sources:** HW modal particles [I]; placement judgement `docs/curriculum/de.md` §6 item 4 [V-doc].

### `dach-variety-recognition`
- **Form:** Common Austrian and Swiss Standard German words for food (Austrian *Erdäpfel*, *Paradeiser*, *Topfen*, *Semmel*), months (*Jänner*), transport (*Tram*), everyday items (Swiss *Velo*, *Billett*), greetings (*Grüß Gott*, *Servus*, *Grüezi*).
- **Use:** Recognition: these are standard words in their countries and are accepted in answers.
- **Pitfalls:** Treating them as dialect or errors; over-using them in German-German contexts is fine but marked.
- **Teach and prove:** Match the variant to the German German word, as text items (reading and matching; no AT/CH audio before B1, map A2 note). Recognition only (answers using them are accepted); counts for level-up only after FE-21 (map §6 item 11).
- **Sources:** VWB [I]; `docs/curriculum/de.md` Variety [V-doc].

## B1

### `adjective-declension-full`
- **Form:** Weak (after *der*-words): *-e* in the five "nominative-like" slots (nominative singular all genders, accusative feminine and neuter), *-en* everywhere else. Mixed (after *ein*-words): as weak, but *-er* (masculine nominative) and *-es* (neuter nominative and accusative) where the article has no ending. Strong (no article, or after uninflected *viel*, numbers): the endings of *der*/*die*/*das*, except masculine and neuter genitive singular *-en* (*guten Weines*). Consecutive adjectives take the same ending.
- **Use:** Needed for all attributive adjectives in all cases, especially the dative and genitive in prepositional phrases.
- **Pitfalls:** zh-Hans and hi speakers carry the heaviest load; errors persist long after meaning is clear (`docs/curriculum/de.md` §5). en speakers drop endings. es, pt-BR, fr speakers apply natural-gender agreement only. The commonest error is *-e* for *-en* in the dative.
- **Teach and prove:** The "two-ending" rule (*-e* or *-en* after a fully marked article) taught before full tables; choose-the-ending in all cases, typed fill-blank, spaced review. One productive use = a correct ending in a dative or genitive phrase in a free answer.
- **Sources:** DG, adjective declension [I]; PD B1 (placement to verify, `docs/curriculum/de.md` §6 item 3) [V-doc].

### `genitive-case`
- **Form:** Articles *des* (masculine, neuter), *der* (feminine, plural); *eines*, *einer*; masculine and neuter nouns add *-s* (multi-syllable) or *-es* (one syllable, and after s-sounds: *des Hauses*); n-declension nouns take *-n* (`n-declension`). The genitive attribute follows its noun. Prepositions *wegen*, *trotz*, *während*, *statt* (*anstatt*), *innerhalb*, *außerhalb*.
- **Use:** Written and formal possession and relations; in casual speech *von* + dative replaces it and the four prepositions take the dative (`spoken-vs-written-german`).
- **Pitfalls:** All groups forget the noun *-s*. Feminine *der* confused with nominative *der*. Placing the genitive before the noun like English *'s* (only proper names do this). es, pt-BR, fr speakers use *von* everywhere (accepted in speech).
- **Teach and prove:** Transform *von* phrase to genitive, choose-the-form, reading items in formal text. One productive use = a correct genitive article plus noun ending in a written answer.
- **Sources:** PD B1 (placement to verify, `docs/curriculum/de.md` §6 item 5) [V-doc]; DG genitive [I].

### `n-declension`
- **Form:** Weak masculine nouns add *-n*/*-en* in all forms except the nominative singular: *der Mensch*, *den Menschen*; *Herr* (*Herrn*, plural *Herren*), *Kollege*, *Junge*, *Kunde*, *Name* (genitive *Namens*), *Student*, *Polizist*, *Nachbar*, *Bär*. Typical groups: masculines in *-e* for people and animals, and loans in *-ent*, *-ant*, *-ist*, *-at*.
- **Use:** Purely formal, but frequent in forms of address (*Herrn* on letters).
- **Pitfalls:** All learners omit *-n* in the accusative and dative singular; over-application to strong masculines. *Herrn* vs *Herren* on envelopes.
- **Teach and prove:** Vocabulary cards flag n-nouns; typed fill-blank, choose-the-form. One productive use = a correct n-declension form in a non-nominative case.
- **Sources:** DG, schwache Maskulina [I]; PD B1 [I].

### `relative-clauses`
- **Form:** Relative pronouns in the nominative, accusative and dative = definite article forms, except dative plural *denen*. Gender and number from the antecedent; case from the role in the relative clause; finite verb last; commas around the clause. Prepositional relatives (*mit dem*), genitive *dessen*/*deren*, *was* after *alles*/*nichts*/*etwas* and *wo* for places follow in `advanced-relative-clauses` (B2), as the map's coverage row g-relative-extended places them [V-doc].
- **Use:** Defining and describing people and things; high frequency in writing.
- **Pitfalls:** Taking the case from the antecedent (all). zh-Hans speakers put the modifier before the noun (Mandarin order). hi speakers use correlatives. en speakers omit the pronoun (*the man I saw*). es, pt-BR, fr speakers use one uninflected *que*.
- **Teach and prove:** Combine-two-sentences transforms, choose-the-pronoun, typed fill-blank. One productive use = a relative clause with correct pronoun case and verb-final order in a free answer.
- **Sources:** PD B1 [I]; HB relative clauses [I]; `docs/curriculum/de.md` §5 (zh-Hans, hi) [V-doc].

### `praeteritum-narrative`
- **Form:** Weak verbs: stem + *-te*, *-test*, *-te*, *-ten*, *-tet*, *-ten* (*machte*; *-ete* after *-t*/*-d*: *arbeitete*). Strong verbs: vowel change, no ending in ich and er/sie/es (*ging*, *kam*, *sah*, *fuhr*, *gab*, *nahm*, *blieb*, *schrieb*, *fand*, *stand*). Mixed: *brachte*, *dachte*, *wusste*, *kannte*.
- **Use:** The tense of written narration, reports and news; in speech mainly *war*, *hatte*, modals and some frequent verbs (*ging*, *kam*, *gab*), more so in the north.
- **Pitfalls:** Weak endings on strong verbs (*gehte*) for all; pt-BR, es, fr speakers may map Präteritum to their imperfect and Perfekt to their preterite, an aspect split German lacks. en speakers overuse it in speech.
- **Teach and prove:** Reading stories with form recognition; typed transforms from Perfekt to Präteritum in written registers. One productive use = a correct Präteritum form in a written narrative item.
- **Sources:** PD B1 [I]; DG, strong verb classes [I]; `docs/curriculum/de.md` §5 (en) [V-doc].

### `plusquamperfekt`
- **Form:** *hatte* or *war* + participle at the end; auxiliary choice as in the Perfekt.
- **Use:** An event before another past event, typically with *nachdem* in narration.
- **Pitfalls:** Overuse as a general "distant past" (es, pt-BR speakers from *pluscuamperfecto* habits; en from *had*). Wrong auxiliary.
- **Teach and prove:** Timeline ordering, transform with *nachdem*. One productive use = a correct Plusquamperfekt in a sequence item.
- **Sources:** PD B1 [I]; DG [I].

### `als-wenn-temporal`
- **Form:** *als* (when) for a single past event or period; *wenn* for repeated events (whenever) and for present and future; *wann* only in questions, direct or indirect. All verb-final.
- **Use:** Narrating past events and habits.
- **Pitfalls:** en speakers use *wann* for *when* in statements. es, pt-BR, fr (*cuando*, *quando*, *quand*) use one word. *wenn* with a single past event.
- **Teach and prove:** Choose *als*/*wenn*/*wann*, typed narrative items. One productive use = a correct choice in a free past narrative.
- **Sources:** PD B1 [I]; HB [I].

### `temporal-conjunctions`
- **Form:** *bevor*, *nachdem*, *während*, *bis*, *seit*/*seitdem*, *sobald*, *solange* (all verb-final). Tense sequence with *nachdem*: Plusquamperfekt in the *nachdem* clause with a past main clause; Perfekt with a present main clause.
- **Use:** Ordering events in narratives and instructions.
- **Pitfalls:** *nachdem* with the same tense in both clauses (all). *während* as conjunction vs preposition (genitive). *bis* vs *bevor*.
- **Teach and prove:** Join-the-events transforms, choose the conjunction. One productive use = a correct time clause with proper tense and verb-final order.
- **Sources:** PD B1 [I]; DG [I].

### `causal-concessive-subordinators`
- **Form:** *obwohl* (concession), *da* (known reason, often fronted), *sodass* / *so* + adjective + *dass* (result), *falls* (open condition, in case); verb-final.
- **Use:** Formal-neutral reasoning and contrast; *trotzdem* is the adverb counterpart (`connector-adverbs-and-inversion`).
- **Pitfalls:** *obwohl* vs *trotzdem* order mixed. *da* misread as "there". en speakers use *weil* everywhere. *wenn* vs *falls* vs *ob*: en speakers use *wenn* for "whether" (German *ob*) [I].
- **Teach and prove:** Choose the connector, join-the-clauses. One productive use = a correct *obwohl* or *sodass* clause.
- **Sources:** PD B1 [I]; HB [I].

### `connector-adverbs-and-inversion`
- **Form:** *deshalb*, *deswegen*, *darum*, *trotzdem*, *sonst*, *außerdem*, *dann*, *danach*, *also* (therefore) occupy position 1 (or the middle field); the finite verb follows directly.
- **Use:** Linking ideas with consequence, concession, addition. Contrast with *weil*/*obwohl* (verb-final) and *denn*/*aber* (position 0).
- **Pitfalls:** en speakers keep subject before verb after the adverb. *also* = therefore, not *also* (en false friend). Comma usage.
- **Teach and prove:** Sorting connectors by order type, transforms, typed text. One productive use = a connector adverb in position 1 with the verb following.
- **Sources:** PD B1 [I]; `docs/curriculum/de.md` §5 (en) [V-doc].

### `zu-infinitive`
- **Form:** *zu* + infinitive at the end of the clause after verbs (*versuchen*, *anfangen*, *vergessen*, *hoffen*), adjectives (*es ist wichtig*) and nouns (*Lust*, *Zeit*); in separable verbs *zu* goes between prefix and stem (*anzurufen*). No *zu* after modals, *werden*, *lassen*, *sehen*, *hören*, *gehen* + infinitive.
- **Use:** Compact complements when the subject is shared. Extended *zu*-infinitive groups are comma-marked (`comma-rules`).
- **Pitfalls:** *zu* after modals (en "to" transfer). *zu* before the separable prefix. es, pt-BR, fr speakers use *um zu* generally (from *para*, *pour*).
- **Teach and prove:** Transform into a *zu*-clause, choose *zu* or no *zu*. One productive use = a correct *zu*-infinitive (including a separable verb) in a free answer.
- **Sources:** PD B1 [I]; DG infinitive constructions [I].

### `purpose-um-zu-and-damit`
- **Form:** *um* ... *zu* + infinitive when the subjects are the same; *damit* + verb-final clause when different (also possible when the same). *ohne* ... *zu*, *(an)statt* ... *zu*.
- **Use:** Purpose, and doing something without or instead of something else.
- **Pitfalls:** *für* + infinitive (es *para*, pt-BR *para*, fr *pour*, en *for*) by all those groups. *damit* confused with the adverb *damit* (with it).
- **Teach and prove:** Choose *um zu*/*damit* by subject match, typed transforms. One productive use = a correct purpose clause in a free answer.
- **Sources:** PD B1 [I]; HB [I].

### `konjunktiv-ii-present`
- **Form:** *würde* + infinitive for most verbs; own forms for *sein* (*wäre*), *haben* (*hätte*), modals (*könnte*, *müsste*, *dürfte*, *sollte*, *wollte*, *möchte*), and in writing a few strong verbs (*käme*, *ginge*, *wüsste*, *gäbe*, *bräuchte*).
- **Use:** Unreal conditions with *wenn* (Konjunktiv II in both clauses), wishes (*wenn* ... *doch*, *ich wünschte*), advice (*an deiner Stelle*, *sollte*), polite requests. German has no subjunctive triggered by emotion, wish or doubt after *dass*; Konjunktiv I after *dass* in reported speech comes at B2 (`konjunktiv-i-reported-speech`) [I].
- **Pitfalls:** fr speakers put the imperfect indicative (*si* + imparfait) in the *wenn* clause; es and pt-BR speakers map their imperfect subjunctive (*si tuviera*, *se tivesse*) onto Präteritum forms and drop the umlaut (*hatte* for *hätte*); es, pt-BR and fr speakers may put a subjunctive after *dass* for emotion or wish [I]. en speakers use *würde* in the *wenn* clause (common in speech, accepted) and mix *would* with *will*. Missing umlauts (*hatte*/*hätte*).
- **Teach and prove:** Transform real to unreal conditions, wish items, advice scenes. One productive use = a correct unreal condition or wish in a free answer.
- **Sources:** PD B1 [I]; DG Konjunktiv II [I]; `docs/curriculum/de.md` §5 (es, fr) [V-doc].

### `passive-werden`
- **Form:** *werden* + past participle (present *wird gemacht*, Präteritum *wurde gemacht*); agent with *von* + dative (*durch* + accusative for means); subjectless passive with *es* in position 1 or no subject (*hier wird* + participle).
- **Use:** Processes where the agent is unknown or unimportant: instructions, news, notices, descriptions of procedures. Perfekt passive (*worden*) and the state passive come later.
- **Pitfalls:** Using *sein* instead of *werden* (en, es, pt-BR, fr: *be*, *ser*, *ser*, *être*), which gives the state passive. Agent with *bei* or *durch* confused. Confusing passive *werden* with future (`werden-functions`).
- **Teach and prove:** Transform active to passive, reading notices, choose *werden*/*sein*. One productive use = a correct present or Präteritum passive in a free answer.
- **Sources:** PD B1 [I]; HB passive types [I].

### `werden-functions`
- **Form:** *werden* + noun or adjective = become; *werden* + infinitive = future or assumption; *werden* + participle = passive; Konjunktiv II *würde* (`konjunktiv-ii-present`).
- **Use:** Reading comprehension: identify which *werden* by its complement at the end.
- **Pitfalls:** en speakers read *werden* as *will* everywhere; *bekommen* vs *become* false friend.
- **Teach and prove:** Classify the *werden* in context; meaning choice. Mostly recognition; one productive use = a correct use of one function chosen by meaning in a free answer.
- **Sources:** DG *werden* [I]; PD B1 [I].

### `indirect-questions`
- **Form:** *ob* for yes/no questions, W-word for open ones; verb at the end; question mark only if the main clause is a question.
- **Use:** Polite questions (*Können Sie mir sagen*, *Wissen Sie*), reporting questions, expressing uncertainty.
- **Pitfalls:** V2 order after the W-word (all). *wenn* for *ob* (en *if*, also colloquial errors). fr *si* and es/pt-BR *si*/*se* map to both *ob* and *wenn*.
- **Teach and prove:** Transform direct to indirect, polite request scene. One productive use = a correct indirect question with *ob* or a W-word.
- **Sources:** PD B1 [I]; HB [I].

### `prepositional-object-verbs`
- **Form:** Verb + fixed preposition + case: *warten auf* (acc.), *sich freuen auf* (acc., future) and *über* (acc., present/past), *denken an* (acc.), *sich interessieren für*, *sich kümmern um*, *Angst haben vor* (dat.), *teilnehmen an* (dat.), *sprechen über*/*mit*, *sich erinnern an* (acc.), *bitten um*, *fragen nach*. With two-way prepositions the case is fixed by the verb.
- **Use:** Very frequent; learnt as units with case.
- **Pitfalls:** Translating the preposition from the L1 (en *wait for* > *für*; es *pensar en* > *in*; fr *penser à* > *zu*). Wrong case after *auf*/*über*.
- **Teach and prove:** Verb + preposition flashcards, choose the preposition, typed fill-blank. One productive use = a prepositional verb with correct preposition and case.
- **Sources:** HB, verbs with prepositional objects [I]; PD B1 [I].

### `da-and-wo-compounds`
- **Form:** *da(r)-* + preposition for things and ideas (*darauf*, *damit*, *daran*, *darüber*), *wo(r)-* for questions (*worauf*, *womit*); *-r-* before vowels. For people: preposition + pronoun (*auf ihn*, *auf wen*). Forward-pointing *da*-compounds before a *dass* or *zu* clause.
- **Use:** Referring back to prepositional objects; asking about them.
- **Pitfalls:** Preposition + *es*/*das* for things (en *on it*). *da*-compound for people. Forgetting the forward-pointing compound.
- **Teach and prove:** Replace-the-object transforms, choose between *darauf* and *auf ihn*. One productive use = a correct *da*- or *wo*-compound in a free answer.
- **Sources:** HB [I]; DG [I].

### `dative-reflexives`
- **Form:** When the verb has an accusative object, the reflexive is dative: *mir*, *dir*, *sich*, *uns*, *euch*, *sich* (only 1st and 2nd singular differ from the accusative). Body care (*sich die Hände waschen*) and *sich* + dative with *vorstellen*, *wünschen*, *ansehen*, *merken*, *leisten*.
- **Use:** Body parts take the definite article with a dative reflexive, not a possessive.
- **Pitfalls:** *mich* for *mir* (all). en speakers use possessives with body parts. *sich vorstellen* (introduce oneself, accusative) vs *sich* + dative + *vorstellen* (imagine).
- **Teach and prove:** Choose *mich*/*mir*, routine and wishes items. One productive use = a correct dative reflexive in a free answer.
- **Sources:** PD B1 [I]; HB [I].

### `positional-verb-pairs`
- **Form:** Placing (weak, transitive, accusative after two-way prepositions): *stellen*, *legen*, *setzen*, *hängen* (*hängte*, *gehängt*). Position (strong, intransitive, dative): *stehen* (*stand*, *gestanden*), *liegen* (*lag*, *gelegen*), *sitzen* (*saß*, *gesessen*), *hängen* (*hing*, *gehangen*). Upright vs lying flat drives *stellen*/*legen*.
- **Use:** Describing where things are and where one puts them. In southern Germany, Austria and Switzerland the position verbs take *sein* in the Perfekt (accepted).
- **Pitfalls:** All learners use *setzen*/*legen*/*stellen* interchangeably or use *machen*/*tun* (en *put*, es *poner*, pt-BR *pôr*, fr *mettre*). Case mismatch with the verb class.
- **Teach and prove:** Picture scenes with choose-the-verb and case, typed fill-blank. One productive use = a correct verb and case pair in a free answer.
- **Sources:** PD B1 [I]; regional auxiliary, `docs/curriculum/de.md` Variety [V-doc].

### `midfield-word-order`
- **Form:** Middle field tendencies: pronouns before nouns; with pronouns, accusative before dative; with nouns, dative before accusative; adverbials temporal before causal before modal before local (TeKaMoLo); *nicht* before the element it negates, or late for sentence negation.
- **Use:** Default unmarked order; deviations mark focus.
- **Pitfalls:** en speakers put place before time (*manner-place-time* in English). zh-Hans speakers' time-early order helps. Placing *nicht* too early.
- **Teach and prove:** Tile ordering, choose the natural order. One productive use = a clause with two adverbials or two objects in natural order.
- **Sources:** DG topological fields [I]; `docs/curriculum/de.md` §5 (en, zh-Hans) [V-doc].

### `two-part-conjunctions`
- **Form:** *entweder* ... *oder*, *weder* ... *noch*, *sowohl* ... *als auch*, *nicht nur* ... *sondern auch*, *zwar* ... *aber*; *entweder* can be in position 0 or 1.
- **Use:** Structured listing and contrast in writing and speech.
- **Pitfalls:** Double negation with *weder* ... *noch* (es, pt-BR, fr, hi speakers add *nicht*). *sowohl* ... *wie auch* is a valid variant [I].
- **Teach and prove:** Combine statements, choose the pair. One productive use = a correct two-part connector in a free answer.
- **Sources:** PD B1 [I]; DG [I].

### `lassen-constructions`
- **Form:** *lassen* (*lässt*, *ließ*, *gelassen*) + bare infinitive at the end; Perfekt with double infinitive (*hat* ... *machen lassen*, recognised).
- **Use:** Having something done, allowing, leaving (something somewhere); *sich* + *lassen* for possibility (*das lässt sich* + infinitive, B2).
- **Pitfalls:** *zu* after *lassen*. en speakers use *haben* or *bekommen* for causative. Participle *gelassen* in the Perfekt with an infinitive.
- **Teach and prove:** Service scenes (hairdresser, repair), choose-the-form. One productive use = a correct *lassen* + infinitive.
- **Sources:** PD B1 [I]; HB [I].

### `adjectival-nouns`
- **Form:** Nouns from adjectives and participles keep adjective endings: *der Deutsche*/*ein Deutscher*, *der*/*die Bekannte*, *Erwachsene*, *Angestellte*, *Verwandte*; neuter abstract *das Gute*, *etwas Neues*, *nichts Besonderes*. Infinitives as neuter nouns: *das Lesen*, *beim Kochen*.
- **Use:** Common for people categories and abstract ideas.
- **Pitfalls:** Declining as a normal noun (*ein Deutsche*). Lower case for *etwas Neues*. *beim* + nominalised infinitive vs en *-ing*.
- **Teach and prove:** Choose-the-ending, typed fill-blank. One productive use = a correctly declined adjectival noun.
- **Sources:** DG [I]; PD B1 [I].

### `possessive-and-demonstrative-pronouns`
- **Form:** Standalone possessives with strong endings: *meiner*, *meine*, *meins* (*meines*); *einer*, *eine*, *eins*; *keiner*, *keine*, *keins*. Demonstrative *der*, *die*, *das* as pronouns, with genitive *dessen*, *deren* and dative plural *denen* (demonstrative use only here; their relative use is `advanced-relative-clauses`, B2); *derselbe*, *derjenige*; interrogatives *welcher* and *was für ein*.
- **Use:** Avoiding repetition; demonstrative *der*/*die* in speech for emphasis or reference to people (colloquial for *er*/*sie*). *dessen*/*deren* resolve ambiguity.
- **Pitfalls:** *mein* without ending standing alone (all). *welcher* vs *was für ein* (which vs what kind of). Demonstrative *der* for people can sound rude if stressed [I].
- **Teach and prove:** Replace-the-noun transforms, choose-the-form. One productive use = a correct standalone possessive or *einer*/*keiner*.
- **Sources:** DG pronouns [I]; added in the completeness pass, `docs/curriculum/de.md` header [V-doc].

### `hin-and-her-direction`
- **Form:** *hin* (away from the speaker), *her* (towards); *wohin*, *woher*; separable prefixes *hinfahren*, *herkommen*; compounds *herein*, *hinaus*, *herunter*, *hinauf*; colloquial clipped forms *rein*, *raus*, *rauf*, *runter*, *rüber* (direction-neutral).
- **Use:** Direction relative to the speaker; colloquial forms dominate speech.
- **Pitfalls:** Confusing *hin*/*her* (all). Splitting *wohin* (*wo* ... *hin*) is colloquial. Writing clipped forms with apostrophes.
- **Teach and prove:** Perspective pictures with choose *hin*/*her*, recognition of clipped forms. One productive use = a correct *hin*/*her* form in a free answer.
- **Sources:** DG [I]; added in the completeness pass, `docs/curriculum/de.md` header [V-doc].

### `irgend-indefinites`
- **Form:** *irgendein* (declined like *ein*, pronoun *irgendeiner*), *irgendwer*, *irgendwas*, *irgendwo*, *irgendwann*, *irgendwie*, *irgendwohin*.
- **Use:** An unspecified or any one; often implies indifference.
- **Pitfalls:** Writing *irgend* separately; missing endings on *irgendein*. en *any* in negations corresponds to *kein*, not *irgendein*.
- **Teach and prove:** Choose-the-form, meaning items. One productive use = a correct *irgend-* form in a free answer.
- **Sources:** DG [I]; added in the completeness pass, `docs/curriculum/de.md` header [V-doc].

### `comma-rules`
- **Form:** Comma always around subordinate and relative clauses (including before *dass*, *weil*, *ob*); between main clauses unless joined by *und*/*oder* (then optional); no comma before *und*/*oder* in a list; commas around insertions and appositions. Under the 2024 rules, *zu*-infinitive groups count as non-finite subordinate clauses: extended *zu*-infinitives must be set off by a comma, and a bare *zu*-infinitive takes a comma when read as clause-equivalent (no comma when read as a phrase).
- **Use:** German commas are grammatical, not prosodic.
- **Pitfalls:** en, es, pt-BR, fr writers omit the comma before *dass* and relative clauses, and add one after a fronted adverbial. zh-Hans writers use the enumeration comma conventions of Chinese. Old rules (pre-2024) treated many infinitive commas as optional; older materials differ.
- **Teach and prove:** Insert-the-comma items, graded typed writing with comma feedback. One productive use = a typed text with correct commas around a subordinate clause.
- **Sources:** Rat für deutsche Rechtschreibung, *Amtliches Regelwerk* 2024, overview of changes, § 73 "Infinite Nebensätze (neue Regel)", rechtschreibrat.com/DOX/RfdR_Amtliches-Regelwerk_2024_UeberblickAenderungen.pdf, read 9 December 2026 [V]; other comma rules [I].

### `work-and-study-vocab`
- **Form:** *Arbeit*, *Stelle*, *Job*, *Bewerbung*, *Lebenslauf*, *Vorstellungsgespräch*, *Ausbildung* (dual vocational training), *Praktikum*, *Gehalt*, *Kollege* (n-noun), *Grundschule*, *Gymnasium*, *Realschule*, *Gesamtschule*, *Universität*/*Hochschule*, *Abitur*. Band: band 4 (ranks 2,001–3,000) primary; overflow 3,001–5,000, at most 20% of a lesson's new words [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** Applications, describing work and education.
- **Pitfalls:** *Gymnasium* (school) for en speakers; *Chef* (boss); *studieren* only for university; *Ausbildung* has no direct L1 equivalent. School-type names differ in Austria and Switzerland (*Matura*).
- **Teach and prove:** CV reading, job-ad scenes, typed answers. One productive use = a work or study term used correctly in context.
- **Sources:** Goethe-Zertifikat B1 word list ("circa 2400 lexikalische Einheiten") [V Goethe-Zertifikat B1 Wortliste, goethe.de/pro/relaunch/prf/de/Goethe-Zertifikat_B1_Wortliste.pdf, read 2026-12-09]; school types [I].

### `technology-internet-vocab`
- **Form:** *Handy*, *Smartphone*, *Laptop*, *App*, *Konto*, *Passwort*, *herunterladen*/*downloaden*, *hochladen*, *WLAN*, *Akku*, *Link*, *E-Mail* (feminine; *das* in parts of the south and Austria [I]); loans take German verb morphology (*gepostet*, *gelikt*/*geliked*). Band: band 4 (ranks 2,001–3,000) primary; overflow 3,001–5,000, at most 20% of a lesson's new words [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** Devices, accounts, online services.
- **Pitfalls:** Gender of English loans; *Handy* false friend; participle spelling of English verbs: the 2024 rules allow both *gelikt* and *geliked* in uninflected use.
- **Teach and prove:** Device and app scenes, choose-the-article. One productive use = a tech noun with correct article or a loan verb with correct morphology.
- **Sources:** Rat für deutsche Rechtschreibung 2024 overview (English verbs: *gelikt*/*geliked*), read 9 December 2026 [V]; B1 list [V-doc].

### `housing-vocab`
- **Form:** *Miete*, *Kaltmiete*, *Warmmiete*, *Nebenkosten*, *Kaution*, *Vermieter*, *Mieter*, *WG* (*Wohngemeinschaft*), *Zimmer*, *qm*, *ZKB* (*Zimmer, Küche, Bad*), *Hausordnung*, *Nachbar*. Band: band 4 (ranks 2,001–3,000) primary; overflow 3,001–5,000, at most 20% of a lesson's new words [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** Flat-hunting, rental ads, talking to landlords and neighbours.
- **Pitfalls:** Ad abbreviations. *Kaution* vs en *caution*. *Nachbar* as n-noun (`n-declension`).
- **Teach and prove:** Rental-ad reading, scene with a landlord. One productive use = a housing term used correctly in a scene.
- **Sources:** B1 list [V-doc via `docs/curriculum/de.md` §3]; RC housing domain [I].

### `everyday-admin-vocab`
- **Form:** *Anmeldung*, *Bürgeramt*, *Meldebescheinigung*, *Aufenthaltstitel*, *Krankenversicherung*, *Konto eröffnen*, *Formular*, *Antrag*, *Unterschrift*, *Frist*, *Bescheid*, *Termin*. Band: band 4 (ranks 2,001–3,000) primary; overflow 3,001–5,000, at most 20% of a lesson's new words [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** Registering an address, permits, insurance, banks, official letters.
- **Pitfalls:** Nominal style of official letters; *Termin* vs *Frist*; compound decoding.
- **Teach and prove:** Reading official letters and forms, scene at an office. One productive use = a correctly completed form or admin request.
- **Sources:** RC administrative domains [I]; B1 list [V-doc via `docs/curriculum/de.md` §3].

### `false-friends`
- **Form:** Keyed by native language. en: *also*, *bekommen*, *Gift*, *eventuell*, *aktuell*, *Chef*, *Handy*, *sympathisch*, *Rock*, *Mantel*, *brav*. es: *Karte* (card, ticket, map; es *carta* is a letter), *Rente* (pension; es *renta* is income), *Konkurrenz* (competition), *eventuell* (possibly), *aktuell* (current). pt-BR: *eventuell*, *aktuell*, *Rente*; and *Pasta* = pasta (the dish), *Zahnpasta* = toothpaste, while pt *pasta* also means folder (German *Ordner*, *Mappe*) [I]. fr: *Bibliothek* (library) vs *librairie* (bookshop: *Buchhandlung*), *Parole* (slogan, password; fr *parole* is speech), *eventuell*, *aktuell*. hi learners who know English: the en list. zh-Hans: few true false friends; loanword traps are English-based. Band: pairs chosen among ranks 1–5,000, keyed by native language [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** Avoiding meaning errors in reading and production.
- **Pitfalls:** As listed, by native language.
- **Teach and prove:** Per-native-language decks; meaning-choice items. One productive use = a false friend used in its German meaning in a free answer.
- **Sources:** en list from `docs/curriculum/de.md` §5 [V-doc]; other entries [I] (verify each against a dictionary before content).

### `separable-prefix-meanings`
- **Form:** *an-* (contact, start: *anfangen*, *anmachen*), *auf-* (open, up: *aufmachen*, *aufstehen*), *aus-* (out, off: *ausmachen*, *aussteigen*), *ein-* (in: *einsteigen*), *mit-* (along: *mitkommen*), *vor-* (before, forward: *vorbereiten*), *zu-* (closed, towards: *zumachen*), *ab-* (away, off: *abfahren*), *zurück-*, *weg-*, *los-*. Band: the separable verbs of ranks 1–3,000, grouped by particle [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** Guessing meanings of unknown separable verbs.
- **Pitfalls:** Over-literal guesses (*aufhören* = stop). Confusing separable and inseparable homographs (*übersetzen*, `variable-prefix-stress` B2).
- **Teach and prove:** Prefix-meaning matching, guess-the-verb reading. One productive use = a correct prefix chosen for a meaning in a free answer.
- **Sources:** DG word formation, Partikelverben [I].

### `sentence-stress-and-rhythm`
- **Form:** Stress-timed rhythm; main sentence accent on new or contrastive information, typically late in the clause; weak forms of articles, pronouns and auxiliaries (*'n*, *'s*, *hab'*).
- **Use:** Natural delivery and comprehension of fast speech.
- **Pitfalls:** es, pt-BR, fr, hi speakers use syllable-timed rhythm; zh-Hans speakers use tone. Equal stress on every word.
- **Teach and prove:** Listening for accent placement, Say-it with feedback (not strictly scored). Recognition plus feedback; productive use is not scored.
- **Sources:** DA [I]; `docs/curriculum/de.md` §4 [V-doc].

### `connected-speech-reductions`
- **Form:** Merged forms (*haste*, *willste*, *gibt's*, *'nen*, *'ne*), dropped final *-e* (*ich hab*), *-en* assimilation, *nich*, *is*.
- **Use:** Understanding natural speech and media.
- **Pitfalls:** Learners not recognising words; overusing reductions in writing.
- **Teach and prove:** Listening items only; recognition only (`docs/curriculum/de.md` B1 note).
- **Sources:** DA [I]; recognition-only judgement, `docs/curriculum/de.md` §2 B1 [V-doc].

### `intonation-patterns`
- **Form:** Terminal fall in statements and commands; level or rising continuation in lists and before a following clause; rising echo questions.
- **Use:** Signalling finality, continuation and incredulity.
- **Pitfalls:** en speakers' uptalk in statements; zh-Hans tonal interference.
- **Teach and prove:** Listening identification, Say-it with feedback (not scored). Productive use not scored.
- **Sources:** DA [I]; `docs/curriculum/de.md` §4 [V-doc].

### `modal-particles`
- **Form:** Unstressed *doch*, *ja*, *mal*, *denn*, *eben*, *halt*, *schon*, *wohl* in the middle field, after pronouns and before the rheme. *denn* only in questions, *mal* mainly in requests.
- **Use:** Attitude: *ja* (shared knowledge), *doch* (reminder, insistence), *denn* (interest in questions), *eben*/*halt* (resignation, that's how it is; *halt* more southern), *schon* (concession or reassurance), *wohl* (assumption).
- **Pitfalls:** Learners from all six native languages lack equivalents and either omit particles (sounding brusque) or translate them literally. Stressing them changes meaning. Placing them in position 1.
- **Teach and prove:** Match particle to attitude, choose the particle in short dialogues, listening. One productive use = a particle used with a fitting attitude in a scene.
- **Sources:** HW modal particles [I]; placement `docs/curriculum/de.md` §6 item 4 [V-doc].

### `spoken-fillers`
- **Form:** *äh*, *ähm*, *also*, *na ja*, *genau*, *ne*, *gell* (south, Austria), *oder* (Swiss tag), *sozusagen*, *irgendwie*.
- **Use:** Buying time, signalling agreement or seeking it.
- **Pitfalls:** L1 fillers (en *like*, es *este*, pt-BR *tipo*, fr *euh*) carried over.
- **Teach and prove:** Listening recognition, scene use. One productive use = a fitting filler or tag in a spoken scene.
- **Sources:** HW [I]; regional tags, VWB [I].

### `idioms`
- **Form:** High-frequency idioms as units, with register labels (e.g. *Daumen drücken*, *keine Ahnung*, *ins Fettnäpfchen treten*, *Schwein haben*).
- **Use:** Everyday conversation; teach meaning and register.
- **Pitfalls:** Literal translation in both directions; overuse of colloquial idioms in formal contexts.
- **Teach and prove:** Meaning-choice, matching, recognition first. One productive use = an idiom used in a fitting scene.
- **Sources:** Idiom selection to be taken from a frequency source (file 4) [I].

### `sequencing-a-story`
- **Form:** *zuerst*, *dann*, *danach*, *später*, *schließlich*, *am Ende*, *plötzlich*; time clauses (`temporal-conjunctions`); Perfekt in speech, Präteritum in writing.
- **Use:** Telling a story or a film plot in order.
- **Pitfalls:** V2 after sequencing adverbs; tense mixing.
- **Teach and prove:** Order picture events, retell (typed or spoken). One productive use = a story turn with a sequencer and correct tense and order.
- **Sources:** CEFR via `docs/curriculum/can-do.md` [V-doc].

### `expressing-opinion`
- **Form:** *ich finde*, *ich glaube*, *ich denke*, *meiner Meinung nach* (then V2: verb follows), *ich bin der Meinung, dass*; asking *was hältst du von*.
- **Use:** Giving and asking for opinions with reasons.
- **Pitfalls:** *meiner Meinung nach* followed by subject first (en). *ich denke* overused (en). *halten von* vs *denken an*.
- **Teach and prove:** Opinion scenes, typed short opinion with reason. One productive use = an opinion with reason and correct word order.
- **Sources:** CEFR via `docs/curriculum/can-do.md` [V-doc].

### `cause-and-consequence`
- **Form:** *weil*, *da* (verb-final), *denn* (position 0), *deshalb*, *deswegen* (position 1 + verb), *sodass*.
- **Use:** Reasons and results with the right order for each connector.
- **Pitfalls:** Mixing order types (see `everyday-connectors`).
- **Teach and prove:** Rewrite with a different connector. One productive use = a cause or result clause with correct order.
- **Sources:** CEFR via `docs/curriculum/can-do.md` [V-doc].

### `complaints-and-problems`
- **Form:** *leider*, *funktioniert nicht*, *kaputt*, *sich beschweren über*, *reklamieren*, *Könnten Sie*, *ich hätte gern*, indirect questions.
- **Use:** Shops, offices, rented flats; polite but firm.
- **Pitfalls:** Too direct (en, zh-Hans) or too indirect; *sich beschweren* preposition.
- **Teach and prove:** Complaint scene. One productive use = a polite complaint with a request for a solution.
- **Sources:** CEFR via `docs/curriculum/can-do.md` [V-doc].

### `hopes-plans-ambitions`
- **Form:** *vorhaben*, *planen*, *hoffen* + *zu*-infinitive, *Traum*, *Ziel*, *würde gern*, *wenn* + Konjunktiv II, future with *werden*.
- **Use:** Talking about hopes, plans and dreams.
- **Pitfalls:** *zu* omitted or added after modals; *wollen* as future.
- **Teach and prove:** Plans scene, typed paragraph. One productive use = a plan or wish with a correct *zu*-infinitive or Konjunktiv II.
- **Sources:** CEFR via `docs/curriculum/can-do.md` [V-doc].

### `online-comments-and-replies`
- **Form:** Reactions, agreement and disagreement markers, *@* replies, clarification questions with *meinen*, *Danke für*.
- **Use:** Commenting on posts about experiences, asking for clarification.
- **Pitfalls:** Register mismatch; *du* is standard in most online communities.
- **Teach and prove:** Reply-to-a-post items. One productive use = a fitting typed reply with a reason or question.
- **Sources:** CEFR via `docs/curriculum/can-do.md` [V-doc].

### `summarising-a-short-text`
- **Form:** *Im Text geht es um*, *der Text handelt von*, *laut*, *dass*-clauses, Präteritum or present for summaries.
- **Use:** Passing on the information in a short text.
- **Pitfalls:** Copying sentences; *handeln von* vs *handeln* (to act, trade).
- **Teach and prove:** Read and summarise in two or three sentences (typed). One productive use = a summary with the main point and correct structure.
- **Sources:** CEFR mediation via `docs/curriculum/can-do.md` [V-doc].

### `checking-understanding`
- **Form:** *wie bitte*, *wiederholen* in a Konjunktiv II request (*könnten Sie*), *richtig verstanden* + *dass*-clause, *meinen Sie* + noun, *also* to introduce a repeat-back, repeating back with *dass*.
- **Use:** Confirming details and asking for repetition.
- **Pitfalls:** *Was?* alone sounds rude; *Bitte?* is polite.
- **Teach and prove:** Listening scenes with gaps to clarify. One productive use = a clarification request that fits the situation.
- **Sources:** CEFR via `docs/curriculum/can-do.md` [V-doc].

### `informal-go-between`
- **Form:** *er sagt, dass*, *sie meint*, *sie fragt, ob*, switching *du*/*Sie* by addressee.
- **Use:** Relaying what one person says to another.
- **Pitfalls:** Person and pronoun shifts (*ich* > *er*); word order after *ob*/*dass*.
- **Teach and prove:** Three-way mediation scenes. One productive use = a correctly relayed message with pronoun shift.
- **Sources:** CEFR mediation via `docs/curriculum/can-do.md` [V-doc].

### `formal-register`
- **Form:** *Sehr geehrte Frau* + surname, *Sehr geehrter Herr* + surname, *Sehr geehrte Damen und Herren*; closing *Mit freundlichen Grüßen* (no comma after it); capitalised *Sie*, *Ihr*, *Ihnen*; first word after the salutation comma lower case; subject line (*Betreff*).
- **Use:** Formal emails and letters to offices, landlords, employers.
- **Pitfalls:** *Liebe* in formal letters; capitalising the first word after the salutation (en); comma after the closing (en). *Herrn* in addresses (`n-declension`).
- **Teach and prove:** Write a short formal email; choose salutation and closing. One productive use = a formal email with correct salutation, closing and *Sie* forms.
- **Sources:** DIN 5008 letter conventions [I]; RdR [I].

### `spoken-vs-written-german`
- **Form:** Perfekt in speech vs Präteritum in writing; dative after *wegen* in casual speech; main-clause order after *weil* in casual speech; dropped *-e* in *ich hab*, *ich geh*; *was* for *etwas*.
- **Use:** Recognising the norms of each mode and choosing the written form in writing tasks.
- **Pitfalls:** Learners from all native languages copy speech forms into formal writing, or speak in written style.
- **Teach and prove:** Classify forms as spoken or written; rewrite casual to written. One productive use = a correct rewrite into written norms.
- **Sources:** DG on spoken German [I]; `docs/curriculum/de.md` judgement [V-doc].

### `austrian-swiss-standard-features`
- **Form:** Swiss *ss* for *ß*; Perfekt with *sein* for *stehen*, *liegen*, *sitzen*; lexical variants (VWB); southern pronunciations (voiceless *s*, *-ig* as [ɡ̊], alveolar *r*).
- **Use:** Recognition and acceptance in grading; not production targets.
- **Pitfalls:** Marking these as errors; treating them as dialect.
- **Teach and prove:** Recognition items; the grader accepts these forms. Recognition only (accepted in answers); counts for level-up only after FE-21 (map §6 item 11).
- **Sources:** VWB [I]; Ammon 1995 [I]; `docs/curriculum/de.md` Variety [V-doc].

## B2

### `passive-tenses-and-modals`
- **Form:** Perfekt passive *sein* + Partizip II + *worden* (short *worden*, never *geworden*, in the passive); Plusquamperfekt *war* + Partizip II + *worden*; Futur passive *werden* + Partizip II + *werden*; the passive infinitive (Partizip II + *werden*) after a modal, with the modal finite (*muss*, *kann*, *soll*) and, in the Perfekt, *hat* + passive infinitive + modal infinitive (double infinitive). In subordinate clauses the finite verb goes last, except for the double-infinitive case (`double-infinitive`).
- **Use:** Reports, news and instructions put the action, not the agent, in focus; the modal passive is the standard way to state obligations and possibilities in rules and manuals. The agent, when named, takes *von* + dative (a person or cause) or *durch* + accusative (a means or intermediary).
- **Pitfalls:** *geworden* for *worden* (all learners; English speakers because "become" has one participle). *haben* as the passive auxiliary (es, pt-BR, fr speakers transfer *haber*/*ter*/*avoir* patterns). Mixing up the state passive and the process passive in the past (en "was closed" maps onto both; see `zustandspassiv`). zh and hi speakers drop the final *werden* of the modal passive.
- **Teach and prove:** Choose-the-form (*worden* vs *geworden*, *ist* vs *hat*), transform active to passive across tenses, typed fill-blank of the verb cluster, translate from the native language. One productive use: a correct Perfekt or modal passive verb cluster (auxiliary, participle, *worden* or *werden*) produced in a transform or free answer.
- **Sources:** Helbig & Buscha, *Deutsche Grammatik*, chapter on the passive [I]; Duden vol. 4, passive (Vorgangspassiv) [I]; Profile deutsch B2 grammar inventory [I]; map `de.md` B2 table [V-doc].

### `zustandspassiv`
- **Form:** *sein* + Partizip II (present *ist geöffnet*, past *war* + Partizip II); Perfekt *ist* + Partizip II + *gewesen* (rare). Formed from transitive verbs whose action leaves a result; not from verbs without a resulting state (*lieben*, *sehen*).
- **Use:** Describes the state that results from an action (the shop is open, the form is filled in), where the process passive (*wird*, *wurde*) describes the action itself. Signs, notices and descriptions of states use it heavily.
- **Pitfalls:** English speakers translate every "is/was + past participle" with *sein* and so turn processes into states, or the reverse. es and pt-BR speakers have a helpful parallel (*estar* + participle vs *ser* + participle; pt *estar* vs *ser*), but must not use *sein* for every *estar*. fr speakers have one ambiguous form (*est fermé*) and need the contrast taught explicitly. Learners also form it from verbs that leave no result.
- **Teach and prove:** Contrast pairs in choose-the-form (*wird* vs *ist* + participle for an action vs a result), picture-based state description, transform from process to state. One productive use: choosing and forming the state passive correctly for a described result.
- **Sources:** Duden vol. 4, Zustandspassiv [I]; Helbig & Buscha, passive chapter, *sein*-Passiv [I]; map `de.md` B2 table and §5 Spanish notes [V-doc].

### `passive-alternatives`
- **Form:** *man* + active verb (third person singular; object forms *einen*, *einem*); *sich lassen* + infinitive (possibility); *sein* + *zu* + infinitive (possibility or necessity); adjectives in *-bar* (*machbar*, *lesbar*) and *-lich* (*verständlich*, *erhältlich*) from transitive verbs; *bleiben* + *zu* + infinitive; colloquial *gehören* + Partizip II (necessity, regional).
- **Use:** These avoid a heavy *werden* passive and add a modal meaning: *sich lassen* and *-bar* say "can be done", *sein zu* says "can" or "must" depending on context. *man* is the everyday spoken choice; *sein zu* and *-bar* belong to written and official German.
- **Pitfalls:** Reading *sein zu* as only possibility or only necessity (all learners; context decides). Using *-bar* with intransitive verbs. English speakers translate "one" literally into a formal-sounding *man* (it is neutral in German) or use *du* for generic "you" in formal writing. es and pt-BR speakers try a reflexive passive with *sich* modelled on *se*, which German does not have except in *sich lassen* and a few middle constructions.
- **Teach and prove:** Transform a passive into each alternative, choose-the-form with modal meaning given, word-building drill for *-bar*. One productive use: a correct *sich lassen* or *sein zu* construction, or a correct *-bar* adjective, in a transform item.
- **Sources:** Duden vol. 4, Passivparaphrasen [I]; Helbig & Buscha, Konkurrenzformen des Passivs [I].

### `konjunktiv-ii-past`
- **Form:** *hätte* or *wäre* (Konjunktiv II of the auxiliary, chosen as in the Perfekt) + Partizip II; with a modal, *hätte* + infinitive + modal infinitive (`double-infinitive`). The same form serves both the if-clause and the main clause. *würde* + Partizip II + *haben/sein* exists but is rare and heavy.
- **Use:** Unreal past conditions, regrets, reproaches and missed alternatives; with *fast* or *beinahe* for something that almost happened. Polite past wishes and reproaches use it with modal particles (*doch*, *bloß*).
- **Pitfalls:** English speakers build "would have" as *würde ... haben*. es, pt-BR and fr speakers use different forms in the two clauses (pluperfect subjunctive vs conditional perfect), where German uses the same form twice; they also carry over the auxiliary of their own language. zh and hi speakers mark unreality with words (*if*, *then*) and leave the verb in the indicative.
- **Teach and prove:** Transform a real past into an unreal past, regret prompts, typed fill-blank of the auxiliary, translate. One productive use: a correct *hätte/wäre* + participle form with the right auxiliary in an unreal past.
- **Sources:** Profile deutsch B2 grammar inventory [I]; Duden vol. 4, Konjunktiv II [I]; map `de.md` §5 [V-doc].

### `double-infinitive`
- **Form:** The Ersatzinfinitiv: a modal (*können*, *müssen*, *dürfen*, *sollen*, *wollen*, *mögen*) or *lassen* in a perfect tense takes the infinitive instead of the participle when it has a dependent infinitive (*hat ... machen müssen*, not *gemusst*); optional with *sehen*, *hören*, *helfen* and colloquial *brauchen*. In a subordinate clause the finite auxiliary goes before the whole verb cluster, not at the end (*dass* ... *hat* + infinitive + modal infinitive).
- **Use:** Any past or unreal past with a modal or *lassen* (*hätte ... sollen* for reproaches). In speech the Präteritum of modals (*musste*) usually avoids it, so it is commonest in the Konjunktiv II past and in writing.
- **Pitfalls:** *gemusst*, *gekonnt* with a dependent infinitive (all learners). The auxiliary placed at the very end of a subordinate clause (all learners, by analogy with the normal verb-final rule). Hindi speakers, used to verb-final order, still need the exception taught.
- **Teach and prove:** Choose-the-form (*gemusst* vs *müssen*), reorder tiles for the subordinate-clause cluster, transform Präteritum to Perfekt and to Konjunktiv II past. One productive use: a correctly ordered double-infinitive cluster in a main or subordinate clause.
- **Sources:** Duden vol. 4, Ersatzinfinitiv and verb cluster [I]; Helbig & Buscha, Modalverben [I].

### `konjunktiv-i-reported-speech`
- **Form:** Infinitive stem + *-e*, *-est*, *-e*, *-en*, *-et*, *-en*; the distinct and frequent forms are the third person singular (*habe*, *komme*, *könne*, *werde*, *müsse*) and the whole paradigm of *sein* (*sei*, *seist*, *sei*, *seien*, *seiet*, *seien*). Past: *habe/sei* + Partizip II; future: *werde* + infinitive. Where Konjunktiv I equals the indicative (most plural forms), Konjunktiv II replaces it (*hätten*, *kämen*), or *würde* + infinitive. Reported questions take *ob* or the W-word with verb-final order; reported commands take *sollen*, requests *mögen*.
- **Use:** The news marks claims as reported, not endorsed, with Konjunktiv I after verbs of saying and often for whole paragraphs without a new introducing verb. Speech mostly uses the indicative or Konjunktiv II for the same purpose. At B2 this is chiefly receptive; productive control of all persons is the C1 `konjunktiv-i-in-writing`.
- **Pitfalls:** Reading *sei* or *habe* as a command or as doubt (all learners). fr, es and pt-BR speakers expect a subjunctive after *dass* in every case and produce it where German has the indicative in speech. English, Chinese and Hindi have no reported-speech mood; learners miss that the form distances the writer.
- **Teach and prove:** Recognition items first (who is claiming this; is it the writer's view), then transform direct into reported speech in the third person singular, choose-the-form between *sei* and *ist* in a news summary. One productive use: a correct third-person Konjunktiv I form (or the right Konjunktiv II replacement) in a reported-speech transform.
- **Sources:** Profile deutsch B2 [I]; Duden vol. 4, Konjunktiv I and indirekte Rede [I]; map `de.md` B2 placement note [V-doc].

### `als-ob-clauses`
- **Form:** *als ob* or *als wenn* + verb-final clause in Konjunktiv II (Konjunktiv I in writing also occurs); the variant *als* + finite verb directly after *als* (verb-second-like order). Typical matrix verbs and phrases: *tun*, *aussehen*, *scheinen*, *sich fühlen*, *klingen*, *es ist*.
- **Use:** Unreal or hypothetical comparisons: appearance vs reality, pretending. *als* + verb is more written; *als ob* is neutral; speech often uses the indicative after *als ob*.
- **Pitfalls:** After *als*, learners keep the verb at the end (all learners). English speakers use the indicative past by analogy with "as if he was"; es, pt-BR and fr speakers carry over their imperfect subjunctive or indicative directly and need the Konjunktiv II form. Confusion with comparative *als* (than) and temporal *als* (when).
- **Teach and prove:** Choose-the-form for verb position after *als* vs *als ob*, transform with picture prompts (looks as if), typed fill-blank of the Konjunktiv II verb. One productive use: a correct *als ob* or *als*-plus-verb clause with a Konjunktiv form.
- **Sources:** Profile deutsch B2 [I]; Duden vol. 4, Vergleichssätze [I].

### `advanced-relative-clauses`
- **Form:** Preposition + relative pronoun with the case the preposition governs (dative plural *denen*); genitive relatives *dessen* (masculine and neuter antecedent) and *deren* (feminine and plural), followed by the noun without an article and with strong adjective endings; *was* after *alles*, *nichts*, *etwas*, *vieles*, *das* (pronoun), nominalised superlatives and after a whole clause; *wo* (or *in dem*) for places and times; *wo(r)-* + preposition (*worüber*, *womit*) with *was* antecedents.
- **Use:** Packs information into one sentence in writing and careful speech; genitive relatives and preposition relatives are frequent in news and reports.
- **Pitfalls:** English speakers strand the preposition at the end or drop it, and use *wessen* (interrogative) for "whose". *das* instead of *was* after *alles*, *nichts*, *etwas* (all learners; also native colloquial variation). *deren* vs *derer* confusion (*derer* is the demonstrative before a relative clause). es, pt-BR and fr speakers use one invariable relative word (*que*) and skip case agreement; zh speakers put modifiers before the noun and need practice in post-nominal clauses.
- **Teach and prove:** Combine two clauses (transform), choose-the-form among *dem/dessen/deren/was/wo*, typed fill-blank of preposition + pronoun. One productive use: a correctly declined preposition relative or genitive relative.
- **Sources:** Profile deutsch B2 [I]; Duden vol. 4, Relativsätze [I]; map `de.md` §5 [V-doc].

### `participles-as-adjectives`
- **Form:** Partizip I = infinitive + *-d* (*lachend*, *schlafend*), Partizip II (*gekocht*, *geschlossen*), both taking full adjective endings before a noun (`adjective-declension-full`). Partizip I is active and simultaneous; Partizip II of a transitive verb is passive and completed; Partizip II of a *sein*-verb (*angekommen*) is active and completed. Both can be nominalised (*der Reisende*, *die Angestellte*).
- **Use:** Shortens relative clauses in written German and news; the Partizip I also forms adverbials of manner (*lächelnd*). This is the base for `extended-participial-attributes` (C1) and for `gender-inclusive-forms` (*Studierende*).
- **Pitfalls:** Missing endings (all learners; zh and hi speakers especially). English speakers use Partizip I for every "-ing" form, including progressives and gerunds. Active vs passive meaning of Partizip II confused. Note on *-end-* forms: the ending is added after *-d*, so the *d* is kept.
- **Teach and prove:** Transform a relative clause into a participle phrase and back, choose Partizip I vs II, typed fill-blank of the adjective ending. One productive use: a correctly declined Partizip I or II before a noun.
- **Sources:** Profile deutsch B2 [I]; Duden vol. 4, Partizipien [I].

### `nominalisation`
- **Form:** Suffixes *-ung*, *-heit*, *-keit*, *-schaft* (all feminine), *-nis* (mostly neuter or feminine), *-e* (*die Größe*), stem nouns without suffix (*der Besuch*, *der Lauf*, masculine); the nominalised infinitive (*das* + capitalised infinitive, neuter); nominalised adjectives (`adjectival-nouns`). The subject or object of the verb becomes a genitive attribute or a *von* + dative phrase; a verb's prepositional object keeps its preposition (*Interesse an*).
- **Use:** Written and formal German expresses events as noun phrases, especially after prepositions (*bei*, *nach*, *vor*, *wegen*, *zur*). Recognising the verb behind each noun is the key reading skill at B2.
- **Pitfalls:** Wrong gender for suffix nouns (all learners: the suffix, not the meaning, sets the gender). Forgetting the capital letter on nominalised infinitives and adjectives. Assuming every verb has an *-ung* noun. English speakers translate "-ing" nouns with the infinitive in every case. zh and hi speakers find the genitive attribute chain hard to parse.
- **Teach and prove:** Word-building drill (verb to noun with gender), transform clause into a noun phrase, typed fill-blank of the article. One productive use: a correct nominalisation with the right gender and attribute in a transform.
- **Sources:** Duden vol. 4, Wortbildung des Substantivs [I]; Profile deutsch B2 [I].

### `genitive-prepositions-formal`
- **Form:** *innerhalb*, *außerhalb*, *aufgrund* (also *auf Grund*), *angesichts*, *(an)statt*, *infolge*, *mithilfe* (also *mit Hilfe*), *anhand*, *bezüglich*, *hinsichtlich*, *zugunsten*, *seitens*, *trotz*, *während*, *wegen*, *laut* (genitive or dative), *dank*; postposed *zufolge* takes the dative. Without an article in the plural, the genitive is invisible and the dative replaces it.
- **Use:** Written, news and official German. In speech, *wegen*, *trotz* and *während* often take the dative; learners should recognise both, write the genitive.
- **Pitfalls:** Dative after these prepositions in writing (all learners; also widespread in native speech). Misplacing *zufolge* before the noun. Forgetting the genitive *-s/-es* of masculine and neuter nouns. es and pt-BR speakers translate *a causa de*/*por causa de* with *wegen von*.
- **Teach and prove:** Choose-the-form for the article, typed fill-blank, rewrite a causal clause as a prepositional phrase. One productive use: a genitive preposition with a correctly declined noun phrase.
- **Sources:** Profile deutsch B2 [I]; Helbig & Buscha, Präpositionen mit dem Genitiv [I]; Duden vol. 4 [I].

### `je-desto`
- **Form:** *je* + comparative + verb-final clause, then *desto* or *umso* + comparative + finite verb immediately after (verb-second with the whole comparative phrase in first position). The *je*-clause normally comes first.
- **Use:** Proportional relations in argument, explanation and everyday comment.
- **Pitfalls:** English speakers translate "the more ... the more" literally and put the subject before the verb in the second half. Learners forget that *je* sends the verb to the end. es, pt-BR and fr speakers (*cuanto más*, *quanto mais*, *plus ... plus*) keep a flat word order in both halves. zh speakers transfer the *yuè ... yuè* pattern and drop the comparative ending.
- **Teach and prove:** Reorder tiles, transform two statements into a *je ... desto* pair, choose *desto* vs *dann*. One productive use: a correct *je ... desto/umso* pair with both word orders right.
- **Sources:** Profile deutsch B2 [I]; Duden vol. 4, Proportionalsätze [I].

### `future-for-supposition`
- **Form:** *werden* + infinitive with an adverb of probability (*wohl*, *schon*, *sicher*, *vermutlich*) for the present; Futur II *werden* + Partizip II + *haben/sein* for a supposition about the past or for completion by a future point.
- **Use:** Native speakers use *werden* + infinitive more often to guess than to predict, because the present tense covers the future. Futur II is mostly a supposition about the past in speech.
- **Pitfalls:** English speakers read every *werden* + infinitive as future and overuse it for plans. Futur II misread as a future-perfect plan. Choice of *haben* vs *sein* in Futur II follows the Perfekt and is often missed. es, pt-BR and fr speakers have a parallel future of probability (es *estará*), a positive transfer to point out.
- **Teach and prove:** Meaning-choice items (prediction or guess), transform a certain statement into a supposition, typed fill-blank for Futur II. One productive use: a correct supposition with *wird wohl* + infinitive or Futur II.
- **Sources:** Duden vol. 4, Futur I and II, modal use [I]; Helbig & Buscha, Tempora [I].

### `subjective-modal-verbs`
- **Form:** Epistemic *müssen* (strong inference), *dürfte* (Konjunktiv II of *dürfen*, probable), *können* and *könnte* (possible), *mag* (concessive, written), *sollen* (hearsay: "is said to"), *wollen* (the subject's own claim). Past reference: modal finite + perfect infinitive (*soll* + Partizip II + *haben*), which differs from the objective past (*hat* + infinitive + *sollen*).
- **Use:** News reports allegations with *soll* and *will*; speakers grade certainty with *muss*, *dürfte*, *könnte*. Recognising the hearsay and the claim readings is essential for B2 reading.
- **Pitfalls:** *soll* read as "should" and *will* as "wants" or future (English speakers especially). Objective and subjective past forms confused (all learners). *dürfte* read as permission. zh and hi speakers express probability with adverbs and miss the modal reading.
- **Teach and prove:** Meaning-choice (fact, claim, rumour, guess), transform a *man sagt* paraphrase into *soll*, choose objective vs subjective past form. One productive use: a correct epistemic modal with a perfect infinitive or a correct *soll*/*will* claim in a transform.
- **Sources:** Duden vol. 4, Modalverben, epistemischer Gebrauch [I]; Helbig & Buscha, Modalverben, subjektiver Gebrauch [I]; map `de.md` B2 placement note [V-doc].

### `variable-prefix-verbs`
- **Form:** *durch-*, *über-*, *um-*, *unter-*, *wider-*, *wieder-* can be separable (stressed prefix, participle with *-ge-*, *zu* between prefix and stem) or inseparable (stressed stem, no *-ge-*, *zu* before the verb). Pairs: *umfahren* (knock down vs drive around), *übersetzen* (ferry across vs translate), *durchschauen* (look through vs see through someone), *unterhalten* (hold underneath vs entertain or converse), *wiederholen* (fetch back vs repeat). *wider-* is mostly inseparable (*widersprechen*) with few separable exceptions; *wieder-* is mostly separable except *wiederholen* "repeat".
- **Use:** The separable verb usually has the literal, spatial meaning; the inseparable one the figurative or abstract meaning. Many frequent abstract verbs are inseparable only (*überzeugen*, *unterschreiben*, *widersprechen*); the rule of thumb is a tendency, so each verb is learnt with its participle.
- **Pitfalls:** Wrong participle (*übergesetzt* vs *übersetzt*) and wrong *zu* position (all learners). Learners assume one prefix is always separable or always not. Stress and meaning taught apart from each other; they must go together (`variable-prefix-stress`). Hindi and Chinese speakers rely on the written form and miss the stress cue in listening.
- **Teach and prove:** Choose-the-meaning from the participle form, typed fill-blank of participle and *zu*-infinitive, listen-and-choose by stress. One productive use: a correct participle or *zu*-infinitive of a variable-prefix verb in the intended meaning.
- **Sources:** Duden vol. 4, Partikel- und Präfixverben [I]; Helbig & Buscha, trennbare und untrennbare Verben [I].

### `prepositional-complements`
- **Form:** Adjectives with fixed prepositions: *stolz auf* + accusative, *abhängig von*, *interessiert an* + dative, *zufrieden mit*, *bereit zu*, *verantwortlich für*, *gespannt auf*, *überzeugt von*; nouns: *Angst vor* + dative, *Interesse an* + dative, *Hoffnung auf* + accusative, *Lust auf*, *Kritik an*, *Grund für*. The case after a two-way preposition is fixed per item. A *da*-compound points to a following clause (`da-and-wo-compounds`).
- **Use:** These are learnt as units with their case; they also carry over into nominalisations (`nominalisation`).
- **Pitfalls:** Transfer of the native preposition: English *proud of*, Spanish *orgulloso de*, Portuguese *orgulhoso de*, French *fier de* lead to *von*. Wrong case after *auf*, *an*, *über*. zh and hi speakers omit the preposition. Missing the *da*-compound before a clause.
- **Teach and prove:** Typed fill-blank for preposition and article, matching cards, choose-the-case. One productive use: an adjective or noun with its correct preposition and case.
- **Sources:** Helbig & Buscha, Rektion der Adjektive and Substantive [I]; map `de.md` B2 table [V-doc].

### `es-placeholder-and-correlates`
- **Form:** Vorfeld-*es*: a placeholder that fills the first position and disappears when anything else takes that position; correlative *es* in the middle field anticipating a *dass*-clause or infinitive clause in the Nachfeld (obligatory with some verbs, optional with others, absent when the clause comes first); formal subject *es* with weather verbs and in *es gibt*, which never disappears; impersonal passive with Vorfeld-*es*.
- **Use:** Lets a speaker put new or heavy information later in the sentence; frequent in presentative and evaluative structures.
- **Pitfalls:** Keeping Vorfeld-*es* when another element is fronted, or dropping the subject *es* of weather verbs and *es gibt* (Spanish and Portuguese speakers, whose languages drop subjects). Dropping the correlate when it is obligatory. English speakers map *it* one to one and miss Vorfeld-*es* in passives. zh speakers omit expletive subjects.
- **Teach and prove:** Transform with a fronted element (does *es* stay?), choose-the-form with or without *es*, reorder tiles. One productive use: a correct use or correct omission of *es* in a transform where the first position changes.
- **Sources:** Duden vol. 4, *es* as Platzhalter and Korrelat [I]; map `de.md` §5 Spanish notes [V-doc].

### `advanced-infinitive-clauses`
- **Form:** Perfect infinitive with *zu* (Partizip II + *zu haben*/*zu sein*), passive infinitive (Partizip II + *zu werden*), *scheinen* + *zu*-infinitive, *brauchen* + *nicht*/*nur*/*kein* + *zu*-infinitive (negative or restrictive necessity), *haben zu* (obligation) and *sein zu* (`passive-alternatives`). Comma: under the official rules binding since 1 July 2024, infinitive groups are separated by a comma [V].
- **Use:** Expresses anteriority, passive meaning and evidential nuance compactly in written and formal spoken German.
- **Pitfalls:** Present infinitive where an anterior action needs the perfect infinitive (all learners). *brauchen* without *zu* in writing (common in native speech, so tolerate it in speech and mark it in writing). English speakers transfer "seem to" to *scheinen* without *zu* or use *aussehen*. es, pt-BR and fr speakers use a finite clause where German prefers an infinitive clause, which is acceptable but less natural.
- **Teach and prove:** Transform a *dass*-clause into an infinitive clause (with perfect or passive infinitive), choose-the-form, typed fill-blank. One productive use: a correct perfect or passive *zu*-infinitive.
- **Sources:** Duden vol. 4, Infinitivkonstruktionen [I]; Rat für deutsche Rechtschreibung, press release of 3 July 2024 on the updated Amtliches Regelwerk (comma with infinitive groups), https://www.rechtschreibrat.com/DOX/RfdR_PM_2024-07-03_Aktualisierung_Regelwerk.pdf [V], read 2026-12-09.

### `verb-first-conditionals`
- **Form:** Formal conditional connectors *sofern* (verb-final) and *es sei denn* (unless). The condition clause starts with the finite verb (no *wenn*): present indicative, Konjunktiv II (*wäre*, *hätte*), or *sollte* for an unlikely condition; the main clause that follows often starts with *so* or *dann*, followed by its finite verb.
- **Use:** Formal, written and legal German (contracts, instructions, terms and conditions), and some fixed spoken uses. Equivalent in meaning to *wenn*-clauses.
- **Pitfalls:** Read as a yes-no question (all learners; punctuation and the following clause disambiguate). English speakers know "Had I known" and "Should you" and over-restrict the pattern to those verbs. es, pt-BR, zh and hi speakers have no parallel and need explicit recognition practice.
- **Teach and prove:** Recognition first (condition or question), transform *wenn*-clause into verb-first, choose-the-form with *sollte*. One productive use: a correct verb-first condition with the right main-clause word order.
- **Sources:** Duden vol. 4, uneingeleitete Konditionalsätze [I].

### `vorfeld-and-nachfeld`
- **Form:** The Vorfeld holds exactly one constituent (of any size) before the finite verb; choices: subject (neutral), a time or place adverbial, a fronted object for contrast, a linking adverb, a subordinate clause. The Nachfeld after the right bracket holds subordinate and relative clauses, infinitive clauses, comparisons with *als* and *wie*, and sometimes prepositional phrases (Ausklammerung).
- **Use:** First position links to the previous sentence (given information, contrast, a connector); the end of the middle field and the Nachfeld carry new or heavy information. Good German texts vary the Vorfeld (`written-cohesion`).
- **Pitfalls:** Two constituents before the verb (adverb plus subject: English speakers, and es, pt-BR and fr speakers). Starting every sentence with the subject (all learners), which reads as monotonous. Putting *als*-comparisons inside the bracket. Hindi speakers, at home with verb-final order, still over-fill the middle field.
- **Teach and prove:** Reorder tiles with a given topic, choose the best first element for a linking context, rewrite a paragraph varying the Vorfeld. One productive use: a sentence with a non-subject Vorfeld element chosen for linking or contrast, with correct verb-second order.
- **Sources:** Duden vol. 4, topologisches Feldermodell [I]; map `de.md` B2 table [V-doc].

### `negation-scope`
- **Form:** Sentence negation: *nicht* near the end of the middle field, after pronouns and definite objects but before the second part of the verb bracket, predicatives, directional complements and most prepositional objects. Constituent negation: *nicht* immediately before the negated part, usually followed by a correction with *sondern*. *kein* negates nouns with an indefinite or zero article; *nicht* negates definite noun phrases.
- **Use:** The position of *nicht* sets what is denied; contrastive negation with *sondern* is common in argument.
- **Pitfalls:** English speakers place *nicht* directly after the finite verb in every case. *aber* used for the correction (es, pt-BR and fr speakers have one word, *pero/mas/mais*, for both *aber* and *sondern*; English "but" too). *nicht ein* where *kein* is needed. zh and hi speakers put the negator before the verb as in their languages.
- **Teach and prove:** Choose the position of *nicht* for a given meaning, choose *aber* vs *sondern*, transform. One productive use: a correctly placed constituent negation with *sondern*, or a correctly placed sentence negation in a bracketed clause.
- **Sources:** Duden vol. 4, Negation [I]; Helbig & Buscha, Negation [I].

### `progressive-and-phase-periphrases`
- **Form:** *gerade* + simple present; the *am* + nominalised infinitive + *sein* construction (colloquial, regional, recognition and informal use); *dabei sein* + *zu*-infinitive; *im Begriff sein* + *zu*-infinitive (about to); *anfangen*/*aufhören* + *zu*-infinitive; *pflegen* + *zu*-infinitive (formal, habit).
- **Use:** German does not mark progressive aspect grammatically; these optional devices add it when needed. The *am*-construction is widespread in speech but avoided in formal writing [I].
- **Pitfalls:** English speakers translate "is doing" with a present participle after *sein*, or overuse the *am*-construction in writing. es, pt-BR and fr speakers (*estar* + gerund, *estar* + gerúndio, *être en train de*) look for an obligatory progressive and over-mark aspect. zh speakers use *gerade* for every *zài* and Hindi speakers for every *rahā hai*, where the plain present is enough.
- **Teach and prove:** Meaning-choice (is a progressive marker needed?), transform with *gerade* or *dabei sein*, register-choice items for the *am*-form. One productive use: a correct *gerade*, *dabei sein zu* or *im Begriff sein zu* construction where the context needs ongoing or imminent action.
- **Sources:** Duden vol. 4, Verlaufsform (am-Progressiv) [I]; map `de.md` §5 English notes [V-doc].

### `news-and-media-vocab`
- **Form:** Word field of broadcast and press: *Nachrichten* (plural for the news), *Meldung*, *Bericht*, *Schlagzeile*, *Sendung*, *Rundfunk*, *Sender*, *Zeitung* vs *Zeitschrift*, *Korrespondent*, *Quelle*, *Pressemitteilung*, *Agentur*, the verbs *berichten*, *melden*, *senden*, *ausstrahlen*; the public broadcasters (ARD, ZDF, ORF, SRF) as names. Band: primary ranks 3,001–5,000; overflow 5,001–8,000, at most 20% of a lesson's new words [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** Reading and listening to news (feed at B2 is normal-speed news), relaying reports (`relaying-detailed-arguments`).
- **Pitfalls:** *aktuell* (current, not actual) and *eventuell* (possibly) are false friends for English, Spanish, Portuguese and French speakers. *die Nachricht* vs *die Nachrichten*. *Zeitung* (newspaper) vs *Zeitschrift* (magazine). Gender traps: *der Bericht*, *die Meldung*, *das Interview*.
- **Teach and prove:** Matching, gloss-in-context from feed clips, typed recall with article. One productive use: an active recall of a field word with its article, or its correct use in a news summary.
- **Sources:** CEFR Companion Volume B2 reception descriptors via `can-do.md` [V-doc]; map `de.md` §3 bands [V-doc]; word choice [I].

### `society-politics-vocab`
- **Form:** *Bundestag*, *Bundesrat*, *Bundeskanzler(in)*, *Bundespräsident(in)*, *Bundesland*, *Landtag*, *Nationalrat* (AT and CH), *Gemeinde*, *Partei*, *Wahl*, *wählen*, *Abgeordnete* (adjectival noun), *Koalition*, *Opposition*, *Gesetz*, *Volksabstimmung*, *Einbürgerung*, *Aufenthalt*, *Asyl*, *Rente*, *Gleichberechtigung*. Band: primary ranks 3,001–5,000; overflow 5,001–8,000, at most 20% of a lesson's new words [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** News, the Orientierungskurs topics of the integration course, discussion of social questions.
- **Pitfalls:** The Swiss *Bundesrat* is the federal government (executive), while the German *Bundesrat* is the chamber of the Länder [I]; teach by country. *Abgeordnete* takes adjective endings (*ein Abgeordneter*). *Politik* covers both "politics" and "policy" for English speakers. Hindi and Chinese speakers need the federal structure explained.
- **Teach and prove:** Matching institution to country, gloss in context, typed recall with article. One productive use: correct use of an institution or process word with its article in an explanation.
- **Sources:** BAMF Rahmencurriculum and Orientierungskurs [I]; Variantenwörterbuch for national institution terms [I]; map `de.md` B2 table [V-doc].

### `business-and-economy-vocab`
- **Form:** *Unternehmen*, *Firma*, *Betrieb*, *Arbeitgeber*, *Arbeitnehmer*, *Gehalt* vs *Lohn*, *Umsatz*, *Gewinn*, *Verlust*, *Aktie*, *Börse*, *Steuer*, *Konkurrenz*, *Wirtschaft*, *Handel*, *Arbeitslosigkeit*, *Milliarde*, *Billion*. Band: primary ranks 3,001–5,000; overflow 5,001–8,000, at most 20% of a lesson's new words [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** Work, the labour market and business news.
- **Pitfalls:** *Billion* is a million million (English "trillion"); English "billion" is *Milliarde* (English and pt-BR speakers; pt-BR *bilhão* also means 10^9) [I]. *Chef* means boss (fr, en). *die Steuer* (tax) vs *das Steuer* (steering wheel). *Gehalt* (salary) vs *Lohn* (wage). Decimal comma and thousands point in figures (en, zh, hi speakers).
- **Teach and prove:** Matching, number reading items (*Milliarde*, decimal comma), typed recall with article. One productive use: correct use of a field word or a large number in a summary.
- **Sources:** CEFR B2 via `can-do.md` [V-doc]; word choice and number terms [I].

### `science-environment-vocab`
- **Form:** *Klimawandel*, *Erderwärmung*, *Treibhausgas*, *erneuerbare Energien*, *Energiewende*, *Strom*, *Müll*/*Abfall*, *Mülltrennung*, *Pfand*, *Umweltschutz*, *Forschung*, *Studie*, *Ergebnis*, *Wissenschaftler(in)*, *Impfung*, *künstliche Intelligenz*. Band: primary ranks 3,001–5,000, overflow 5,001–8,000 at most 20% of a lesson's new words [V-doc: `frequency/de.md` Lessons and feed]; many as transparent compounds (map §3 compound rule) [V-doc].
- **Use:** News, explainers and debate on climate, energy, health and technology.
- **Pitfalls:** *Studie* (study, paper) vs *Studium* (university studies). *das Klima* (neuter). Compound parsing (all learners; the last element sets gender and meaning). *Pfand* (deposit) is culture-specific and needs explanation for every native group.
- **Teach and prove:** Compound splitting items, gloss in context, typed recall. One productive use: correct use of a field word with article in a summary or opinion.
- **Sources:** CEFR B2 via `can-do.md` [V-doc]; map `de.md` §3 compound rule [V-doc]; word choice [I].

### `arts-culture-vocab`
- **Form:** *Roman*, *Erzählung*, *Novelle*, *Gedicht*, *Theaterstück*, *Aufführung*, *Vorstellung*, *Ausstellung*, *Regisseur(in)*, *Dirigent(in)*, *Kritik*, *Rezension*, *Bühne*, *Darsteller(in)*, *spannend*, *gelungen*. Band: primary ranks 3,001–5,000; overflow 5,001–8,000, at most 20% of a lesson's new words [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** Talking about books, film, music and theatre; reading and writing reviews (`genre-conventions` later).
- **Pitfalls:** *Novelle* is a novella, not a novel (es *novela*, pt *novela*, en "novel"); *Roman* is the novel (positive for fr *roman*). *Regisseur* is the film or stage director, *Dirigent* the conductor. *Vorstellung* (performance, also idea, introduction). *Kritik* means review as well as criticism.
- **Teach and prove:** Matching, gloss in context, typed recall. One productive use: a field word used correctly in a short review answer.
- **Sources:** CEFR B2 via `can-do.md` [V-doc]; word choice and false friends [I].

### `word-building`
- **Form:** Prefixes *un-*, *miss-*, *ur-*, *ge-*, *be-*, *ver-*, *er-*, *zer-*; suffixes *-ung*, *-heit*, *-keit*, *-schaft* (feminine), *-ling*, *-er* (masculine agent), *-chen*, *-lein* (neuter), *-bar*, *-los*, *-haft*, *-lich*, *-ig*, *-isch*, *-sam*; conversion (infinitive and adjective to noun, stem nouns); compounds with linking elements *-s-*, *-n-*, *-en-*, *-es-*, *-er-*, the last element (Grundwort) setting gender and word class. Band: the B2 step from ~3,000 to ~5,000 lemmas relies on this [V-doc map §3].
- **Use:** Understanding unknown words in reading; forming plausible words in speech and writing.
- **Pitfalls:** Taking gender from the first part of a compound (all learners). Dropping or inventing the linking *-s-*. Reading *un-* in every *un*-word as negation. zh speakers have compounding too (positive) but no gender; hi, es, pt-BR and fr speakers expect phrases (noun + preposition + noun) where German compounds.
- **Teach and prove:** Split-the-compound, predict-the-meaning, choose the suffix, gender-from-Grundwort items. One productive use: a correctly formed derived word or compound with the right gender.
- **Sources:** Duden vol. 4, Wortbildung [I]; map `de.md` §3 [V-doc].

### `anglicisms-and-denglisch`
- **Form:** English loans with German gender (*der Computer*, *das Team*, *die E-Mail*), plurals in *-s* or none (*die Computer*), verbs with German endings and participles (*mailen*, *timen*, *liken*; *faken* with *gefakt* or *gefaked*, attested in the 2024 official word list [V]); pseudo-anglicisms whose English sense differs (*Handy*, *Beamer*, *Oldtimer*, *Public Viewing*, *Homeoffice*). Band: many are high-frequency in speech and media.
- **Use:** Everyday technology, work and youth language; the debate about Denglisch in the press is itself a B2 reading topic.
- **Pitfalls:** English speakers (and hi, zh speakers who learnt English) assume the English meaning and English plural; pseudo-anglicisms are false friends. Gender of loans varies and differs between countries (*die E-Mail* in Germany, *das E-Mail* also in Austria and Switzerland [I]). Participle formation of English-stem verbs (*downgeloadet* vs *gedownloadet* both occur [I]).
- **Teach and prove:** Meaning check items for pseudo-anglicisms, choose the gender, typed participle. One productive use: an anglicism used with correct gender or a correct German participle.
- **Sources:** Rat für deutsche Rechtschreibung, press release of 3 July 2024 (new entries *timen*, *mailen*, *liken*, *faken*/*gefakt*/*gefaked*), https://www.rechtschreibrat.com/DOX/RfdR_PM_2024-07-03_Aktualisierung_Regelwerk.pdf [V], read 2026-12-09; Variantenwörterbuch [I]; Duden vol. 4 [I].

### `contrastive-focus-accent`
- **Form:** The main accent moves from its default position (the last content word of the middle field) to the word being contrasted or corrected; accented particles change meaning: *DOCH* (contradicting a negative), *SCHON* (concessive), accented *JA* and *BLOSS*/*NUR* in imperatives (warning), accented *AUCH*.
- **Use:** Correcting others, contrasting alternatives and answering negative questions. Full detail is in `docs/curriculum/phonology/de.md`.
- **Pitfalls:** Default stress kept where contrast needs a shift (zh speakers, who use tone and particles; fr speakers, whose stress is phrase-final). English speakers shift accent readily (positive) but miss the meaning change of accented particles. es and pt-BR speakers use word order for focus where German uses accent.
- **Teach and prove:** Listen-and-choose the intended contrast, Say-it with a given focus. Pronunciation is excluded from level-up (D8); productive Say-it is practice, not scored by transcript.
- **Sources:** Krech et al., *Deutsches Aussprachewörterbuch*, intonation chapter [I]; map `de.md` §4 [V-doc].

### `variable-prefix-stress`
- **Form:** Separable reading: stress on the prefix (*ÜBERsetzen*, *UMfahren*, *DURCHschauen*, *WIEderholen*); inseparable reading: stress on the stem (*überSETZen*, *umFAHren*, *durchSCHAUen*, *wiederHOlen*). The written infinitive is identical; participle and stress disambiguate.
- **Use:** Hearing and saying the intended verb (`variable-prefix-verbs`).
- **Pitfalls:** Wrong stress gives the wrong verb (all learners). fr speakers put stress at the end of the word group; zh speakers may level stress; English speakers know stress pairs (*REcord*/*reCORD*), a positive transfer.
- **Teach and prove:** Minimal-pair listening, Say-it of pairs. Excluded from level-up (D8); stress is not reliably scored from a transcript.
- **Sources:** Krech et al., *Deutsches Aussprachewörterbuch* [I]; Duden vol. 6 [I].

### `argument-connectors`
- **Form:** Adverbial connectors that take the Vorfeld and trigger verb-second: *außerdem*, *zudem*, *darüber hinaus*, *ferner*, *hingegen*, *allerdings*, *folglich*, *somit*, *deshalb*, *daher*, *schließlich*, *zusammenfassend*; *jedoch* in the Vorfeld or the middle field; position-zero conjunctions *und*, *aber*, *denn*, *oder*, *sondern*; subordinators with verb-final order (*weil*, *da*, *obwohl*, *sodass*).
- **Use:** Signposting addition, contrast, consequence and conclusion in essays, presentations and discussion.
- **Pitfalls:** Subject before the verb after an adverbial connector (English, es, pt-BR and fr speakers: *außerdem* + subject + verb). Verb-final after *denn* by analogy with *weil*. Overuse of *und dann*. *also* used as English "also" (it means "so, therefore").
- **Teach and prove:** Choose the connector by function, reorder tiles, typed fill-blank, rewrite a paragraph. One productive use: a connector used with its correct word order in a written argument.
- **Sources:** CEFR Companion Volume B2 coherence descriptors via `can-do.md` [V-doc]; Duden vol. 4, Konnektoren [I].

### `concession-and-opposition`
- **Form:** *obwohl* (verb-final), *trotzdem* and *dennoch* (adverbs, verb-second), *trotz* + genitive, *zwar ... aber*, *dagegen*, *hingegen*, *während* (contrastive subordinator, verb-final), *wohingegen*, *allerdings*.
- **Use:** Conceding a point before stating your own, contrasting two sides.
- **Pitfalls:** *trotzdem* used as a subordinator (colloquial in native speech, mark in writing). *während* read only as "during/while" in time. *obwohl* + main-clause order. English speakers translate "although" and "despite" interchangeably; es and pt-BR speakers transfer *aunque*/*embora* + subjunctive and look for a mood change.
- **Teach and prove:** Transform between *obwohl*, *trotzdem* and *trotz*, choose-the-connector, typed fill-blank. One productive use: a correct concessive with the right word order.
- **Sources:** CEFR B2 via `can-do.md` [V-doc]; Duden vol. 4, Konzessivsätze [I].

### `facilitating-a-discussion`
- **Form:** Invitations with Konjunktiv II (*könnten*, *würden*), questions with *da*-compounds (*dazu*, *davon*, *daran*), verbs *anknüpfen an*, *ergänzen*, *zusammenfassen*, *zurückkommen auf*, address with *Sie* or *du* as the group uses.
- **Use:** Inviting reactions, building on what someone said, keeping a meeting or seminar going.
- **Pitfalls:** Using bare imperatives where a Konjunktiv II invitation is expected (zh, hi speakers transferring direct forms; English speakers sometimes too indirect). Mixing *du* and *Sie* within one group. Missing the preposition of *anknüpfen an*.
- **Teach and prove:** Scene target in a role-play discussion, choose the appropriate move, Say-it. One productive use: an appropriate invitation or building-on move in a scene.
- **Sources:** CEFR Companion Volume B2 mediation descriptors via `can-do.md` [V-doc]; forms [I].

### `hedging-and-nuance`
- **Form:** Konjunktiv II (*würde*, *dürfte*, *könnte*), epistemic modals (`subjective-modal-verbs`), adverbs *wohl*, *vermutlich*, *wahrscheinlich*, *eher*, *ziemlich*, *gewissermaßen*, *sozusagen*, *eigentlich*, *anscheinend* vs *scheinbar*, verbs *scheinen*, *annehmen*, *vermuten*.
- **Use:** Softening claims in academic, professional and polite talk.
- **Pitfalls:** *scheinbar* (seemingly, but not really) vs *anscheinend* (apparently, probably true); native speakers blur them too, so teach the careful-writing distinction. English speakers over-hedge by German norms; zh and hi speakers may hedge with particles that do not exist in German and omit Konjunktiv II.
- **Teach and prove:** Rewrite a blunt claim with hedges, choose the right degree of certainty. One productive use: a correctly formed hedged claim with Konjunktiv II or an epistemic modal.
- **Sources:** CEFR B2 via `can-do.md` [V-doc]; Hentschel & Weydt on particles and modality [I].

### `online-collaboration`
- **Form:** *du* as the default in most online groups (check the norm), verbs *teilen*, *hochladen*, *verlinken*, *kommentieren*, *markieren*, *zustimmen*, *nachfragen*; repair words *Missverständnis*, *gemeint*.
- **Use:** Linking a contribution to others' in shared documents and chats, sorting out misunderstandings.
- **Pitfalls:** Formal *Sie* in casual project chats or *du* in a company workspace that uses *Sie* (all learners; English speakers lack the T/V choice). Anglicised verbs (*sharen*, *posten*) are common; learners should recognise both.
- **Teach and prove:** Scene target in a simulated group chat, choose-the-register. One productive use: an appropriate reply that links to another contribution.
- **Sources:** CEFR Companion Volume B2 online interaction via `can-do.md` [V-doc]; norms [I].

### `polite-disagreement`
- **Form:** Openers with *eigentlich*, *ehrlich gesagt*, Konjunktiv II, *anderer Meinung sein* (genitive), *widersprechen* + dative, *Einwand*, *Bedenken*; *nicht ganz* as softener.
- **Use:** Disagreeing clearly and politely; German norms tolerate more directness in factual disagreement than many cultures expect [I].
- **Pitfalls:** zh and hi speakers may find direct disagreement face-threatening and avoid it, which can read as agreement. English speakers' understatement can be taken literally. *widersprechen* with accusative. Overuse of *aber* without a softener reads as brusque in any culture.
- **Teach and prove:** Scene target (disagree with a colleague), choose the appropriate strength, Say-it. One productive use: a disagreement that is both clear and appropriately softened in a scene.
- **Sources:** CEFR B2 via `can-do.md` [V-doc]; cultural norm [I].

### `reformulating`
- **Form:** *also*, *das heißt* (*d. h.*), *mit anderen Worten*, *genauer gesagt*, *beziehungsweise* (*bzw.*), *ich meine*, *oder besser*, *anders ausgedrückt*.
- **Use:** Clarifying, correcting yourself and restating for a listener.
- **Pitfalls:** *also* is not English "also" (English, Hindi speakers via English). *bzw.* means "or rather" or "respectively", often misread. Learners restart sentences instead of reformulating.
- **Teach and prove:** Choose the marker, Say-it with a restatement, scene target. One productive use: a reformulation with an appropriate marker.
- **Sources:** CEFR B2 via `can-do.md` [V-doc]; forms [I].

### `relaying-detailed-arguments`
- **Form:** Konjunktiv I (`konjunktiv-i-reported-speech`), verbs of saying with nuance (*behaupten*, *betonen*, *einräumen*, *bestreiten*, *kritisieren*, *fordern*), source phrases *laut* + dative or genitive, *zufolge* (postposed, dative), *nach Angaben* + genitive, *wie* + source + verb.
- **Use:** Passing on arguments from texts in your field to someone who has not read them (mediation).
- **Pitfalls:** Only *sagen* used, losing the stance of the source. *zufolge* placed before its noun. Indicative everywhere, which merges source and writer (all learners; zh and hi speakers lack a reportative mood).
- **Teach and prove:** Summarise a text with attributed claims, choose the reporting verb, typed Konjunktiv I. One productive use: an attributed claim with a fitting reporting verb and a correct mood.
- **Sources:** CEFR Companion Volume B2 mediation via `can-do.md` [V-doc]; Duden vol. 4 [I].

### `structuring-an-argument`
- **Form:** *erstens*, *zweitens*, *zunächst*, *anschließend*, *einerseits ... andererseits*, *Vorteil*, *Nachteil*, *abwägen*, *abschließend*, *Fazit*, *meiner Meinung nach*.
- **Use:** Introducing, developing and concluding an argument, as in the Goethe B2 writing task (an opinion text) [I].
- **Pitfalls:** *einerseits* without *andererseits*. Word order after ordinals in the Vorfeld (verb-second). zh and hi speakers may withhold the main claim until the end; German argumentative writing usually states it early [I].
- **Teach and prove:** Order the paragraph parts, write a structured opinion text with a scene target. One productive use: a written argument with a correct introduction, two structured points and a conclusion.
- **Sources:** CEFR B2 via `can-do.md` [V-doc]; Goethe-Zertifikat B2 exam specification [I].

### `verb-noun-collocations`
- **Form:** Fixed verb-noun pairs: *eine Entscheidung treffen*, *eine Frage stellen*, *Rücksicht nehmen auf*, *in Frage kommen*, *zur Verfügung stehen*, *Bescheid sagen*, *Platz nehmen*, *einen Vorschlag machen*, *Kritik üben*. Learnt as units (labels, not sentences).
- **Use:** Natural everyday and written German; the more formal functional-verb constructions are productive at C1 (`funktionsverbgefuege`).
- **Pitfalls:** Calques: English "make a decision" gives *machen*; French "prendre une décision", Spanish "tomar una decisión" and Portuguese "tomar uma decisão" give *nehmen*; "ask a question" gives *fragen*. Wrong article or contraction (*zur*, *zum*).
- **Teach and prove:** Choose the verb for a given noun, matching, typed fill-blank. One productive use: a correct collocation with the right verb and article.
- **Sources:** CEFR B2 via `can-do.md` [V-doc]; Helbig & Buscha, Funktionsverbgefüge [I].

### `professional-writing-register`
- **Form:** *Sie* with capitalised *Sie*, *Ihr*, *Ihnen*; salutation formulas *Sehr geehrte Frau* + surname, *Sehr geehrter Herr*, *Sehr geehrte Damen und Herren*; closing *Mit freundlichen Grüßen* (no comma after it); comma after the salutation and a lower-case first word in the next line; subject line; moderate nominal style.
- **Use:** Applications, reports and work emails; neutral tone, clear structure, expected formulas.
- **Pitfalls:** *Liebe* + name as the first contact (English "Dear" transfer). Capital after the salutation comma. Lower-case *sie* for formal address (all learners; changes meaning). Over-nominal style. zh and hi speakers may add elaborate courtesy that reads as excessive.
- **Teach and prove:** Correct a letter, choose the formula, write an application email with a scene target. One productive use: a work email with correct salutation, closing and capitalised formal pronouns.
- **Sources:** CEFR B2 via `can-do.md` [V-doc]; Goethe B2 exam specification [I]; DIN 5008 letter conventions [I].

### `everyday-colloquial-german`
- **Form:** Reduced articles and verbs (*'ne*, *'nen*, *ham*, *is*, *nich*, *haste*, *gibt's*), tags *oder?*, *ne?*, *gell*/*gelt* (south), *nicht wahr* (careful), *weil* with verb-second in speech, everyday slang (*krass*, *Bock haben*, *Kumpel*), the *am*-progressive.
- **Use:** Films, series, conversation; understanding first, then casual use with friends.
- **Pitfalls:** Writing reduced forms in formal texts. Using *gell* in the north or *ne* in the south marks you regionally (no error, but a choice). English speakers adopt *weil* + V2 in writing. zh and hi speakers, trained on standard textbook audio, find the reductions hard to parse.
- **Teach and prove:** Listening-and-gloss from feed clips, match reduced to full forms, register-choice. One productive use: a casual reply that uses a tag or reduced form appropriately in an informal scene.
- **Sources:** Duden vol. 4, gesprochene Sprache [I]; map `de.md` B2 table [V-doc].

### `gender-inclusive-forms`
- **Form:** Pair forms (*Bürgerinnen und Bürger*), slash forms (*Lehrer/-innen*), capital I (*LehrerInnen*), star (*Lehrer\*innen*), colon (*Lehrer:innen*), underscore; participle and adjectival nouns (*Studierende*, *Lehrende*); neutral nouns (*Lehrkraft*, *Person*, *Team*). The Rat für deutsche Rechtschreibung did not recommend word-internal signs for the official rules (14 July 2023) and the updated rules binding since 1 July 2024 state that they do not belong to the core of German orthography [V]. Spoken: a glottal stop before *-innen* is used by some speakers [I].
- **Use:** Learners meet all forms in institutional, university and media texts. Usage is contested and varies by institution and country; some German Länder restrict the signs in schools and administration [I] (verify per Land). Okiri teaches awareness of the options and productive use of pair, participle and neutral forms, without taking sides.
- **Pitfalls:** Reading the star or colon as punctuation (all learners). Assuming the generic masculine is ungrammatical or that the signs are official. Agreement problems with pronouns and articles around the signs. Learners whose languages lack grammatical gender (zh, en) do not see why it matters; es, pt-BR and fr speakers know a parallel debate (*-e*, *-x*, *iel*) [I].
- **Teach and prove:** Recognition items (what does each form refer to), rewrite with a pair or neutral form, register-choice by text type. One productive use: a correct pair form or participle form chosen for a formal text.
- **Sources:** Rat für deutsche Rechtschreibung, press release of 15 December 2023, https://www.rechtschreibrat.com/DOX/rfdr_PM_2023-12-15_Geschlechtergerechte_Schreibung.pdf [V], read 2026-12-09; press release of 3 July 2024, https://www.rechtschreibrat.com/DOX/RfdR_PM_2024-07-03_Aktualisierung_Regelwerk.pdf [V], read 2026-12-09; state regulations [I].

## C1

### `extended-participial-attributes`
- **Form:** Article (or determiner) + adverbials and objects of the participle + Partizip I or II with adjective ending + noun; the gerundive *zu* + Partizip I (*zu lösend-* with ending) for necessity or possibility; adjectives with their own complements in the same slot. Unpacked, each is a relative clause with the participle's verb.
- **Use:** Dense written German: science, law, quality journalism. Readers must find the article, skip to the noun, then read the middle back in.
- **Pitfalls:** Reading left to right and attaching the inner nouns to the wrong verb (all learners). Missing the gerundive's modal meaning. English, es, pt-BR and fr speakers expect modifiers after the noun; zh speakers have prenominal modifiers and can transfer that reading strategy (a late positive transfer, map §5); hi speakers have prenominal participles too [I].
- **Teach and prove:** Unpack into a relative clause (transform), bracket-the-phrase items, comprehension questions. One productive use: a correct transform between an extended attribute and a relative clause in either direction.
- **Sources:** Duden vol. 4, erweitertes Partizipialattribut [I]; Helbig & Buscha [I]; map `de.md` §5 Chinese notes [V-doc].

### `konjunktiv-i-in-writing`
- **Form:** All persons of Konjunktiv I; past *habe/sei* + Partizip II; future *werde* + infinitive; the replacement rule: where Konjunktiv I equals the indicative, use Konjunktiv II; where Konjunktiv II equals the Präteritum (weak verbs), use *würde* + infinitive. Reported speech continues over several sentences without a new verb of saying.
- **Use:** Academic and journalistic writing keeps reported claims apart from the writer's own; required in summaries of sources (`synthesis-of-sources`).
- **Pitfalls:** Using *würde* for everything (all learners), or Konjunktiv I forms identical to the indicative (*sie haben*) where the replacement is needed. Switching back to the indicative mid-report, which signals the writer's endorsement. fr, es and pt-BR speakers tie mood to the conjunction (*dass*) rather than to reporting.
- **Teach and prove:** Transform direct speech in all persons, correct a report that mixes moods, typed fill-blank with the replacement rule. One productive use: a correct Konjunktiv I or replacement form in a person other than the third singular, in a written report.
- **Sources:** Duden vol. 4, indirekte Rede and Ersatzformen [I]; map `de.md` B2 placement note [V-doc].

### `nominal-vs-verbal-style`
- **Form:** Nominal style: nominalisations with genitive chains, prepositional phrases replacing clauses (*bei*, *nach*, *vor*, *wegen*, *trotz*, *zur* + noun), functional-verb constructions; verbal style: subordinate clauses with *wenn*, *nachdem*, *bevor*, *weil*, *obwohl*, *um zu*. Each preposition maps onto a conjunction.
- **Use:** Choosing by genre: reports, minutes and legal text are nominal; explanation, speech and plain-language texts are verbal. Rewriting one into the other is a core mediation skill (`amtsdeutsch`).
- **Pitfalls:** Over-nominalising to sound academic (English speakers trained in academic English; zh speakers), or being unable to unpack dense chains. Wrong genitive in chains. Losing the logical relation (cause vs time) when converting.
- **Teach and prove:** Transform both ways, choose the style for a given text type, comprehension of dense sentences. One productive use: a correct conversion of a nominal phrase into a clause or back, keeping the meaning.
- **Sources:** Duden vol. 4, Nominalstil [I]; Profile deutsch [I].

### `advanced-concessive-clauses`
- **Form:** *wie* + adjective + *auch* (*immer*), *so* + adjective + *auch*, W-word + *auch* (*immer*) (*wer*, *was*, *wo*, *wann*), concessive *mögen* (*mag ... auch*, *noch so*), *selbst wenn*, *auch wenn*, *wenngleich*, *obgleich*, *obschon* (rare, literary). The W-*auch* clauses usually stand outside the following main clause, which then keeps its own Vorfeld [I].
- **Use:** Formal argument and literary prose; some fixed formulas are common in speech (*wie dem auch sei*).
- **Pitfalls:** Inverting the main clause after a W-*auch* clause by analogy with ordinary subordinate clauses (all learners). *auch wenn* (even if) vs *wenn auch* (although) confused. English speakers map "however + adjective" onto *jedoch*.
- **Teach and prove:** Transform an *obwohl* clause into a W-*auch* or *so ... auch* clause, choose the word order of the main clause, recognition in texts. One productive use: a correct W-*auch* or *so ... auch* concessive with the right main-clause order.
- **Sources:** Duden vol. 4, Konzessivsätze [I]; Helbig & Buscha [I].

### `genitive-objects-and-rare-government`
- **Form:** Verbs with a genitive object: *gedenken*, *bedürfen*, *sich annehmen*, *sich enthalten*, *sich bedienen*, *sich schämen* (old), *sich erinnern* (old); with accusative + genitive: *beschuldigen*, *anklagen*, *verdächtigen*, *berauben*; adjectives: *bewusst*, *sicher*, *würdig*, *schuldig*, *mächtig*, *fähig*, *verdächtig*, *müde*. Everyday replacements usually take a preposition (*sich erinnern an*).
- **Use:** Legal, formal, commemorative and literary German; fixed in some set expressions.
- **Pitfalls:** Using accusative or dative with these verbs (all learners). Using the genitive in casual speech where the prepositional replacement is normal (sounds stilted). es, pt-BR and fr speakers map *de* + noun onto *von*.
- **Teach and prove:** Recognition in legal and news texts, choose-the-case, register-choice between genitive and replacement. One productive use: a correct genitive object or adjective complement in a formal written answer.
- **Sources:** Helbig & Buscha, Verben mit Genitivobjekt [I]; Duden vol. 4 [I].

### `topic-drop-and-ellipsis`
- **Form:** Omission of a pronoun in the Vorfeld only (first-person subject, or *das*/*es* as object) when it is recoverable; dropped auxiliaries and subjects in messages; answer ellipsis; coordination ellipsis (shared subject or verb). Elements in the middle field are not dropped.
- **Use:** Casual speech, chat and messages; understanding is required at C1, appropriate use in informal contexts.
- **Pitfalls:** es, pt-BR and hi speakers, whose languages drop subjects, drop pronouns outside the Vorfeld or in formal writing. English speakers know diary-style ellipsis and over-apply it. zh speakers (topic drop is normal in Mandarin) transfer it to positions German does not allow.
- **Teach and prove:** Recognition (what was dropped?), register-choice, rewrite a message as a full sentence. One productive use: a correct topic-drop in an informal message scene, with the dropped element in the Vorfeld.
- **Sources:** Duden vol. 4, Ellipse and Vorfeldellipse [I].

### `bekommen-passive`
- **Form:** *bekommen*, *kriegen* (colloquial) or *erhalten* (formal) + Partizip II; the dative object of the active becomes the subject. Formed with verbs of giving, sending, showing, explaining (*schenken*, *schicken*, *erklären*, *zeigen*, *erstatten*); with some other dative verbs only colloquially [I].
- **Use:** Puts the recipient in focus; common in speech and service contexts (refunds, deliveries).
- **Pitfalls:** Read as active "get" or as a plain possession verb (all learners). *bekommen* as "become" (English speakers, a false friend). Forming it with accusative-only verbs.
- **Teach and prove:** Transform a dative active into the *bekommen* passive, recognition items. One productive use: a correct *bekommen*-passive in a transform or scene.
- **Sources:** Duden vol. 4, Rezipientenpassiv [I]; Helbig & Buscha [I].

### `funktionsverbgefuege`
- **Form:** Light verb + noun phrase (often with preposition): *in Frage kommen*, *zur Sprache bringen*, *in Kraft treten*, *zum Ausdruck bringen*, *zur Verfügung stellen*, *Kritik üben an*, *Anwendung finden*. Aspect series: *in Gang kommen* (inchoative), *in Gang bringen* (causative), *in Gang sein* (durative); passive meaning with *finden*, *erfahren*, *stehen* (*zur Diskussion stehen*).
- **Use:** Formal and written German, administrative and legal texts; they add aspect or passive meaning a simple verb lacks. In plain writing a simple verb is often better.
- **Pitfalls:** Wrong light verb or preposition (all learners). Missing contraction (*zur*, *zum*, *in Kraft* without article). Overuse in learners' writing. Calques from English "take into account" (*in Betracht ziehen*, not *nehmen*), from fr, es, pt-BR *prendre/tomar en compte* (*nehmen*).
- **Teach and prove:** Choose the verb, transform simple verb into construction and back, typed fill-blank. One productive use: a correct construction with verb, preposition and article in formal writing.
- **Sources:** Helbig & Buscha, Funktionsverbgefüge [I]; Duden vol. 4 [I].

### `verb-cluster-order`
- **Form:** In a verb-final clause the verbs appear in reverse order of dependency, the finite verb last (Partizip II + *werden* + modal infinitive + finite *kann*...); with a double infinitive, the finite auxiliary (*hat*, *hätte*, *wird*) moves before the whole cluster. In the main clause the finite verb is in second position and the rest stays final.
- **Use:** Modal passives, future passives and perfect modals in subordinate clauses: frequent in rules, reports and legal texts.
- **Pitfalls:** Wrong order inside the cluster and the auxiliary at the end with a double infinitive (all learners; hi speakers, used to verb-final, still need the exception). Dropping a verb from the cluster (zh speakers).
- **Teach and prove:** Reorder tiles, transform main into subordinate clause, choose-the-form. One productive use: a correctly ordered three-verb cluster in a subordinate clause.
- **Sources:** Duden vol. 4, Verbalkomplex [I].

### `academic-lexicon`
- **Form:** General academic vocabulary: Latinate loans (*analysieren*, *Hypothese*, *These*, *relevant*, *Aspekt*, *Faktor*, *Phänomen*) and native equivalents (*untersuchen*, *Untersuchung*, *Erkenntnis*, *Ansatz*, *Befund*, *Voraussetzung*, *Zusammenhang*, *darlegen*, *erörtern*). Band: primary ranks 5,001–8,000; overflow 8,001–12,000, at most 20% of a lesson's new words [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** Lectures, essays, reports; the Goethe C1 tasks [I].
- **Pitfalls:** False friends for English, es, pt-BR and fr speakers: *konsequent* (consistent), *sensibel* (sensitive), *eventuell* (possibly), *aktuell* (current), *Konkurrenz* (competition), *Argument* in its everyday sense. Overuse of Latinate words where native words are more natural.
- **Teach and prove:** Matching Latinate to native equivalents, gloss in context, typed recall. One productive use: correct use of a field word in an academic written answer.
- **Sources:** CEFR C1 via `can-do.md` [V-doc]; map `de.md` §3 [V-doc]; Goethe C1 exam specification [I].

### `proverbs-and-references`
- **Form:** Common proverbs (taught from a cited collection, not invented) and cultural references: words that carry a reference by themselves (*Gretchenfrage* from Goethe's *Faust*, *Schildbürger*, *Biedermeier*), fairy-tale and children's-book figures (Grimm, *Struwwelpeter*), comedians and TV classics (Loriot), political catchwords. Band: low frequency, high cultural load.
- **Use:** Understanding allusions in media and conversation; using a few with confidence.
- **Pitfalls:** Translating native proverbs word for word (all groups). Using dated or regional references out of place. Some references carry political baggage (see `connotation-and-nuance`).
- **Teach and prove:** Match reference to meaning, explain-in-your-own-words, gloss in context. One productive use: correct explanation or use of a reference in context. Proverb wording in content must be quoted from a cited source [V-att] or a dictionary.
- **Sources:** CEFR C1 via `can-do.md` [V-doc]; reference choices [I].

### `synonym-precision`
- **Form:** Near-synonym sets with register and collocation differences: *anfangen*/*beginnen*, *bekommen*/*erhalten*/*kriegen*, *sehen*/*schauen*/*gucken*, *Arbeit*/*Stelle*/*Job*/*Beruf*, *scheinbar*/*anscheinend*, *sorgen*/*besorgen*, *lernen*/*studieren*, *kennen*/*wissen*. Band: across 1–8,000, refined at C1.
- **Use:** Choosing the precise word for meaning, register and region (*schauen* is more southern [I]).
- **Pitfalls:** *lernen* vs *studieren* (English, es, pt-BR, fr speakers), *kennen* vs *wissen* (English speakers; es, pt-BR and fr have a parallel *conocer/saber*, a positive transfer), *scheinbar* vs *anscheinend*.
- **Teach and prove:** Choose the best word for a context, explain the difference, register-choice. One productive use: the contextually correct choice in a writing or speaking task.
- **Sources:** CEFR C1 via `can-do.md` [V-doc]; Duden synonym dictionary [I].

### `colloquial-lexicon`
- **Form:** Informal and slang words: *krass*, *geil* (informal positive, vulgar origin), *Bock haben*, *Kohle*, *Knete* (money), *pennen*, *quatschen*, *labern*, *Alter* (address), youth words such as the yearly Jugendwort (Langenscheidt), regional colloquialisms (*Moin*, *Servus*). Band: outside the written-corpus ranks; better measured on subtitle corpora.
- **Use:** Films, series, social media and peer conversation; recognition first, careful use with friends.
- **Pitfalls:** Using slang in formal settings or with *Sie*. Dated slang sounds odd. *geil* has a vulgar history and is still avoided by some speakers [I].
- **Teach and prove:** Gloss in context from feed clips, register-choice, matching to neutral equivalents. One productive use: an appropriate colloquial word in an informal scene.
- **Sources:** CEFR C1 via `can-do.md` [V-doc]; Langenscheidt Jugendwort des Jahres [I]; word choices [I].

### `expressive-intonation`
- **Form:** Pitch range and contour for surprise, irony, impatience and emphasis; accented particles (*DOCH*, *JA*, *SCHON*, *BLOSS*); final rise and fall beyond the question patterns.
- **Use:** Understanding attitude in speech and conveying it; full detail in `docs/curriculum/phonology/de.md`.
- **Pitfalls:** Flat contours read as unfriendly (zh speakers transfer lexical tone habits; fr speakers phrase-final patterns). Irony missed when only words are read. English speakers' wider pitch range may sound exaggerated [I].
- **Teach and prove:** Listen-and-choose the attitude, Say-it. Excluded from level-up (D8); intonation is not scored from a transcript.
- **Sources:** Krech et al., *Deutsches Aussprachewörterbuch* [I]; map `de.md` §4 [V-doc].

### `standard-variety-pronunciation`
- **Form:** Austrian and Swiss Standard German features: final *-ig* as [ɪɡ̊] [V Standard German phonology, en.wikipedia.org/wiki/Standard_German_phonology, read 2026-12-09], voiceless *s* before vowels, alveolar or uvular *r*, initial *ch* as [k] in words like *Chemie* (south, AT, CH), Swiss [x] after front vowels where Germany has [ç], less aspiration and lenis stops, loanword stress (Austrian final stress in *Kaffee*, Swiss initial stress in *Büro*) [I].
- **Use:** Following Austrian and Swiss news, series and speakers; graded as accepted, never as an error (map variety policy).
- **Pitfalls:** Treating these forms as mistakes or as dialect (all learners). Learners from all groups need exposure; English speakers notice the *r* and aspiration differences first.
- **Teach and prove:** Listen-and-identify the variety, matching variant to Bundesdeutsch form. Recognition only; excluded from level-up (D8).
- **Sources:** Krech et al., *Deutsches Aussprachewörterbuch*, Austrian and Swiss sections [I]; Variantenwörterbuch [I]; map `de.md` variety policy [V-doc].

### `modal-particle-combinations`
- **Form:** Combinations in a fixed order, roughly *ja* before *denn* before *doch* before *eben*/*halt* before *wohl* before *mal* (e.g. *doch mal*, *ja wohl*, *denn eigentlich*, *halt mal*) [I]; stressed vs unstressed readings (*DOCH*, *JA*, *SCHON*, *BLOSS*); particles sit in the middle field, never in the Vorfeld in their particle use.
- **Use:** Fine attitudes: shared knowledge, mild impatience, resignation, softening requests.
- **Pitfalls:** Wrong order or particles in the Vorfeld (all learners). Overuse sounds odd; underuse sounds cold. No equivalents in English, es, pt-BR, fr, so learners translate with adverbs; zh learners may map sentence-final particles (*ba*, *ne*) too directly; hi speakers similarly with *to*, *hī* [I].
- **Teach and prove:** Choose the particle combination for an attitude, reorder tiles, listen-and-interpret. One productive use: an appropriate two-particle combination in the correct order in a scene.
- **Sources:** Hentschel & Weydt, Abtönungspartikeln [I]; map `de.md` §6 judgement 4 [V-doc].

### `debate-and-persuasion`
- **Form:** Argument moves: claim, evidence, anticipation of objections (*einwenden*, *Einwand*), refutation, concession (`advanced-concessive-clauses`), rhetorical questions, Konjunktiv II for hypotheticals.
- **Use:** Arguing a case at length in discussions, presentations and essays.
- **Pitfalls:** Too indirect or too blunt for the setting; missing counterargument handling. zh and hi speakers may avoid open confrontation; English speakers rely on understatement [I].
- **Teach and prove:** Scene target (debate), structured spoken or written argument with objection handling. One productive use: an argument that states, supports and defends a claim against an objection.
- **Sources:** CEFR Companion Volume C1 via `can-do.md` [V-doc].

### `explaining-cultural-references`
- **Form:** Explanation strategies: paraphrase, comparison, background (*sich beziehen auf*, *gemeint sein*), relative clauses and apposition.
- **Use:** Explaining German, Austrian and Swiss references (holidays, TV classics, political terms) to people who do not share them.
- **Pitfalls:** Assuming shared knowledge; confusing country-specific references (a German reference may mean nothing in Switzerland).
- **Teach and prove:** Mediation task: explain a reference to a named audience. One productive use: an accurate, adapted explanation.
- **Sources:** CEFR Companion Volume C1 mediation via `can-do.md` [V-doc].

### `idiomatic-fluency`
- **Form:** Idioms, particles and fixed expressions in natural use; idioms are labels drawn from a cited dictionary (not invented); common verb + noun idioms and particle use (`modal-particles`).
- **Use:** Natural speech without visible searching for words.
- **Pitfalls:** Translated idioms from the native language (all groups); idioms in the wrong register; overuse.
- **Teach and prove:** Choose the idiom for a context, gloss, scene target. One productive use: an idiom used appropriately in a scene.
- **Sources:** CEFR C1 via `can-do.md` [V-doc]; idiom wording from a cited dictionary [I].

### `irony-and-understatement`
- **Form:** Ironic praise, understatement (*nicht schlecht*, *nicht ganz unproblematisch*), intonation (`expressive-intonation`), particles (*ja*, *wohl*), quotation marks in writing.
- **Use:** Recognising and using irony in speech, columns and comedy.
- **Pitfalls:** Literal reading (all learners; zh and hi speakers when cues differ). English speakers expect British-style understatement to be read the same way [I].
- **Teach and prove:** Literal or ironic? recognition items from clips, explain-the-intent. One productive use: a recognisably ironic or understated remark in a scene, or correct explanation of one.
- **Sources:** CEFR C1 via `can-do.md` [V-doc].

### `steering-a-discussion`
- **Form:** Open questions, summarising (*zusammenfassend*, *zusammenfassen*, checking with *richtig verstehen*), weighing views, turn allocation in *Sie* or *du*.
- **Use:** Leading meetings and seminars.
- **Pitfalls:** Too directive (imperatives) or too passive. Mixed address forms.
- **Teach and prove:** Scene target as moderator. One productive use: a summary plus a steering question in a scene.
- **Sources:** CEFR Companion Volume C1 mediation via `can-do.md` [V-doc].

### `storytelling-and-anecdote`
- **Form:** Historic present for vividness, Präteritum vs Perfekt choice (Perfekt in southern speech), time connectors, direct speech, particles and listener-involving imperatives (*und dann*, *vorstellen*).
- **Use:** Telling a vivid anecdote with timing.
- **Pitfalls:** Mixing tenses randomly; overuse of Präteritum in speech (English speakers). Hindi and Chinese speakers may under-mark tense shifts.
- **Teach and prove:** Spoken or written anecdote with a scene target. One productive use: an anecdote with consistent tense and at least one deliberate tense shift.
- **Sources:** CEFR C1 via `can-do.md` [V-doc]; map `de.md` variety policy on the southern Perfekt [V-doc].

### `synthesis-of-sources`
- **Form:** Attribution (*laut*, *zufolge*, *nach Angaben*), Konjunktiv I (`konjunktiv-i-in-writing`), comparison connectors (*im Gegensatz zu*, *ebenso*, *während*).
- **Use:** Combining several sources into one account, each claim attributed.
- **Pitfalls:** Losing who said what; the writer's view mixed with sources (all learners).
- **Teach and prove:** Write a synthesis from two or three short sources. One productive use: a synthesis with correct attribution of each claim.
- **Sources:** CEFR Companion Volume C1 mediation via `can-do.md` [V-doc].

### `wordplay-and-humour`
- **Form:** Puns, compound-based wordplay (splitting or recombining compounds), double meanings of particles and prefixes, the styles of German-language comedy and cabaret (Kabarett).
- **Use:** Understanding comedy, headlines and advertising.
- **Pitfalls:** Missing the double reading of a compound; cultural knowledge gaps.
- **Teach and prove:** Explain-the-joke items from cited clips, recognition. One productive use: a correct explanation of a pun's two readings.
- **Sources:** CEFR C1 via `can-do.md` [V-doc]; Kabarett tradition [I].

### `written-cohesion`
- **Form:** Reference words (*dieser*, *jener*, *derselbe*, *dabei*, *hierbei*, *letzterer*), *da*-compounds pointing back, connectors (`argument-connectors`), Vorfeld choice for linking (`vorfeld-and-nachfeld`).
- **Use:** Linking a long text so it reads as one.
- **Pitfalls:** Subject-first sentences throughout; unclear pronoun reference; *jener* overused (dated).
- **Teach and prove:** Rewrite a paragraph for cohesion, choose the linking element. One productive use: a paragraph with varied Vorfeld links and clear reference.
- **Sources:** CEFR C1 via `can-do.md` [V-doc]; Duden vol. 4 [I].

### `register-switching`
- **Form:** Choice of *du*/*Sie*, lexis (colloquial vs neutral vs formal), syntax (verbal vs nominal), particles and reductions.
- **Use:** Moving between formal, neutral and informal German as a situation changes.
- **Pitfalls:** Stuck in one register; switching *du*/*Sie* without the social cue (offer of *du* comes from the older or higher-status person in traditional norms [I]).
- **Teach and prove:** Rewrite a message for another audience, scene with a register change. One productive use: a correct register shift in a scene.
- **Sources:** CEFR C1 via `can-do.md` [V-doc].

### `online-tone-and-register`
- **Form:** Platform norms (*du* is common on social media, *Sie* in professional networks and customer service varies), emoji and abbreviations (*LG*, *VG*, *MfG*), capital *Sie* online.
- **Use:** Adapting tone to platform and audience.
- **Pitfalls:** *MfG* can read as curt [I]; *Sie* in a casual community or *du* in a formal one.
- **Teach and prove:** Choose the register for a platform, rewrite a post. One productive use: an appropriate post or reply for a named platform.
- **Sources:** CEFR C1 via `can-do.md` [V-doc]; norms [I].

### `strong-language-awareness`
- **Form:** Swear words and insults by strength (scatological ones are the commonest mild swearwords in German [I]), taboo and slur categories, the legal offence of insult (*Beleidigung*) [I].
- **Use:** Recognising strength in films and conversation; not producing it [I].
- **Pitfalls:** Underestimating strength (all learners); translating native swearing directly. Insulting a police officer or official can be a punishable offence in Germany [I].
- **Teach and prove:** Rank-by-strength and recognition items; no production. Recognition only; counts for level-up only after FE-21, or, if the owner prefers, with a register-choice proof (replace a taboo word with a neutral one) (map §6 item 11).
- **Sources:** CEFR C1 via `can-do.md` [V-doc]; legal note [I].

### `literary-and-journalistic-register`
- **Form:** Narrative Präteritum, Konjunktiv I in journalism, extended attributes, stylistic Vorfeld choices, *erlebte Rede* (free indirect speech) in fiction [I].
- **Use:** Reading literary prose and quality journalism.
- **Pitfalls:** Taking narrative Präteritum as formal only; missing who speaks in free indirect speech.
- **Teach and prove:** Comprehension and genre-identification items, rewrite a news paragraph in report style. One productive use: a short report in journalistic register with correct Konjunktiv I.
- **Sources:** CEFR C1 via `can-do.md` [V-doc]; Duden vol. 4 [I].

### `dialect-awareness`
- **Form:** Dialect areas: Low German (no High German consonant shift: *Water*, *maken*), Central German (e.g. Hessian, Saxon, Rhenish), Upper German (Bavarian-Austrian, Alemannic including Swiss German, Swabian) [I]; Swiss diglossia: Swiss German dialects spoken in nearly all spoken settings, Standard German written and in formal broadcast [I]; greetings as single forms (*Moin*, *Servus*, *Grüezi*).
- **Use:** Recognising which area a clip comes from and following it with standard subtitles; never producing dialect.
- **Pitfalls:** Calling Austrian or Swiss Standard German "dialect" (all learners); treating Swiss German as easy for standard learners. Learners may imitate dialect forms in standard speech.
- **Teach and prove:** Identify-the-area listening items, match dialect form to standard form, mediation (retell the clip in standard German). Recognition only (the map description ends "recognition only"); the retelling of a dialect clip in standard German is mediation practice, not the mastery proof; counts for level-up only after FE-21 (map §6 item 11).
- **Sources:** Variantenwörterbuch [I]; Ammon 1995 [I]; map `de.md` variety policy [V-doc].

### `amtsdeutsch`
- **Form:** Administrative lexis: *Bescheid*, *Antrag*, *Frist*, *Widerspruch*, *Rechtsbehelfsbelehrung*, *Aktenzeichen*, *Anlage*, *gemäß*, *hiermit*, *bezüglich*, *unverzüglich*, *zwecks*; nominal style, passive, genitive chains; *Leichte Sprache* and *Einfache Sprache* as plain-language alternatives.
- **Use:** Reading official letters and notices and explaining them in plain language (mediation).
- **Pitfalls:** Missing a *Frist* or the *Rechtsbehelfsbelehrung* (the legal remedy, often a one-month deadline for objection in Germany [I]). *Bescheid* (official decision) vs *Bescheid sagen* (let know). All learners struggle with nominal density.
- **Teach and prove:** Read a sample notice and answer task questions, rewrite into plain German. One productive use: a correct plain-language explanation of what an official letter requires and by when.
- **Sources:** BAMF Rahmencurriculum [I]; Duden vol. 4 [I]; legal deadline [I].

## C2

### `literary-and-archaic-forms`
- **Form:** Dative *-e* (*dem Manne*, fixed in *zu Hause*, *nach Hause*), strong Konjunktiv II forms (*stürbe*, *hülfe*, *würfe*, *begänne*/*begönne*, *stünde*/*stände*), *ward* for *wurde*, genitive objects (`genitive-objects-and-rare-government`), postposed uninflected adjectives in poetry, the relative *welcher*, older word order in fixed expressions.
- **Use:** Reading older literature, songs, poems and fixed expressions; not for active modern use.
- **Pitfalls:** Taking archaic forms as errors or as modern norms (all learners). Using strong Konjunktiv II forms in speech, which sounds stilted.
- **Teach and prove:** Recognition and modernisation items (transform old form into modern form). Mainly receptive; one productive use: correct modernisation of an archaic form.
- **Sources:** Duden vol. 4, historical and literary forms [I].

### `stylistic-word-order`
- **Form:** Marked Vorfeld (object or predicate fronting for contrast), verb-first narrative openings in jokes and storytelling, Ausklammerung for rhythm, middle-field order (pronouns before nouns, given before new, definite before indefinite), end-weight for the focus.
- **Use:** Control of emphasis and information structure across long sentences.
- **Pitfalls:** Marked orders used without a reason; neutral order where emphasis needs a marked one. Learners from all groups over-apply a single safe order.
- **Teach and prove:** Rewrite for a given focus, choose the best order in context. One productive use: a deliberately marked order that fits the context.
- **Sources:** Duden vol. 4, Wortstellung and Informationsstruktur [I].

### `orthography-variants`
- **Form:** The 1996 reform and its 2004/2006 revisions: *ss* after short vowels (*dass*, older *daß*), three identical consonants in compounds (*Schifffahrt*), changes in separate and joined writing and capitalisation; Swiss spelling uses *ss* for *ß* throughout [I]; the capital *ẞ* is permitted [I]. The updated rules and word list binding since 1 July 2024 removed rare Germanised variants (*Jogurt*, *Spagetti*, *Tunfisch*, *Panter*, *Exposee*) and added new loans (*timen*, *mailen*, *liken*) [V].
- **Use:** Reading texts printed before 1996 and Swiss texts; knowing which variants are now standard.
- **Pitfalls:** Taking *daß* or *Schiffahrt* as errors in old texts, or copying them into new writing. Swiss *ss* read as an error (all learners).
- **Teach and prove:** Identify old vs current spelling, convert. One productive use: correct current spelling of a word given in pre-reform spelling.
- **Sources:** Rat für deutsche Rechtschreibung, press release of 3 July 2024, https://www.rechtschreibrat.com/DOX/RfdR_PM_2024-07-03_Aktualisierung_Regelwerk.pdf [V], read 2026-12-09; 1996 and 2006 reform history [I].

### `connotation-and-nuance`
- **Form:** Connotations of near-synonyms, including historically loaded words from National Socialist usage (*völkisch*, *Endlösung*, *Sonderbehandlung*, *entartet*, *Lebensraum*) and contested group labels (*Flüchtling* vs *Geflüchtete*, *Asylant* as pejorative vs *Asylbewerber*). Band: ranks beyond ~8,000 for many items.
- **Use:** Choosing words that carry the intended stance; recognising loaded language in texts.
- **Pitfalls:** Using a loaded word innocently (all learners; translations from native languages can land on them). Missing a pejorative nuance.
- **Teach and prove:** Rank-by-connotation, explain-the-difference, choose for a context. One productive use: a justified choice between near-synonyms for a given stance.
- **Sources:** CEFR C2 via `can-do.md` [V-doc]; historical semantics [I].

### `rare-and-literary-lexicon`
- **Form:** Rare, literary and dated words: *gewahr werden*, *alsbald*, *fürwahr*, *Antlitz*, *Odem*, *gleichwohl*, *mithin*, *ob* as an archaic preposition. Band: ranks 8,001–12,000 and the open band above [V-doc: `frequency/de.md` Lessons and feed].
- **Use:** Reading literature and essays.
- **Pitfalls:** Using them in modern speech (sounds ironic or archaic).
- **Teach and prove:** Gloss in context, register labelling. Mainly receptive; one productive use: correct paraphrase of a rare word in context.
- **Sources:** CEFR C2 via `can-do.md` [V-doc]; map `de.md` §3 [V-doc].

### `prosody-for-precision`
- **Form:** Full control of accent placement, rhythm and melody (`contrastive-focus-accent`, `expressive-intonation`) to disambiguate scope and attitude.
- **Use:** Precise spoken meaning in debate and presentation.
- **Pitfalls:** Residual native prosody (fr phrase-final stress, zh tone carry-over, es and pt-BR syllable-timed rhythm, hi stress patterns) [I].
- **Teach and prove:** Listen-and-choose meaning, Say-it with target prosody. Excluded from level-up (D8).
- **Sources:** Krech et al., *Deutsches Aussprachewörterbuch* [I].

### `regional-accents`
- **Form:** Regionally coloured standard and accents: Berlin *g* as [j] (*jut*), Swabian [ʃ] before *t* in more positions, Saxon lenisation and vowel colour, Bavarian and Austrian vowels and *r*, northern *Moin* region features, Swiss Standard rhythm [I].
- **Use:** Following regional speech at natural speed.
- **Pitfalls:** Mishearing lenised consonants and shifted vowels (all learners).
- **Teach and prove:** Listening identification and comprehension items. Recognition only; excluded from level-up (D8).
- **Sources:** Variantenwörterbuch [I]; map `de.md` variety policy [V-doc].

### `allusion-and-wordplay`
- **Form:** Allusions to literature, history, advertising and proverbs; altered proverbs in headlines; sophisticated puns (`wordplay-and-humour`).
- **Use:** Understanding and making allusions in writing and speech.
- **Pitfalls:** Missing the source of an altered quotation; allusions that do not land across cultures.
- **Teach and prove:** Identify-the-source and explain items. One productive use: correct explanation, or a fitting allusion in a scene.
- **Sources:** CEFR C2 via `can-do.md` [V-doc].

### `building-consensus`
- **Form:** Summaries of common ground, conditional proposals (Konjunktiv II), concessions, *Kompromiss*, *sich einigen auf*.
- **Use:** Guiding complex discussions towards agreement.
- **Pitfalls:** Too directive; missing the *auf* in *sich einigen auf*.
- **Teach and prove:** Scene target as mediator. One productive use: a consensus proposal that integrates two positions.
- **Sources:** CEFR C2 via `can-do.md` [V-doc].

### `explaining-how-a-text-works`
- **Form:** Metalanguage (*Argumentation*, *These*, *Beleg*, *Stilmittel*, *Wertung*, *Ironie*), reporting verbs, Konjunktiv I.
- **Use:** Explaining how a text presents facts and arguments, including slant and irony.
- **Pitfalls:** Summarising content instead of analysing method.
- **Teach and prove:** Analyse a short text in writing. One productive use: an analysis that names a technique and its effect.
- **Sources:** CEFR C2 via `can-do.md` [V-doc].

### `fine-modification`
- **Form:** Degree words (*durchaus*, *keineswegs*, *weitgehend*, *ansatzweise*, *geradezu*), particles, hedges and intensifiers in combination.
- **Use:** Conveying fine shades of meaning.
- **Pitfalls:** *durchaus* (quite, by all means; with *nicht*: not at all) misread by English speakers as "throughout"; *keineswegs* vs *nicht unbedingt* confused; intensifier stacking.
- **Teach and prove:** Choose the modifier for a precise degree, rewrite. One productive use: an appropriate fine modifier in writing.
- **Sources:** CEFR C2 via `can-do.md` [V-doc]; Hentschel & Weydt [I].

### `genre-conventions`
- **Form:** Structure and style of reports, reviews, essays (*Erörterung*), complex letters; expected formulas and paragraphing.
- **Use:** Writing in a genre the reader expects, as in the Goethe C2 tasks [I].
- **Pitfalls:** Transferring native genre structure (e.g. delayed thesis) [I].
- **Teach and prove:** Write a text in a named genre with a checklist. One productive use: a text that meets the genre's structure.
- **Sources:** CEFR C2 via `can-do.md` [V-doc]; Goethe C2 GDS exam specification [I].

### `managing-online-friction`
- **Form:** De-escalation moves (acknowledging, clarifying, moving to private messages), register control (`online-tone-and-register`).
- **Use:** Anticipating and defusing misunderstandings and emotional reactions online.
- **Pitfalls:** German directness misread as aggression, or the reverse [I].
- **Teach and prove:** Reply-to-a-heated-comment scene. One productive use: a de-escalating reply in an appropriate register.
- **Sources:** CEFR C2 via `can-do.md` [V-doc].

### `self-repair-and-restructuring`
- **Form:** Repair markers (*beziehungsweise*, *oder vielmehr*, *ich meine*), restructuring around a gap (paraphrase, nominal to verbal switch).
- **Use:** Smooth recovery so listeners hardly notice.
- **Pitfalls:** Restarting sentences; visible searching.
- **Teach and prove:** Say-it tasks with an imposed gap. One productive use: a smooth restructuring in speech.
- **Sources:** CEFR C2 via `can-do.md` [V-doc].

### `social-meaning-of-variation`
- **Form:** What regional, social and generational variation signals: Swiss diglossia (dialect as the unmarked spoken norm, Standard as distant or formal) [I]; the Austrian dialect-standard continuum [I]; prestige and stigma of German regional accents [I]; multiethnolectal youth speech (Kiezdeutsch) [I].
- **Use:** Interpreting what a speaker's variety says about context and identity.
- **Pitfalls:** Ranking varieties as correct or wrong; stereotyping.
- **Teach and prove:** Explain-the-choice items from clips, mediation. One productive use: a correct explanation of why a speaker uses a variety in a context.
- **Sources:** Ammon 1995 [I]; CEFR C2 via `can-do.md` [V-doc].

### `institutional-and-diplomatic-register`
- **Form:** Titles and forms of address (*Herr Dr.*, *Frau Professorin*, Austrian use of academic and professional titles in address [I]), formal speech conventions, Konjunktiv II and passive for diplomatic distance.
- **Use:** Institutional letters, formal public speech, diplomacy.
- **Pitfalls:** Omitting titles in Austria or formal settings; over-familiarity.
- **Teach and prove:** Write or deliver a formal address with a scene target. One productive use: correct titles and formal register in a scene.
- **Sources:** CEFR C2 via `can-do.md` [V-doc]; Austrian title use [I].

### `cross-cultural-mediation`
- **Form:** Explaining norms: directness, punctuality, *du*/*Sie*, titles, quiet hours and Sunday rest, shop closing times [I].
- **Use:** Mediating between people from German-speaking and other communities.
- **Pitfalls:** Stereotypes presented as rules; country differences ignored.
- **Teach and prove:** Mediation scene explaining a norm to a named audience. One productive use: an accurate, balanced explanation.
- **Sources:** CEFR C2 via `can-do.md` [V-doc]; norms [I].
