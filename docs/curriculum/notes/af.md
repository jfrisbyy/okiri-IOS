# Afrikaans (af): grammar and usage notes

```gate
language: af
concepts: 204
written_by: workflow notes agents, 2026-12-09
```

These are the grammar and usage notes for the Afrikaans concept map (`docs/curriculum/af.md`), one entry per concept id in map order, grouped by CEFR level, in the format of `docs/languages/STANDARD.md` §2.2. They tell a lesson writer the forms, use, learner pitfalls (for speakers of English, Spanish, Simplified Chinese, Hindi, Brazilian Portuguese and French) and how to teach and prove each concept. Every factual claim carries an evidence tag: [V] verified on 2026-12-09 against the named source, [V-doc] taken from another Okiri document, [V-att] attested in a named corpus, [I] the authors' knowledge, unverified and to be checked. The notes were written by AI agents only; no native speaker has checked them. Target-language material is limited to labels and single forms, with no invented example sentences.

**Tagging rule (resolver, 2026-12-09, after review A).** In every entry, a claim in Form, Use, Pitfalls or Teach and prove that carries no inline tag is **[I]** unless the source it rests on is named with a tag in that entry's Sources line. In particular every native-language pitfall statement without an inline tag is [I]. Wikipedia is always cited as [V, secondary], never as bare [V].

**Item types (resolver, 2026-12-09, after review B).** The counted proof of mastery must use an item type the app has today: choose-the-form, typed fill-blank, transform, translate, Say-it or scene target (STANDARD §2.2; the app's `multipleChoice`/`fillBlank`/`trueFalse`/`translation` items [V-doc: `Models.swift`, `LessonLibraryWire.swift` as cited by review B]). Where an entry names tile ordering, word-order build, picture match, picture description, map task, clock matching, family-tree matching, sort or dictation, that item is **practice only** and depends on an item type not yet built (readiness brief `docs/languages/af.md` §2.3 [V-doc]); its counted equivalent is a typed transform or translate item with word-order checking (for word order), or a choose-the-form or translate item (for pictures, maps, clocks and family trees).

**Frequency bands.** Vocabulary bands in these notes use the band numbers and the level-to-band table of `docs/curriculum/frequency/af.md` "Targets and bands" and "Lessons and feed" [V-doc: frequency/af.md], which is the band source of record.

## A1

### `one-article-die`
- **Form:** The definite article is *die* for every noun, singular and plural; the indefinite article is *'n*, pronounced as a schwa [ə]. There is no grammatical gender and no case, so nothing on the article or noun changes for function. When a sentence starts with *'n*, the *'n* stays lower case and the next word takes the capital.
- **Use:** *die* marks a known or specific thing, *'n* one unspecified thing; plurals and mass nouns take no indefinite article. Generic statements often use the bare plural, as in English.
- **Pitfalls:** Spanish, French and Brazilian Portuguese speakers look for a gendered article (*der/het*-style or *el/la*) and over-think it; Chinese and Hindi speakers, with no articles, leave *die* and *'n* out. English speakers say *'n* as "an" or "a" with a full vowel, and capitalise *'n* at the start of a sentence.
- **Teach and prove:** Choose-the-form (*die* / *'n* / nothing), typed fill-blank, Say-it with *'n* as a schwa. One productive use: a correct article choice in a learner-produced noun phrase (typed or spoken), with *'n* not said as "an".
- **Sources:** Wikipedia, "Afrikaans grammar" (articles section), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09]; capitalisation after sentence-initial *'n*: AWS rule [I] (the readiness brief `docs/languages/af.md` §2.3 flags it for checking [V-doc]); DON, chapter on the article [I].

### `no-person-endings`
- **Form:** One present form for every person: the verb stem (*werk*, *praat*, *eet*) with *ek*, *jy*, *hy*, *ons*, *hulle* alike. *to be* is *is* and *to have* is *het* for every person; their infinitives are *wees* and *hê*. No ending marks person or number.
- **Use:** The present covers the English simple present, the present progressive and, with a time word, the near future.
- **Pitfalls:** Spanish, French, Brazilian Portuguese and Hindi speakers add or expect person endings (a German- or Dutch-style *-t* or *-en* also turns up in learners who know those languages). English speakers add the third-person *-s* pattern by analogy and use *wees* or *hê* instead of *is* or *het* in the present. Chinese speakers find this easy (positive).
- **Teach and prove:** Choose-the-form (*is* / *wees*; *het* / *hê*), tile ordering, typed fill-blank. One productive use: a correct uninflected present verb with any subject in a learner-produced clause.
- **Sources:** Wikipedia, "Afrikaans grammar" (verbs), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09]; DON, chapter on the verb [I]; contrast notes, `docs/curriculum/af.md` §5 [V-doc].

### `personal-pronouns`
- **Form:** Subject: *ek*, *jy*, *u*, *hy*, *sy*, *dit*, *ons*, *julle*, *hulle*. Object: *my*, *jou*, *u*, *hom*, *haar*, *dit*, *ons*, *julle*, *hulle*. The plural pronouns have one form for subject and object. *sy* is both "she" and "his" (possessive), told apart by position.
- **Use:** *jy* is the everyday singular "you", *u* the formal one (see `jy-u-and-titles`); *julle* is plural "you". *hy* and *sy* refer to people (and *hy* also to some things in speech); *dit* to things and situations.
- **Pitfalls:** English speakers confuse object *my* with possessive *my* (they look the same; no harm) and expect a different form for "me" and "my". Spanish and Brazilian Portuguese speakers drop the subject pronoun (pro-drop), which Afrikaans does not allow in standard sentences. Chinese speakers mix *hy* and *sy* in speech (Mandarin spoken *tā* does not mark gender). Hindi and French speakers may use *u* too widely for "polite you".
- **Teach and prove:** Choose-the-form (subject vs object), typed fill-blank, transform (noun phrase to pronoun). One productive use: a correct subject or object pronoun in a learner-produced clause.
- **Sources:** Wikipedia, "Afrikaans grammar" (pronouns table: *ek/my*, *jy, u/jou, u*, *hy, sy, dit/hom, haar, dit*, *ons/ons*, *julle/julle*, *hulle/hulle*), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09]; DON, chapter on pronouns [I].

### `verb-second`
- **Form:** In a main clause the finite verb is the second element. If anything other than the subject comes first (a time word such as *vandag*, a place, an object), the subject moves to the slot right after the verb (inversion). The non-finite verbs (infinitive, participle) go to the end of the clause.
- **Use:** Fronting sets the topic or the frame (time, place) without changing the basic meaning; it is extremely common in speech and writing.
- **Pitfalls:** English speakers keep subject-verb order after a fronted adverb (the most persistent error, map §5). Spanish, French and Brazilian Portuguese speakers do the same. Chinese speakers keep the time word before the verb but do not invert. Hindi speakers, used to verb-final order, put the finite verb at the end of a main clause.
- **Teach and prove:** Tile ordering with a fronted time word, transform (move the time word to the front), typed answers. One productive use: a learner-produced main clause with a fronted non-subject and correct inversion.
- **Sources:** Wikipedia, "Afrikaans grammar" (word order: finite verb second in main clauses), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09]; `launch-languages.md` §3.4 Dutch notes, pattern shared with Afrikaans [V-doc]; DON, chapter on word order [I].

### `questions`
- **Form:** Yes/no questions put the finite verb first, then the subject. Question words (*wat*, *wie*, *waar*, *wanneer*, *hoe*, *hoekom*, *hoeveel*, also *watter*) come first and the verb follows in second place. Statement word order with rising intonation also works as a question in speech.
- **Use:** Verb-first for yes/no questions; question word plus verb for information questions. Tags such as *nè?* and *of hoe?* confirm or soften [I].
- **Pitfalls:** English speakers insert a "do"-type helper or keep subject-verb order after the question word. Chinese speakers put the question word in the place of the answer and add a final particle. Hindi speakers put the question word next to the verb. Spanish, Portuguese and French speakers rely only on intonation and forget inversion in writing.
- **Teach and prove:** Transform (statement to yes/no question), tile ordering, choose the question word, Say-it with rising intonation. One productive use: a learner-produced question with correct verb position.
- **Sources:** Wikipedia, "Afrikaans grammar" (word order), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09]; DON, chapter on questions [I]; tags [I].

### `double-negation`
- **Form:** Negation is *nie ... nie*: the first *nie* after the finite verb (or before the negated part), the second at the very end of the clause. If the first *nie* already falls at the end, only one *nie* is used. *geen*, *niks*, *niemand*, *nêrens* and *nooit* also take the final *nie*. *moet nie* contracts to *moenie*.
- **Use:** Obligatory in standard Afrikaans for every negative clause that does not end on its first negator. The final *nie* marks the end of the negated domain.
- **Pitfalls:** English and Chinese speakers drop the final *nie* (the error natives notice first, map §6). French speakers map *ne ... pas* and put the second part right after the verb, not at the end. Spanish speakers transfer *no ... nada* order. Brazilian Portuguese speakers have a sentence-final *não* in speech (positive bridge, map §5). Hindi speakers put a single negator before the verb.
- **Teach and prove:** Transform (affirmative to negative), tile ordering with both *nie*'s, choose-the-form (one or two *nie*), typed answers. One productive use: a learner-produced negative clause with the final *nie* where it is required (and not doubled where the first is final).
- **Sources:** Wikipedia, "Afrikaans grammar" (negation, *nie ... nie*, *moenie*), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09]; Biberauer's work on Afrikaans negation [I]; DON, chapter on negation [I].

### `plurals`
- **Form:** Two main suffixes: *-e* and *-s*; *-ers* in a few nouns (*kind*, *kinders*); stem changes with *-e*: a long vowel written single in the open syllable (*dag*, *dae*), *-f* becoming *-w-* (*hof*, *howe*), *-heid* becoming *-hede*, consonant doubling after a short vowel. Some Latin loans have two plurals (*museums* / *musea*). Units of measure take no plural after a number.
- **Use:** The plural is fixed per noun and learnt with it; there is no meaning difference between *-e* and *-s* nouns.
- **Pitfalls:** English, Spanish, French and Brazilian Portuguese speakers add *-s* everywhere. Chinese and Hindi speakers leave nouns unmarked after numbers (but note Afrikaans does mark the plural after most numbers). Learners who know Dutch use the Dutch *-en*.
- **Teach and prove:** Choose-the-form (singular to plural), typed fill-blank with each new noun, picture plural. One productive use: a correct plural form typed or said in a learner-produced phrase.
- **Sources:** Wikipedia, "Afrikaans grammar" (plurals: *dag/dae*, *hof/howe*, *-heid/-hede*, *kind/kinders*, *museums/musea*, units without plural), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09]; AWS plural rules [I].

### `diminutives`
- **Form:** Suffix by the final sound: **-ie** after most consonants (*p*, *k*, *f*, *s*, *g*, *ch*; *boekie*, *huisie*), with the consonant doubled after a short vowel (*koppie*, *vlaggie*) [I: the -ie default is not stated on the WP page]; *-jie* after *-d* or *-t* (*hondjie*); *-tjie* after a diphthong or *-ie* (*ruitjie*), and after a long vowel plus *l*, *n*, *r* [I]; *-etjie* after a short stressed vowel plus *l*, *m*, *n*, *r* (with doubling, *rammetjie*); after stressed *-ng*, WP states the rule as *-tjie*, with the examples *ringetjie* and *dingetjie* (written with *-etjie*) [V WP Afrikaans grammar, en.wikipedia.org/wiki/Afrikaans_grammar, read 2026-12-09]; *-pie* after *-m* following a long vowel or diphthong (*asempie*); *-kie* after unstressed *-ng* (the *g* dropped, *dorinkie*); *'tjie* after a single final *i*, *o*, *u* or stressed *a* (*foto'tjie*). Plural of a diminutive is *-s* [I: the WP page says nothing about the plural of diminutives]. Rules other than the -ie default and the plural: [V, secondary: WP "Afrikaans grammar", read 2026-12-09].
- **Use:** Smallness, affection, politeness and softening; very frequent in speech. Some diminutives are fixed words whose base is rare or different in meaning (the word for "girl", for "a little", for "cup") [I].
- **Pitfalls:** English, Chinese and Hindi speakers under-use diminutives and miss their friendly tone; Spanish and Brazilian Portuguese speakers (with *-ito/-inho*) grasp the use quickly (positive) but pick the wrong suffix. French speakers use them too rarely. All learners mis-pick between *-tjie*, *-jie* and *-etjie*.
- **Teach and prove:** Choose-the-suffix by final sound, typed fill-blank, recognition in clips. One productive use: a correct diminutive form of a known noun, typed or said.
- **Sources:** Wikipedia, "Afrikaans grammar" (diminutive rules: *hondjie*, *katjie*, *rammetjie*, *dorinkie*, *asempie*, *foto'tjie*), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09]; AWS diminutive spelling [I]; lexicalised diminutives [I].

### `perfect-past`
- **Form:** *het* plus the past participle, which is *ge-* plus the stem: *werk*, *het gewerk*. In a main clause *het* is in second place and the participle at the end. *hê* has the participle *gehad*; *wees* has *was* (and *het gewees*). Verbs with an unstressed prefix take no *ge-* (`participle-types`, A2).
- **Use:** The one past tense for almost every verb, covering English simple past, present perfect and much of the past progressive.
- **Pitfalls:** English speakers try to make a separate simple past and keep the participle next to *het*. French speakers look for an *être*-type auxiliary for motion verbs (Afrikaans uses *het* for all) [I]. French, Spanish and Brazilian Portuguese speakers expect an imperfect vs perfective split [I]. Chinese speakers omit the auxiliary. Hindi speakers find the verb at the end natural (positive) but may drop *het*.
- **Teach and prove:** Transform (present to past), tile ordering, typed fill-blank of the participle. One productive use: a learner-produced past clause with *het* in second position and *ge-* participle at the end.
- **Sources:** Wikipedia, "Afrikaans grammar" (perfect with *het* plus *ge-*; *hê* to *gehad*), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09]; DON, chapter on tense [I].

### `was-and-past-modals`
- **Form:** *was* is the past of *is*; *kon* (could) and *wou* (wanted to) are old preterites still in everyday use; *moes* and *sou* follow at A2 (`past-modals`). A few other preterites (*had*, *dag/dog*, *wis*, *werd*) are rare and recognition-only.
- **Use:** *was* for past states and descriptions (more frequent than *het gewees*); *kon* and *wou* for past ability and wish.
- **Pitfalls:** English speakers over-generalise and invent simple-past forms for other verbs. Learners who know Dutch or German expect a full simple past. Spanish, French and Portuguese speakers want an imperfect for descriptions; *was* fills part of that role. Chinese and Hindi speakers may use *is* plus a time word for the past.
- **Teach and prove:** Choose-the-form (*is* / *was*), typed fill-blank, recognition of *kon* and *wou* in listening. One productive use: *was* in a learner-produced past description; *kon* and *wou* recognition only at A1.
- **Sources:** Wikipedia, "Afrikaans grammar" (surviving preterites: *was*, *kon*, *sou*, *moes*, *wou*, *mog* archaic; rare *dag/dog*, *had*, *wis*, *werd*), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09]; DON [I].

### `modal-verbs`
- **Form:** *kan* (can), *moet* (must, have to), *wil* (want), *mag* (may, be allowed), *sal* (will, shall). The modal is the finite verb in second place; the main verb goes as a bare infinitive to the end of the clause. No *te* after these modals.
- **Use:** Ability, obligation, wish, permission and future or offers. *mag* is permission; *kan* is often used for permission in speech [I].
- **Pitfalls:** English speakers keep the main verb right after the modal. Spanish, French and Portuguese speakers do the same and add an infinitive marker. Chinese speakers keep verb-object order. Hindi speakers find the final verb natural (positive). Learners who know German confuse *wil* (want) with *will*/*sal*.
- **Teach and prove:** Tile ordering, transform (add a modal), typed fill-blank. One productive use: a learner-produced clause with a modal in second position and the infinitive at the end.
- **Sources:** Wikipedia, "Afrikaans grammar" (verbs; word order), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09]; DON, chapter on modals [I].

### `future-sal-and-gaan`
- **Form:** *sal* plus infinitive at the end; *gaan* plus infinitive at the end; the plain present plus a time word (*môre*, *volgende week*).
- **Use:** *sal* for will, promises, predictions and offers; *gaan* for intentions and things about to happen; the present with a time word for fixed plans. In speech *gaan* is very frequent [I].
- **Pitfalls:** English speakers put the main verb next to *sal*; learners who know German confuse *wil* and *sal*. Spanish, French and Portuguese speakers try to inflect a future. Chinese speakers rely on the time word only (acceptable with the present). Hindi speakers find the verb-final slot easy.
- **Teach and prove:** Choose *sal* / *gaan* / present, tile ordering, typed fill-blank. One productive use: a learner-produced future clause with *sal* or *gaan* and the infinitive at the end.
- **Sources:** Wikipedia, "Afrikaans grammar" (future with *sal*), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09]; *gaan* future and its frequency: DON [I].

### `possessive-se`
- **Form:** Possessive determiners before the noun: *my*, *jou*, *u*, *sy* (his), *haar*, *ons*, *julle*, *hulle* (also *hul*). After a name or noun phrase, *se* marks possession like English 's, written as a separate word.
- **Use:** *se* for people and, in speech, for things; *van* is the written alternative for things (B1, `van-in-writing`).
- **Pitfalls:** English speakers write *'s* or join *se* to the noun. Spanish, French and Portuguese speakers use *van* everywhere (their *de* order). Chinese speakers map *de* well onto *se* (positive). Hindi speakers map *kā/kī/ke* onto *se* (positive, order matches) but may inflect it. Everyone confuses *sy* "his" with *sy* "she".
- **Teach and prove:** Choose-the-form, transform (two nouns to a *se* phrase), typed fill-blank. One productive use: a learner-produced possessive phrase with *se* or a possessive determiner.
- **Sources:** Wikipedia, "Afrikaans grammar" (possessive pronouns *sy*, *hul*, *jul*), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09] (the page does not describe *se*); *se* as possessive marker: DON [I].

### `separable-verbs`
- **Form:** Verbs with a stressed particle (*op*, *af*, *aan*, *uit*, *terug*, *in*, *weg*, *saam*): in a main clause in the present the verb is second and the particle goes to the clause end. The particle and verb are joined in the infinitive and in verb-final positions; in the participle *ge-* goes between them (*opstaan*, *opgestaan*). With *te*: particle, *te*, verb.
- **Use:** Very frequent everyday verbs (getting up, phoning, switching off, coming back). The particle often changes the meaning.
- **Pitfalls:** English speakers (phrasal verbs) leave the particle next to the verb. Spanish, French, Portuguese and Chinese speakers do not expect a split verb and lose the particle in long clauses. Hindi speakers (with compound verbs) cope better with the final slot. All learners put *ge-* before the particle.
- **Teach and prove:** Tile ordering, transform (infinitive to main clause; present to past), recognition of the split in listening. One productive use: a learner-produced main clause with the particle correctly at the end, or a correct *op-ge-* participle.
- **Sources:** Wikipedia, "Afrikaans grammar" (separable verbs; *opstaan*, *opgestaan*, *reghelp*, *reggehelp*), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09]; `launch-languages.md` §3.4 Dutch notes, shared pattern [V-doc].

### `imperatives-and-moenie`
- **Form:** The bare stem is the imperative for one or several people (*kom*, *wag*, *sit*); *asseblief* softens it; *moenie* (from *moet nie*) is "don't", with the final *nie* where needed; *kom ons* plus infinitive for "let's". Separable verbs split: verb first, particle at the end.
- **Use:** Instructions, directions, warnings and invitations. A bare imperative can sound abrupt to adults you do not know; *asseblief* or a question form (`polite-requests`) is kinder.
- **Pitfalls:** English speakers write *moet nie* or drop the final *nie* after *moenie* in longer clauses. Spanish, French and Portuguese speakers look for plural or polite imperative endings. Chinese speakers use a bare verb (positive) but omit *asseblief*. Hindi speakers transfer the polite *-iye* idea and may over-soften.
- **Teach and prove:** Transform (statement to instruction, instruction to *moenie*), choose-the-form, Say-it. One productive use: a learner-produced instruction or *moenie* prohibition with correct word order.
- **Sources:** Wikipedia, "Afrikaans grammar" (*moenie* from *moet nie*), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09]; *kom ons*, imperative form: DON [I].

### `basic-prepositions`
- **Form:** *in*, *op*, *by*, *na*, *van*, *met*, *uit*, *vir*, *aan*, plus *oor*, *onder*, *voor*, *agter*, *langs* and *tussen* as needed. The noun after a preposition does not change; pronouns take the object form.
- **Use:** *na* for motion to a place, very often with postposed *toe* closing the phrase (*na* ... *toe*), and a bare place noun plus *toe* (*huis toe*) [I]; *by* for at someone's place; *vir* for "for" and for "to" with people after verbs of giving and telling in speech; *met* for "with"; *van* for "from/of".
- **Pitfalls:** English speakers use *na* for "after" only and *aan* for "to". Spanish, French and Portuguese speakers map *a/à* onto one preposition and *de* onto *van* everywhere. Chinese speakers (with coverbs and postposed locatives) drop the preposition. Hindi speakers, used to postpositions, put the word after the noun. Learners who know Dutch use *naar* or *voor*. All learners leave out directional *toe* or confuse it with *toe* "then" and *toe* "when" (`everyday-connectors`) [I].
- **Teach and prove:** Choose-the-form in context, typed fill-blank, translate a going-to-a-place phrase with *na ... toe* (picture prepositions as practice only). One productive use: a correct preposition in a learner-produced phrase of place, direction or person; a going-to phrase counts with or without *toe*.
- **Sources:** DON, chapter on prepositions [I]; *na ... toe* in speech [I]; contrast notes, `docs/curriculum/af.md` §5 [V-doc].

### `daar-is`
- **Form:** *daar is* for "there is" and "there are" (no plural form, since *is* does not inflect); the spoken contraction *daar's*; past *daar was*. With a negative: *daar is geen ... nie* or *daar is nie ... nie*.
- **Use:** Introducing what exists or is present in a place; very frequent in speech and in descriptions.
- **Pitfalls:** English speakers look for a plural "are" form. Spanish (*hay*), French (*il y a*) and Portuguese (*tem/há*) speakers use *het* by analogy with "have". Chinese speakers (with *yǒu*) say *het* too. Hindi speakers put *is* at the end. All learners forget the final *nie* after *geen*.
- **Recognition forms (added 2026-12-09 after review B):** *dis* (*dit is*) and pronoun plus *'s* (*hy's*, *ek's*) are frequent in speech and informal writing [I]; recognised from A1 with choose-the-meaning items, accepted in production, never required.
- **Teach and prove:** Choose-the-form, typed fill-blank, recognition of *daar's*, *dis* and pronoun plus *'s* in listening (picture description as practice only). One productive use: a learner-produced *daar is* or *daar was* clause with correct agreement-free form.
- **Sources:** DON, chapter on existential sentences [I]; *daar's* in speech [I].

### `coordinating-conjunctions`
- **Form:** *en* (and), *maar* (but), *of* (or) and *want* (because, coordinating) join two main clauses; the clause after them keeps main-clause order with the verb second. *of* also means "whether" as a subordinator (A2), which sends the verb to the end.
- **Use:** Linking ideas at A1 without word-order changes; *want* is the spoken "because" (`want-vs-omdat`, A2).
- **Pitfalls:** English, Spanish, French and Portuguese speakers invert after *en* when a time word follows, or send the verb to the end after *want* by analogy with *omdat*. Chinese and Hindi speakers drop the conjunction between clauses. Hindi speakers may put *want* at the end.
- **Teach and prove:** Join two clauses (tile ordering), choose the conjunction, typed answers. One productive use: two learner-produced clauses joined by *en*, *maar*, *of* or *want* with verb-second order kept.
- **Sources:** DON, chapter on conjunctions [I].

### `compound-nouns`
- **Form:** Noun compounds are written as one word (AWS); the last part is the head and carries the meaning class, the earlier parts modify it. Linking elements *-s-* and *-e-* occur in some compounds [I]. Hyphens appear where vowels would clash or with names and abbreviations (AWS) [I].
- **Use:** Very productive in everyday words and signs; reading right-to-left gives the meaning ("a kind of X").
- **Pitfalls:** English speakers write compounds as two words. Spanish, French and Portuguese speakers read the first part as the head (their head-first order). Chinese speakers handle head-final compounds well (positive). Hindi speakers too (positive) but write spaces.
- **Teach and prove:** Match the parts to a picture, choose which part is the head, typed spelling as one word. One productive use: a known compound typed as one word in a learner-produced phrase.
- **Sources:** AWS, rules on compounds and hyphens [I]; head-final compounds: DON [I].

### `frequent-adjective-forms`
- **Form:** Before a noun some adjectives add *-e* and some change: *goed* to *goeie*, *oud* to *ou*, *hoog* to *hoë*, *laag* to *lae*; many short frequent ones stay the same (*groot*, *klein*, *mooi*). After *is* (predicative) the adjective is always bare.
- **Use:** The frequent pairs are learnt as words at A1; the rules come at A2 (`adjective-endings`).
- **Pitfalls:** English, Chinese and Hindi speakers forget the change (*goed* before a noun). Spanish, French and Portuguese speakers try to agree with gender or number and put the adjective after the noun. Learners who know Dutch transfer Dutch *-e* rules, which differ.
- **Teach and prove:** Choose-the-form (predicative vs before a noun), matching pairs, typed fill-blank. One productive use: a correct attributive form of a frequent adjective in a learner-produced noun phrase.
- **Sources:** Wikipedia, "Afrikaans grammar" (adjectives: *goed/goeie*, *laag/lae*, *hoog/hoë*, *oud/ou*), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09]; AWS [I].

### `everyday-vocab`
- **Form:** The top of the spoken frequency list (people, things, time, quantities, function words), roughly the first several hundred lemmas of the planned list (`docs/languages/af.md` §2) [V-doc]; band A1.
- **Use:** Daily conversation, signs and learner-directed clips.
- **Pitfalls:** Dutch-like look-alikes mislead learners who know Dutch or German; English speakers trust cognates whose meaning has shifted (`false-friends`, B1). Diminutive forms may be the frequent form, not the base.
- **Teach and prove:** Picture match, listen-and-choose, typed recall, Say-it. One productive use: the word typed or said correctly in a learner-produced phrase.
- **Sources:** Frequency plan, `docs/languages/af.md` §2 [V-doc]; list not yet built, so the band is a planning estimate [I].

### `numbers-time`
- **Form:** Numbers with units before tens, joined: *een-en-twintig*, *vyf-en-dertig* (hyphenated in the AWS spelling [I]); prices in rand and cents (*R*, *sent*); clock times with *half* (half to the next hour: *half drie* = 2:30), *kwart oor*, *kwart voor*, *voor* and *oor*; dates as day plus month.
- **Use:** Prices, phone numbers, times and dates in transactions and announcements.
- **Pitfalls:** English, Spanish, French, Portuguese and Chinese speakers say tens before units and read *half drie* as 3:30. Hindi speakers learn each Hindi number from 1 to 99 as its own word [I], so the regular Afrikaans pattern is new rather than hard. Learners mishear *twee* and *drie* in fast speech.
- **Teach and prove:** Listen-and-type digits, clock matching, typed fill-blank, Say-it a price. One productive use: a number, price or time correctly said or typed.
- **Sources:** DON, chapter on numerals [I]; *half* + next hour [I]; hyphen spelling AWS [I].

### `family-vocab`
- **Form:** *ma*, *pa*, *ouma*, *oupa*, *broer*, *suster*, *seun*, *dogter*, *oom*, *tannie*, *neef*, *niggie* and the like; band A1.
- **Use:** Talking about one's family; *oom* and *tannie* are also respectful address for older non-relatives (`jy-u-and-titles`).
- **Pitfalls:** *neef* and *niggie* cover both cousin and nephew/niece [I]; English speakers miss this. Hindi speakers expect separate words for maternal and paternal relatives. Spanish, French and Portuguese speakers look for gendered plurals.
- **Teach and prove:** Family-tree matching, typed recall, Say-it. One productive use: a family word used correctly in a learner-produced phrase.
- **Sources:** CEFR A1 domain [V-doc: `can-do.md` §1]; *neef/niggie* meanings [I].

### `food-drink-vocab`
- **Form:** Everyday food and drink, the braai, and South African dishes by name (for example *boerewors*, *biltong*, *melktert*, *pap*); band A1–A2.
- **Use:** Shops, cafés, the braai and home.
- **Pitfalls:** Dish names are proper food names, not translated. English speakers say the *aai* of *braai* as an English "eye" vowel without the final glide [I]; Spanish and French speakers read *-ie*/*-tjie* forms oddly. Loan names (*bobotie*, *sosatie*) feed `words-from-many-sources` [I].
- **Teach and prove:** Picture match, menu reading, typed recall. One productive use: a food word used correctly in an order or a like/dislike.
- **Sources:** CEFR A1 domain [V-doc: `can-do.md` §1]; dish names [I].

### `home-vocab`
- **Form:** Rooms, furniture and household objects (*kombuis*, *badkamer*, *slaapkamer*, *tafel*, *stoel*, *bed*); band A1.
- **Use:** Describing a home, finding things, simple instructions.
- **Pitfalls:** English speakers spell look-alikes the English way; learners who know Dutch use Dutch spellings. Plural forms must be learnt with each noun.
- **Teach and prove:** Picture match, typed recall, *daar is* description. One productive use: a home word with correct article or plural in a learner-produced phrase.
- **Sources:** CEFR A1 domain [V-doc: `can-do.md` §1]; word forms [I].

### `colors-vocab`
- **Form:** *rooi*, *blou*, *geel*, *groen*, *swart*, *wit*, *bruin*, *pienk*, *pers*, *grys*, *oranje*; band A1.
- **Use:** Describing things and clothes; after *is* bare, before a noun mostly unchanged [I].
- **Pitfalls:** *pers* means purple [V: af.wiktionary.org/wiki/pers, read 2026-12-09, adjective "rooiblou", /pɛrs/], not Persian; the spelling *pêrs* in WP "Afrikaans phonology" (after Donaldson 1993) is disputed and not taught until the owner's AWS check (map §6); Spanish and Portuguese speakers place colour after the noun; French speakers add agreement.
- **Teach and prove:** Picture match, typed recall. One productive use: a colour word correctly placed in a learner-produced noun phrase.
- **Sources:** CEFR A1 domain [V-doc: `can-do.md` §1]; forms [I].

### `body-vocab`
- **Form:** Main body parts (*kop*, *hand*, *voet*, *oog*, *oë*, *oor*, *mond*, *maag*, *rug*); band A1.
- **Use:** Pain and health at A2 (`health-vocab`), descriptions.
- **Pitfalls:** Irregular plurals (*oog*, *oë*) [V WP Afrikaans grammar, en.wikipedia.org/wiki/Afrikaans_grammar, read 2026-12-09]; English speakers confuse *oor* (ear) with *oor* (over, about).
- **Teach and prove:** Picture match, typed recall with plural. One productive use: a body word typed or said correctly.
- **Sources:** CEFR A1 domain [V-doc: `can-do.md` §1]; forms [I].

### `clothing-vocab`
- **Form:** Everyday clothes and sizes (*hemp*, *broek*, *rok*, *skoene*, *baadjie*, *hoed*); band A1.
- **Use:** Shopping, weather, describing people.
- **Pitfalls:** *broek* is trousers (not English "britches" usage) [I]; *hemp* has the plural *hemde* [V, secondary: Wikipedia "Afrikaans grammar"]; English speakers confuse *rok* (dress) with "rock".
- **Teach and prove:** Picture match, typed recall, choose plural. One productive use: a clothing word used correctly in a learner-produced phrase.
- **Sources:** CEFR A1 domain [V-doc: `can-do.md` §1]; *hemp/hemde*: https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09]; other forms [I].

### `weather-vocab`
- **Form:** Weather nouns and verbs with dummy *dit*: *dit* + weather verb (*reën*), *dit* + *is* + adjective (*warm*, *koud*); *son*, *wind*, *wolke*; seasons *somer*, *herfs*, *winter*, *lente*; band A1.
- **Use:** Small talk and posts; southern-hemisphere seasons (summer in December) [I].
- **Pitfalls:** Spanish, Portuguese and Chinese speakers drop the dummy *dit*. Northern-hemisphere learners map months to the wrong season. Hindi speakers expect monsoon-based seasons.
- **Teach and prove:** Picture match, choose-the-form with *dit*, typed recall. One productive use: a learner-produced weather clause with *dit*.
- **Sources:** CEFR A1 domain [V-doc: `can-do.md` §1]; forms and seasons [I].

### `places-town-vocab`
- **Form:** Shops, services and places as on signs (*winkel*, *apteek*, *bank*, *hospitaal*, *poskantoor*, *skool*, *stasie*); band A1.
- **Use:** Signs, directions, plans.
- **Pitfalls:** Compound place names read right-to-left (`compound-nouns`); English speakers misread *apteek*.
- **Teach and prove:** Sign reading, picture match, typed recall. One productive use: a place word used correctly in a direction or plan.
- **Sources:** CEFR A1 domain [V-doc: `can-do.md` §1]; forms [I].

### `directions-vocab`
- **Form:** *links*, *regs*, *reguit*, *draai*, *by die robot* (traffic light), *naby*, *ver*; band A1.
- **Use:** Asking and giving directions, with imperatives and prepositions.
- **Pitfalls:** *robot* means traffic light in South African usage [I]; all non-South-African learners miss it. *regs* vs *reg* (right vs correct) confuses English speakers. Directional *toe* (*na* ... *toe*, `basic-prepositions`) is missed by all learners [I].
- **Teach and prove:** Map task, listen-and-follow, typed recall. One productive use: a correct direction word in a learner-produced instruction.
- **Sources:** CEFR A1 domain [V-doc: `can-do.md` §1]; *robot* [I].

### `jobs-vocab`
- **Form:** Common jobs (*onderwyser*, *dokter*, *verpleegster*, *boer*, *bestuurder*); bands 1–2 (frequency/af.md). Natural-gender person nouns, recognised: *-es* (*onderwyseres*), *-ster*, *-in* [I]; this is lexical, not grammatical gender (rules at B2, `word-building`).
- **Use:** Introducing yourself and others: *is* plus *'n* plus the job noun is the normal form, and *ek werk as* plus a bare noun is the other common pattern [I; af.wikipedia phrase counts reported by review B, 2026-12-09, favour the article]. Both forms, with and without *'n*, are accepted in grading until the owner's check (map §6).
- **Pitfalls:** Learners who know Dutch (and French, Spanish and pt-BR speakers, whose languages drop the article here) leave the article out; accepted, but *'n* is taught as the default [I]. Romance speakers over-apply the feminine suffixes to non-person nouns [I].
- **Teach and prove:** Typed recall, choose-the-form, introduce-a-person scene (picture match as practice only). One productive use: a job word in a learner-produced self-introduction, with or without *'n*.
- **Sources:** CEFR A1 domain [V-doc: `can-do.md` §1]; article with professions [I, verify against Donaldson 1993; map §6]; feminine forms [I]. Corrected 2026-12-09 after reviews A and B.

### `days-months-seasons`
- **Form:** *Maandag* to *Sondag*, *Januarie* to *Desember*, the four seasons; *op* with days, *in* with months and seasons; band A1.
- **Use:** Dates, plans and forms.
- **Pitfalls:** English speakers use *on/in* by analogy correctly but misspell (*Woensdag*, *Donderdag*); Spanish, French and Portuguese speakers write names in lower case (Afrikaans capitalises days and months [I]).
- **Teach and prove:** Calendar matching, choose *op*/*in*, typed recall. One productive use: a day or month with the correct preposition.
- **Sources:** CEFR A1 domain [V-doc: `can-do.md` §1]; capitalisation [I].

### `common-adjectives`
- **Form:** Frequent describing words and their opposites (*groot/klein*, *warm/koud*, *nuut/oud*, *goed/sleg*, *lekker*); band A1.
- **Use:** After *is* (bare) and before nouns (with the forms of `frequent-adjective-forms`).
- **Pitfalls:** *lekker* is very broad (nice, tasty, pleasant) [I]; English speakers limit it to food. Learners forget *nuut* to *nuwe* and *oud* to *ou* before nouns [I].
- **Teach and prove:** Opposite pairs, choose-the-form, typed recall. One productive use: an adjective correctly placed and formed in a learner-produced phrase.
- **Sources:** Frequency plan `docs/languages/af.md` §2 [V-doc]; forms [I].

### `common-verbs`
- **Form:** The most frequent verbs (*wees/is*, *hê/het*, *gaan*, *kom*, *doen*, *maak*, *sê*, *kry*, *sien*, *weet*, *dink*), with separable ones marked; band A1.
- **Use:** All everyday clauses; the stem is the present form.
- **Pitfalls:** *kry* covers get and receive [I]; *sê* takes a circumflex; English speakers confuse *weet* and *ken* (`confusable-verbs`, A2).
- **Teach and prove:** Picture or gesture match, typed recall, transform present to past. One productive use: a verb used in a correct learner-produced clause.
- **Sources:** Frequency plan `docs/languages/af.md` §2 [V-doc]; meanings [I].

### `g-sound`
- **Form:** *g* and *ch* are a voiceless fricative made at the back of the mouth, usually uvular [χ]; a velar [x] is heard in some prestige speech. A plosive [g] occurs mainly in loans. The digraph *ng* is [ŋ].
- **Use:** One of the most frequent sounds; it carries intelligibility in very common words.
- **Pitfalls:** English, French and Hindi speakers say a hard [g]; Chinese speakers have pinyin *h* [x] (positive); Spanish *j* is close (positive); Brazilian Portuguese initial *r* is close in many accents (positive). Learners who know Dutch are fine.
- **Teach and prove:** Listen-and-choose (fricative vs stop), Say-it with feedback. Pronunciation concept, excluded from level-up (D8); one productive use is a scored Say-it with a fricative *g*.
- **Sources:** Wikipedia, "Afrikaans phonology" (g/ch usually uvular /χ/, velar in some varieties; /ɡ/ mainly in loans), https://en.wikipedia.org/wiki/Afrikaans_phonology [V, secondary, read 2026-12-09]; full notes in `docs/curriculum/phonology/af.md` [V-doc].

### `r-sound`
- **Form:** An alveolar trill [r] or tap [ɾ] in the standard; a uvular [ʀ] or [ʁ] in parts of the former Cape Province (the Swartland and Malmesbury *r*), accepted.
- **Use:** Every *r* is pronounced, including after vowels.
- **Pitfalls:** English speakers use an approximant and drop post-vocalic *r*. Chinese speakers use the retroflex pinyin *r*. Spanish speakers' trill matches (positive). French and Brazilian Portuguese speakers' uvular or fricative *r* is accepted. Hindi speakers' tap is close (positive).
- **Teach and prove:** Listen-and-repeat, Say-it scored for intelligibility only. Pronunciation concept, excluded from level-up (D8).
- **Sources:** Wikipedia, "Afrikaans phonology" (trill or tap; uvular in parts of the former Cape Province), https://en.wikipedia.org/wiki/Afrikaans_phonology [V, secondary, read 2026-12-09].

### `vowels-and-length`
- **Form:** Short and long vowel pairs such as /a/ and /ɑː/ (written *a* and *aa*); long vowels written double in closed syllables and single in open syllables; *ê* /ɛː/ and *ô* /ɔː/ are long mid vowels (realised between [ɛː]/[eː] and [ɔː]/[oː]) [V, secondary: WP "Afrikaans phonology", read 2026-12-09].
- **Use:** Length distinguishes words, and the doubling rule governs spelling of plurals (*dag*, *dae*).
- **Pitfalls:** Spanish, French and Brazilian Portuguese speakers do not distinguish length. Chinese speakers shorten vowels before final consonants. English speakers diphthongise. Hindi speakers have length contrasts (positive).
- **Teach and prove:** Minimal-pair listening, spelling choice (single vs double), Say-it. Pronunciation concept, excluded from level-up (D8).
- **Sources:** Wikipedia, "Afrikaans phonology" (pairs such as *kat/kaart*; *ê* /eː/ in *sê*, *ô* /oː/), https://en.wikipedia.org/wiki/Afrikaans_phonology [V, secondary, read 2026-12-09]; spelling rule AWS [I].

### `diphthongs`
- **Form:** *ei* and *y* both [əi]; *ui* [œi]; *ou* [œu]; *eu* [ʏə]; *oe* is a monophthong [u]; *ee* [iə] and *oo* [uə] are centring glides in the standard.
- **Use:** Very frequent in core words (pronouns, *huis*, *koud*).
- **Pitfalls:** English speakers read *y* as [i] or [ai] and *oe* as [ou]. Spanish, French and Portuguese speakers say *ee* and *oo* as pure vowels and *ui* as [ui]. Chinese speakers merge *ui* and *ei*. Hindi speakers say *ou* as [o].
- **Teach and prove:** Listen-and-choose, spelling-to-sound matching, Say-it. Pronunciation concept, excluded from level-up (D8).
- **Sources:** Wikipedia, "Afrikaans phonology" (ei/y /əɪ̯/, ui /œɪ̯/, ou /œʊ̯/, eu /ʏə/, oo /ʊə/), https://en.wikipedia.org/wiki/Afrikaans_phonology [V, secondary, read 2026-12-09]; *oe* [u] and *ee* [iə] [I].

### `letters-v-w-j`
- **Form:** *v* is [f] word-initially in native words (*vier*); *w* is [v] (a [w]-like sound after some consonants [I]); *j* is [j] as English "y".
- **Use:** Spelling to sound, very frequent letters.
- **Pitfalls:** English speakers say *v* as [v], *w* as [w] and *j* as [dʒ]. Spanish speakers say *j* as [x] and *v* as [b]. French and Portuguese speakers say *j* as [ʒ]. Chinese speakers read *j* as pinyin [tɕ]. Hindi speakers merge *v* and *w* (positive for *w*).
- **Teach and prove:** Read-aloud, spelling dictation, Say-it. Pronunciation concept, excluded from level-up (D8).
- **Sources:** Wikipedia, "Afrikaans phonology" (initial v = /f/, w = /v/, j = /j/), https://en.wikipedia.org/wiki/Afrikaans_phonology [V, secondary, read 2026-12-09].

### `schwa-and-weak-n`
- **Form:** Unstressed *e* is schwa [ə]; the article *'n* is [ə], with no [n].
- **Use:** In the article, plural *-e*, diminutive *-etjie* and many unstressed syllables.
- **Pitfalls:** English speakers say *'n* as "an"; Spanish, French and Portuguese speakers give unstressed *e* a full vowel; Chinese speakers insert or drop it; Hindi speakers say [ɛ] or [n].
- **Teach and prove:** Listen-and-choose, Say-it with *'n*. Pronunciation concept, excluded from level-up (D8).
- **Sources:** Schwa for unstressed *e* and for *'n*: DON [I]; Wikipedia, "Afrikaans phonology" notes unstressed vowels reducing to [ə], https://en.wikipedia.org/wiki/Afrikaans_phonology [V, secondary, read 2026-12-09] (the page does not cover *'n*).

### `final-devoicing`
- **Form:** Word-final obstruents are voiceless: final *d* is [t], final *b* is [p], final *g* is [χ]. Spelling keeps *d* and *b*; the voiced sound comes back before a vowel suffix in some words [I].
- **Use:** Throughout; spelling *d* vs sound [t] matters for dictation.
- **Pitfalls:** English, French, Spanish and Portuguese speakers voice final *d*. Chinese speakers add a vowel after final consonants or drop them. Hindi speakers voice final consonants.
- **Teach and prove:** Listen-and-spell, Say-it. Pronunciation concept, excluded from level-up (D8).
- **Sources:** Wikipedia, "Afrikaans phonology" (word-final obstruents devoiced; /d/ to [t]), https://en.wikipedia.org/wiki/Afrikaans_phonology [V, secondary, read 2026-12-09].

### `alphabet-and-spelling-aloud`
- **Form:** Letter names of the Latin alphabet, the diacritics (*ê*, *ë*, *ô*, *û*, *î*, *ï*, *á*, *é* and others) by name (*kappie* for circumflex, *deelteken* for diaeresis [I]), and symbols for an email address (*by* or the English "at" in speech [I], *punt* for dot).
- **Use:** Spelling names and addresses on the phone and at counters.
- **Pitfalls:** All learners skip diacritics; English speakers use English letter names; Chinese speakers use pinyin names; French speakers use French letter names for *e*, *i*, *j*.
- **Teach and prove:** Dictation of spelled words, Say-it of a spelled name. Pronunciation concept, excluded from level-up (D8).
- **Sources:** AWS, diacritics rules [I]; diacritic names and email symbols in speech [I]; readiness brief `docs/languages/af.md` §1 (typed-answer tolerance) [V-doc].

### `question-intonation`
- **Form:** Rising final melody on yes/no questions and on statement-form questions; falling melody on neutral question-word questions.
- **Use:** Marks a question when word order does not (statement-form questions in speech).
- **Pitfalls:** Chinese speakers rely on final particles and lexical tone. Hindi speakers use a rise but with different timing. French and Brazilian Portuguese speakers transfer their rise correctly (positive). English speakers rise on question-word questions too.
- **Teach and prove:** Listen-and-choose (question or statement), Say-it with feedback only. Pronunciation concept, excluded from level-up (D8); intonation not scored automatically (map §4).
- **Sources:** DON, intonation [I]; scoring policy, `docs/curriculum/af.md` §4 [V-doc].

### `introducing-yourself`
- **Form:** Formulas built on known grammar: *my naam is*, *ek is*, *ek kom van/uit*, *ek woon in*, *ek werk as*, *ek praat*, and the matching questions with *wat*, *waar*, *waarvandaan* [I].
- **Use:** First meetings; *jy* with peers, *u* or *oom/tannie* with older or official people.
- **Pitfalls:** Spanish, French and Portuguese speakers translate "I call myself" or "I have N years" (*ek het ... jaar*) instead of *ek is ... jaar oud* [I]. Chinese speakers omit *is*. Hindi speakers put the verb last.
- **Teach and prove:** Scene target (meet someone), Say-it, typed short answers. One productive use: a learner-produced self-introduction turn with correct V2.
- **Sources:** CEFR A1 can-do [V-doc: `can-do.md` §1]; formulas [I].

### `likes-and-dislikes`
- **Form:** *hou van* plus noun, *graag* plus verb (with the verb second), *lekker* and *nie lekker nie*, *hou nie van ... nie*.
- **Use:** Preferences about food, activities and people.
- **Pitfalls:** English speakers translate "like" with a single verb and put *graag* in the wrong place. Spanish and Portuguese speakers invert subject and object (*gustar* pattern). French speakers forget the final *nie*. Chinese and Hindi speakers drop *van*.
- **Teach and prove:** Choose-the-form, transform (positive to negative), Say-it. One productive use: a learner-produced like or dislike with *hou van* or *graag*, negatives with both *nie*'s.
- **Sources:** CEFR A1 can-do [V-doc: `can-do.md` §1]; *hou van*, *graag* usage: DON [I].

### `everyday-transactions`
- **Form:** *kan ek ... kry*, *ek wil graag ... hê* [I], *hoeveel kos ...*, *asseblief*, *dankie*, numbers and prices.
- **Use:** Shops, cafés, the braai and markets; *asseblief* placement is flexible.
- **Pitfalls:** English speakers translate "can I have" with *het*; French and Spanish speakers use *wil* bluntly without *graag*. Chinese speakers omit *asseblief*. Hindi speakers over-use formal *u* with young staff.
- **Teach and prove:** Scene target (order, pay), listen for the price, Say-it. One productive use: a learner-produced request with the infinitive at the end.
- **Sources:** CEFR A1 can-do [V-doc: `can-do.md` §1]; formulas [I].

### `simple-online-posts`
- **Form:** Short past clauses with *het ge-*, likes with *lekker*, emoji-friendly short reactions, form fields (*naam*, *van* = surname [I], *adres*, *geboortedatum*).
- **Use:** Posting what you did or liked, reacting, filling in simple forms.
- **Pitfalls:** *van* means surname on forms [I]; all learners read it as "from". English speakers write English reactions only.
- **Teach and prove:** Write-a-post with tiles, form filling, reply choice. One productive use: a learner-produced short post with a correct past or like clause.
- **Sources:** CEFR A1 can-do (online) [V-doc: `can-do.md` §1]; form words [I].

### `relaying-simple-information`
- **Form:** Names, numbers, prices, times and places with prepositions; no reporting clauses yet (those are A2).
- **Use:** Passing on a time from a sign or a number from a person, in Afrikaans or across languages.
- **Pitfalls:** Number order (units before tens) and *half* with the next hour mislead English, Spanish, French, Portuguese and Chinese speakers.
- **Teach and prove:** Read-a-sign then type the information, listen-and-relay. One productive use: a correctly relayed number, time or place.
- **Sources:** CEFR A1 mediation can-do [V-doc: `can-do.md` §1]; number and time forms [I].

### `greetings-politeness`
- **Form:** *goeiemôre*, *goeiemiddag*, *goeienaand*, *hallo*, *hoe gaan dit*, *goed dankie*, *dankie*, *baie dankie*, *plesier*, *jammer*, *totsiens*. Repair formulas for A1 interaction (added 2026-12-09 after review B): *ekskuus?*, *asseblief*, *stadiger*, *weer*, *ek verstaan nie* [I] (the fuller B1 forms are in `checking-understanding`).
- **Use:** Time-of-day greetings are more formal; *hallo* and *haai* informal [I]. *plesier* answers thanks.
- **Pitfalls:** English speakers answer thanks with an English phrase; all learners use *goeienag* as a greeting (it is a farewell at night) [I]; Spanish, French and Brazilian Portuguese speakers use the time-of-day greetings at the wrong hours by their own norms. Chinese and Hindi speakers skip *hoe gaan dit* small talk.
- **Teach and prove:** Scene target (greet by time of day; ask the other person to repeat or slow down), Say-it, choose the reply. One productive use: an appropriate greeting, thanks or repair request in a scene.
- **Sources:** CEFR A1 can-do [V-doc: `can-do.md` §1]; usage [I].

### `jy-u-and-titles`
- **Form:** *jy*/*jou* everyday "you"; *u* formal "you" (subject, object and possessive); *oom* and *tannie* as address for older people, often used in the third person instead of *you* [I].
- **Use:** *jy* with peers, children and most people in daily life; *u* in official letters, service and with strangers in formal settings; *oom*/*tannie* with older people in everyday life.
- **Pitfalls:** French and Spanish speakers over-use *u* (their *vous*/*usted* habits) [I]. Brazilian Portuguese speakers, for whom *você* is the everyday form, are more likely to under-use *u* in formal settings [I] (corrected 2026-12-09 after review B). English speakers never use *u* and address older people by first name. Hindi speakers map *aap* onto *u* and kinship terms onto *oom/tannie* (positive). Chinese speakers map *nín* onto *u* (mostly positive).
- **Teach and prove:** Choose the address for a pictured person, Say-it, scene target. One productive use: a correct choice of *jy*, *u* or *oom/tannie* in a scene.
- **Sources:** Wikipedia, "Afrikaans grammar" (pronoun *u* as formal), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09]; third-person address with *oom/tannie*: usage [I].

### `demonstratives`
- **Form:** *hierdie* (this, these) and *daardie* (that, those) before every noun, singular and plural; spoken *daai* [I]; stressed *dié* (with the acute accent) for "this/that one"; *hier* and *daar* for place.
- **Use:** Pointing and contrast; *dié* is written with the accent to distinguish it from the article *die* [I].
- **Pitfalls:** English speakers look for a plural form ("these"). Spanish, French and Portuguese speakers look for gender forms. Chinese speakers (*zhè/nà* plus classifier) add a counter word. Hindi speakers use *yah/vah* as pronouns and leave the noun out. All learners write *dié* without the accent.
- **Teach and prove:** Choose-the-form, picture pointing, typed fill-blank. One productive use: a correct demonstrative in a learner-produced noun phrase.
- **Sources:** DON, chapter on demonstratives [I]; AWS on *dié* [I].

## A2

### `verb-final-clauses`
- **Form:** Subordinators *dat*, *omdat*, *as*, *wanneer*, *of* (whether), *toe* and others send the finite verb to the end of their clause, after any participle or infinitive (participle before *het*: *gewerk het*). A fronted subordinate clause counts as the first element, so the main clause starts with its finite verb, then the subject.
- **Use:** Reasons, conditions, reported content and time; the backbone of A2 complex sentences.
- **Pitfalls:** English, Spanish, French, Portuguese and Chinese speakers keep the verb after the subject. All of them forget the verb-subject order after a fronted clause. Hindi speakers find the verb-final clause natural (positive) but may also put main-clause verbs last.
- **Teach and prove:** Tile ordering, join two clauses with a subordinator, transform main to subordinate. One productive use: a learner-produced subordinate clause with the finite verb at the end.
- **Sources:** Wikipedia, "Afrikaans grammar" (subordinate clauses put the verb at or near the end), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09]; DON, chapter on subordinate clauses [I].

### `want-vs-omdat`
- **Form:** *want* is a coordinating "because" with main-clause (V2) order; *omdat* is a subordinating "because" with the verb at the end. Both are correct; only *omdat* can open a sentence.
- **Use:** Speech strongly prefers *want*, which is natural and accepted everywhere; *omdat* is common in writing and when the reason comes first [I].
- **Pitfalls:** English, Spanish, French and Portuguese speakers use *omdat* with main-clause order, or *want* with the verb at the end. Learners who know Dutch or German treat *want* as written-only. Chinese speakers put the reason first with *want* (not possible).
- **Teach and prove:** Choose the conjunction for a given word order, transform between them, typed answers. One productive use: a learner-produced reason clause with the order matching the chosen word.
- **Sources:** DON, chapters on coordination and subordination [I]; spoken preference for *want*: usage [I]; map policy, `docs/curriculum/af.md` header [V-doc].

### `om-te-infinitive`
- **Form:** *om ... te* plus infinitive at the end for purpose and many infinitive clauses; *te* alone after verbs such as *begin*, *probeer*, *hoef*. Separable verbs: particle, *te*, verb.
- **Use:** Purpose ("in order to"), complements of adjectives and verbs.
- **Pitfalls:** English speakers drop *om* or put *te* before the object. Spanish, French and Portuguese speakers place the infinitive right after *om*. Chinese speakers omit any marker. Hindi speakers put the purpose marker after the verb and may double *te*.
- **Teach and prove:** Join with *om ... te*, tile ordering, typed fill-blank. One productive use: a learner-produced *om ... te* clause with the infinitive at the end.
- **Sources:** DON, chapter on the infinitive [I].

### `participle-types`
- **Form:** Separable verbs put *ge-* between particle and verb (*opgestaan*) [V WP Afrikaans grammar, en.wikipedia.org/wiki/Afrikaans_grammar, read 2026-12-09]; verbs with the unstressed prefixes *ver-* and *ont-* take no *ge-* (*verkoop*, *ontmoet* serve as participle) [V WP Afrikaans grammar, en.wikipedia.org/wiki/Afrikaans_grammar, read 2026-12-09], and so do *be-*, *her-*, *er-* and *ge-* [I]; the participle *gebore* is the passive of *baar* (active *gebaar*) [V WP Afrikaans grammar, en.wikipedia.org/wiki/Afrikaans_grammar, read 2026-12-09], and a few other old strong participles survive as adjectives (*verlore*, *gebroke*) [I].
- **Use:** Forming the past of prefixed and separable verbs correctly.
- **Pitfalls:** All learners add *ge-* to *ver-* or *be-* verbs, or put *ge-* before the particle. Learners who know Dutch or German use strong participles (*-en*). English speakers use the old adjectives as verbs.
- **Teach and prove:** Choose-the-participle, transform present to past, typed fill-blank. One productive use: a correct participle of a prefixed or separable verb in a learner-produced past clause.
- **Sources:** Wikipedia, "Afrikaans grammar" (*ver-* and *ont-* verbs take no *ge-*; separable *reggehelp*, *opgestaan*), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09]; the full prefix list and old participles: AWS, DON [I].

### `adjective-endings`
- **Form:** Before a noun, polysyllabic adjectives usually take *-e*; monosyllables vary by stem ending (some take *-e*, often with a restored or changed consonant: *goed*, *goeie*; *hoog*, *hoë*; *sleg*, *slegte*; *nuut*, *nuwe*). Adjectives ending in *-d* or *-g* after a long vowel or diphthong drop the consonant. Some keep a meaning difference between forms (*oud* to *ou*). After *is* the adjective is bare.
- **Use:** All attributive adjectives; frequent pairs drilled at A1, the patterns here.
- **Pitfalls:** English, Chinese and Hindi speakers leave the bare form. Spanish, French and Portuguese speakers agree with number or put the adjective after the noun. Dutch-knowing learners apply the Dutch rule (*-e* after *de*), which is wrong.
- **Teach and prove:** Choose-the-form, sort adjectives by pattern, typed fill-blank. One productive use: a correctly formed attributive adjective not drilled as an A1 pair.
- **Sources:** Wikipedia, "Afrikaans grammar" (polysyllabic attributive adjectives inflected; *-d*/*-g* dropping: *goeie*, *lae*, *hoë*; *oud* to *ou*), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09]; *slegte*, *nuwe*: AWS [I].

### `comparative-superlative`
- **Form:** *-er* and *-ste* [V WP Afrikaans grammar, en.wikipedia.org/wiki/Afrikaans_grammar, read 2026-12-09]; *-der* after *-r* (*duurder*, *verder*) [I]; *meer* and *mees* with many adjectives of more than one syllable [V WP Afrikaans grammar, en.wikipedia.org/wiki/Afrikaans_grammar, read 2026-12-09], never together with *-er*/*-ste* [V WP Afrikaans grammar, en.wikipedia.org/wiki/Afrikaans_grammar, read 2026-12-09]; the long or participial adjective rule [I]; irregular *goed*, *beter*, *beste*; *baie*, *meer*, *meeste*; *min*, *minder*, *minste*; *graag*, *liewer*, *liefste*. *as* for "than"; *so ... soos* for "as ... as".
- **Use:** Comparisons in shopping, travel and descriptions.
- **Pitfalls:** English speakers use *dan* or *than*-like forms and say *meer goed*. Spanish, French and Portuguese speakers use *meer* with every adjective. Chinese speakers (*bǐ* before the adjective) put the standard first. Hindi speakers put the standard before the adjective with a postposition.
- **Teach and prove:** Choose-the-form, transform (two facts to a comparison), typed fill-blank. One productive use: a learner-produced comparison with *as* or *so ... soos* and a correct form.
- **Sources:** Wikipedia, "Afrikaans grammar" (degrees: *-er*, *-ste*, *sag/sagter/sagste*, *meer/mees*), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09]; *-der*, irregulars, *as* and *so ... soos*: DON [I].

### `object-and-reflexive-pronouns`
- **Form:** Object pronouns *my*, *jou*, *u*, *hom*, *haar*, *dit*, *ons*, *julle*, *hulle* after verbs and prepositions; reflexive verbs use the same forms (*my*, *jou*, *hom*), not a special form (WP: *Ek vererg my*, *Hy skaam hom*) [V WP Afrikaans grammar, en.wikipedia.org/wiki/Afrikaans_grammar, read 2026-12-09]; *-self* (*myself*, *homself*) for emphasis or contrast. Reciprocal *mekaar* ('each other') [V WP Afrikaans grammar, en.wikipedia.org/wiki/Afrikaans_grammar, read 2026-12-09] for every person [I] (added 2026-12-09 after review B). Frequent reflexive verbs include *haas*, *skaam*, *gedra*, *verbeel* [I].
- **Use:** The plain object form is the default reflexive; *-self* is for emphasis.
- **Pitfalls:** English speakers use *-self* for every reflexive. Spanish, French and Portuguese speakers place the clitic before the verb, and use a reflexive (*se*, *nos*) where Afrikaans needs reciprocal *mekaar* [I]; English speakers use *-self* for "each other" [I]. Chinese speakers (*zìjǐ*) use *-self* for every reflexive. Hindi speakers (*apnā*) misuse the possessive for reflexives.
- **Teach and prove:** Choose-the-form (including reflexive versus *mekaar*), typed fill-blank, transform noun to pronoun. One productive use: a correct object, reflexive or reciprocal pronoun in a learner-produced clause.
- **Sources:** Wikipedia, "Afrikaans grammar" (object pronouns), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09]; reflexive verbs and *-self*: DON [I].

### `vir-before-people`
- **Form:** In speech a definite person object (pronoun or name) is often marked with *vir* before it; optional, not used before most things [I].
- **Use:** Very frequent in speech; not required in writing. Accepted in production, never required (map, A2 placement).
- **Pitfalls:** Spanish speakers (personal *a*) find this familiar (positive) but may over-use it. English, French, Portuguese and Chinese speakers read *vir* as "for" and misunderstand. Hindi speakers (object *ko*) find it familiar (positive).
- **Teach and prove:** Listening recognition, choose the meaning; production accepted, not required. Recognition only for mastery; one optional productive use is accepted but not counted.
- **Sources:** Wikipedia, "Afrikaans grammar" does not mention object *vir* [V, secondary, read 2026-12-09, https://en.wikipedia.org/wiki/Afrikaans_grammar]; description from DON and usage [I] (the map marks this "verify").

### `past-modals`
- **Form:** What A2 adds: production of *kon* and *wou* (recognition only at A1, `was-and-past-modals`), and *moes* and *sou* introduced for recognition and production. *kon* (could, was able), *moes* (had to), *wou* (wanted to), *sou* (would, was going to); *mag* in the past is usually *mag* or *kon* [I] (*mog* archaic). Also *het ... kon/moes/wou* plus infinitive in the perfect [I].
- **Use:** Past ability, obligation and wish; *sou* for future in the past and politeness (`polite-requests`).
- **Pitfalls:** English speakers use *het* plus a participle of the modal; Spanish, French and Portuguese speakers want an imperfect or conditional ending; Chinese speakers use the present modal with a time word; Hindi speakers use a past ending on the main verb.
- **Teach and prove:** Choose-the-form, transform present to past, typed fill-blank. Items for *kon* and *wou* production live here only, so mastery evidence is not split with `was-and-past-modals`. One productive use: a learner-produced clause with a past modal and the infinitive at the end.
- **Sources:** Wikipedia, "Afrikaans grammar" (modal preterites *kon*, *sou*, *moes*, *wou*; *mog* archaic), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09]; perfect with modal: DON [I].

### `relative-clauses-wat`
- **Form:** *wat* is the relative pronoun after every noun (people and things, singular and plural); the verb goes to the end of the relative clause. After prepositions other forms are used (B1, `relatives-beyond-wat`).
- **Use:** Describing and identifying people and things.
- **Pitfalls:** English speakers use *wie* for people and keep the verb after the subject. Spanish, French and Portuguese speakers match *que* well (positive) but keep main-clause order. Chinese speakers put the modifier before the noun. Hindi speakers use the correlative *jo ... vah* pattern.
- **Teach and prove:** Join two sentences with *wat*, tile ordering, typed fill-blank. One productive use: a learner-produced *wat* relative clause with the verb at the end.
- **Sources:** Wikipedia, "Afrikaans grammar" (relative pronouns, including *wie se*), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09]; DON [I].

### `nie-placement`
- **Form:** The first *nie* after the finite verb and after a definite object or pronoun, but before what is negated (an adjective, a prepositional phrase, an indefinite part); the second *nie* at the end of the clause; one *nie* in short answers and when the first is final. Placement changes scope.
- **Use:** Negating a whole clause vs a part; correcting with *nie ... nie, maar* at B2.
- **Pitfalls:** French speakers put the second part after the verb; English speakers put *nie* before the verb or drop the second; Spanish and Portuguese speakers put the negator before the verb; Chinese and Hindi speakers put it before the verb.
- **Teach and prove:** Tile ordering, choose the meaning of two placements, typed answers. One productive use: a learner-produced negative clause with both *nie*'s placed correctly around an object or adverb.
- **Sources:** Wikipedia, "Afrikaans grammar" (placement changes scope; *nie* around subordinate clauses), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09]; Biberauer on Afrikaans negation [I].

### `time-expressions`
- **Form:** *om* for clock times, *op* for days and dates, *in* for months, seasons and years, *vir* for a planned or completed duration, *al* plus present for "since/for" up to now, *gelede* after the time span for "ago", *sedert* for "since".
- **Use:** Arrangements, stories and forms.
- **Pitfalls:** English speakers translate "for" with *vir* everywhere and use *het ge-* where *al* plus present is needed. Spanish, French and Portuguese speakers place *gelede* before the span (like *hace* or *il y a*). Chinese and Hindi speakers find the postposed *gelede* natural (positive).
- **Teach and prove:** Choose the preposition, typed fill-blank, transform. One productive use: a correct time phrase in a learner-produced clause.
- **Sources:** DON, chapter on time expressions [I].

### `as-conditions`
- **Form:** *as* plus verb-final clause for real conditions and for repeated events ("whenever"); the main clause follows with the verb first if the *as* clause comes first. *indien* is formal (B2).
- **Use:** Conditions about likely or general events; *as* is also "when" for future and repeated events, while *toe* is "when" for one past event.
- **Pitfalls:** English speakers confuse *as* with English "as"; Spanish, French and Portuguese speakers keep the verb after the subject; Chinese speakers drop the conditional word; Hindi speakers transfer *agar ... to* and add an extra word in the main clause.
- **Teach and prove:** Join with *as*, choose *as* / *toe* / *wanneer*, tile ordering. One productive use: a learner-produced *as* clause with the verb at the end and correct main-clause order.
- **Sources:** DON, chapter on conditional clauses [I].

### `se-chains`
- **Form:** *se* can be stacked for chains of possession in speech (for family and ownership); *van* is used for things in writing.
- **Use:** Family relations and ownership; chains longer than two sound informal.
- **Pitfalls:** English speakers try 's; Spanish, French and Portuguese speakers reverse the order with *van*; Chinese speakers stack *de* (positive); Hindi speakers stack *kā* (positive).
- **Teach and prove:** Build the chain from a family tree, choose *se* or *van*. One productive use: a learner-produced two-step *se* chain in the right order.
- **Sources:** DON, possession [I].

### `dit-and-daar`
- **Form:** *dit* as a dummy subject for weather [V WP Afrikaans grammar, en.wikipedia.org/wiki/Afrikaans_grammar, read 2026-12-09], and for time, distance and feelings [I]; *daar* as a dummy (existential) subject [V WP Afrikaans grammar, en.wikipedia.org/wiki/Afrikaans_grammar, read 2026-12-09] with *is* and other verbs of being and with the passive at B1 [I].
- **Use:** Every sentence needs a subject; these fill the slot.
- **Pitfalls:** Spanish, Portuguese, Chinese and Hindi speakers drop the dummy subject; English speakers use *dit* where *daar* is needed ("there is"); French speakers use *dit* for *il y a*.
- **Teach and prove:** Choose *dit* or *daar*, typed fill-blank. One productive use: a correct dummy subject in a learner-produced clause.
- **Sources:** Wikipedia, "Afrikaans grammar" (dummy pronouns: *dit* for weather, *daar* existential), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09]; DON, impersonal constructions [I].

### `in-progress-besig`
- **Form:** *besig om te* plus infinitive and *aan die* plus infinitive for actions in progress; the plain present is the default for ongoing actions.
- **Use:** Stressing that an action is under way at the moment.
- **Pitfalls:** English speakers over-use *besig om te* for every English "-ing"; Spanish, French and Portuguese speakers likewise (*estar* + gerund); Chinese speakers use it well with *zài* (positive but over-use); Hindi speakers over-use it (*rahā hai*).
- **Teach and prove:** Choose plain present or *besig*, transform, typed answers. One productive use: a learner-produced *besig om te* clause with the infinitive at the end, used where the progressive matters.
- **Sources:** DON, aspect [I].

### `shopping-money-vocab`
- **Form:** Shops, quantities, prices, cards and specials (*winkel*, *prys*, *kaart*, *kontant*, *afslag*, *spesiaal*); band A2.
- **Use:** Shopping and comparing prices.
- **Pitfalls:** Units of measure take no plural after numbers [V, secondary: https://en.wikipedia.org/wiki/Afrikaans_grammar, read 2026-12-09]; English speakers add *-s*.
- **Teach and prove:** Listen for prices, read specials, typed recall. One productive use: a shopping word used correctly in a scene.
- **Sources:** CEFR A2 domain [V-doc: `can-do.md` §1]; word forms [I].

### `travel-transport-vocab`
- **Form:** Taxis, buses, trains, flights, tickets and announcements (*taxi*, *bus*, *trein*, *vlug*, *kaartjie*, *halte*, *vertrek*, *aankoms*); band A2.
- **Use:** Getting around; minibus taxis are central in South African transport [I].
- **Pitfalls:** *kaartjie* is a ticket (a lexicalised diminutive) [I]; learners look for a base form. Separable verbs (*opklim*, *afklim*) split.
- **Teach and prove:** Listen to an announcement, choose the word, typed recall. One productive use: a transport word used correctly in a question or plan.
- **Sources:** CEFR A2 domain [V-doc: `can-do.md` §1]; forms [I].

### `health-vocab`
- **Form:** Feeling ill, the doctor and the pharmacy (*siek*, *pyn*, *koors*, *dokter*, *apteek*, *pille*, *seer*); band A2.
- **Use:** Describing symptoms, buying medicine.
- **Pitfalls:** *seer* (sore, hurting) is used with body parts [I]; English speakers use *pyn* everywhere. *apteek* misread by English speakers.
- **Teach and prove:** Scene target (at the pharmacy), typed recall. One productive use: a symptom described with correct vocabulary.
- **Sources:** CEFR A2 domain [V-doc: `can-do.md` §1]; forms [I].

### `daily-routine-vocab`
- **Form:** Routine verbs, many separable (*opstaan*, *aantrek*, *uitgaan*, *terugkom*), plus *ontbyt*, *middagete*, *aandete*; band A2.
- **Use:** Describing a day in present and past.
- **Pitfalls:** Particles at the end and *ge-* inside (`separable-verbs`) trip all learners.
- **Teach and prove:** Order a day (tiles), transform to the past. One productive use: a separable routine verb correctly split or joined.
- **Sources:** CEFR A2 domain [V-doc: `can-do.md` §1]; forms [I].

### `leisure-sports-vocab`
- **Form:** Rugby, cricket, the braai, *kuier* (visiting and socialising), going out; band A2.
- **Use:** Free time, plans and small talk.
- **Pitfalls:** *kuier* has no one-word English equivalent [I]; learners translate it as "visit" only. Sport words are often English in speech (`english-in-everyday-afrikaans`).
- **Teach and prove:** Picture match, scene target (plans). One productive use: a leisure word used correctly in an invitation or opinion.
- **Sources:** CEFR A2 domain [V-doc: `can-do.md` §1]; *kuier* meaning [I].

### `describing-people`
- **Form:** Appearance and character adjectives (*lank*, *kort*, *vriendelik*, *skaam*, *slim*), with attributive endings; band A2.
- **Use:** Describing people in person and online.
- **Pitfalls:** Attributive endings (`adjective-endings`); *slim* means clever [I], a false friend for English speakers.
- **Teach and prove:** Describe a picture, choose-the-form. One productive use: a correctly formed descriptive adjective in a learner-produced phrase.
- **Sources:** CEFR A2 domain [V-doc: `can-do.md` §1]; forms [I].

### `feelings-vocab`
- **Form:** Feelings and moods (*bly*, *hartseer*, *kwaad*, *bang*, *moeg*, *bekommerd*), some with reflexive verbs; band A2.
- **Use:** Expressing and asking about feelings.
- **Pitfalls:** *bly* means both glad and stay [I]; *kwaad* is angry [I]. Spanish, French and Portuguese speakers use "have" (*het*) for fear or hunger.
- **Teach and prove:** Picture match, choose-the-form, Say-it. One productive use: a feeling expressed with *is* plus the right adjective.
- **Sources:** CEFR A2 domain [V-doc: `can-do.md` §1]; meanings [I].

### `nature-and-animals-vocab`
- **Form:** Landscape, plants and animals of southern Africa (*berg*, *rivier*, *strand*, *veld*, *bos*, and animal names); band A2.
- **Use:** Travel, outdoors and stories.
- **Pitfalls:** *veld* and *bos* differ from English "field" and "bush" usage [I]; plurals learnt per noun.
- **Teach and prove:** Picture match, typed recall with plural. One productive use: a nature word with correct plural in a learner-produced phrase.
- **Sources:** CEFR A2 domain [V-doc: `can-do.md` §1]; meanings [I].

### `nasal-vowels-before-s`
- **Form:** Before *s* (and, per the map, *f*), *n* often drops and the preceding vowel is nasalised and lengthened in speech; both forms are accepted.
- **Use:** Heard in very common words; production of either form is correct.
- **Pitfalls:** English, Spanish, Chinese and Hindi speakers do not hear the missing *n* and misspell. French and Brazilian Portuguese speakers know nasal vowels (positive).
- **Teach and prove:** Listening recognition, dictation. Pronunciation concept, excluded from level-up (D8).
- **Sources:** Wikipedia, "Afrikaans phonology" (/ns/ often becomes a nasalised lengthened vowel; some speakers keep the n; *f* not covered), https://en.wikipedia.org/wiki/Afrikaans_phonology [V, secondary, read 2026-12-09].

### `weak-forms`
- **Form:** Reduced *is*, *het*, *nie*, *die* and *'n* in running speech (vowel reduced, consonant weakened) [I].
- **Use:** Understanding normal speech; production of full forms is fine.
- **Pitfalls:** All learners miss reduced function words in listening, especially the final *nie*.
- **Teach and prove:** Listening gap-fill, dictation. Pronunciation concept, excluded from level-up (D8).
- **Sources:** DON [I]; not covered by the Wikipedia phonology page read today [V, secondary, read 2026-12-09, https://en.wikipedia.org/wiki/Afrikaans_phonology].

### `word-stress`
- **Form:** First-syllable stress in native words; stressed separable particles; unstressed verbal prefixes (*be-*, *ver-*, *ont-*); final stress in many loans [I].
- **Use:** Intelligibility and telling separable from inseparable verbs.
- **Pitfalls:** French speakers stress the last syllable; Spanish and Portuguese speakers stress the penultimate; Chinese speakers stress each syllable equally; Hindi speakers stress heavy syllables.
- **Teach and prove:** Listen-and-mark stress, Say-it. Pronunciation concept, excluded from level-up (D8).
- **Sources:** DON [I]; Wikipedia, "Afrikaans phonology" gives no stress rule (only marked examples), https://en.wikipedia.org/wiki/Afrikaans_phonology [V, secondary, read 2026-12-09].

### `everyday-connectors`
- **Form:** *en*, *maar*, *of*, *want* (no order change); *omdat*, *dat*, *as*, *toe* (verb to the end); *toe* also as "then" in narrative (with inversion) [I].
- **Use:** Linking sentences in speech and short texts.
- **Pitfalls:** All learners mix the two groups' word orders; English speakers confuse *toe* "when" and *toe* "then"; all learners also confuse both with directional *toe* after a place (*na* ... *toe*, `basic-prepositions`) [I].
- **Teach and prove:** Sort connectors by word order, join clauses, typed answers. One productive use: two connectors from both groups used with correct order in a learner-produced text.
- **Sources:** DON [I]; CEFR A2 can-do [V-doc: `can-do.md` §1].

### `invitations-and-arrangements`
- **Form:** *kom ons*, *wil jy ... ?*, *het jy lus om ... ?* [I], *ek kan nie, want ...*, time and place phrases.
- **Use:** Inviting, accepting, declining with a reason, setting a time.
- **Pitfalls:** English speakers decline bluntly without a reason; Chinese and Hindi speakers decline indirectly and are misunderstood; Spanish and French speakers use *u* with friends.
- **Teach and prove:** Scene target (make plans), choose the reply, Say-it. One productive use: an invitation or decline with correct modal order.
- **Sources:** CEFR A2 can-do [V-doc: `can-do.md` §1]; formulas [I].

### `online-transactions`
- **Form:** Booking, ordering and paying online; button and confirmation wording (*bestel*, *betaal*, *bevestig*, *kanselleer*, *aflewering*) [I].
- **Use:** Online shops, bookings and the confirmation messages.
- **Pitfalls:** Participles without *ge-* (*bestel*, *betaal*: *be-* verbs) look like the present to all learners [I]. English speakers switch to the English button words (*checkout*, *order*) [I]; zh-Hans and hi speakers, used to app interfaces in English, do the same [I].
- **Teach and prove:** Read a confirmation, choose the action, fill a form. One productive use: a correct short booking message or form completed.
- **Sources:** CEFR A2 online can-do [V-doc: `can-do.md` §1]; word forms [I].

### `relaying-the-main-point`
- **Form:** *hy/sy sê dat ...*, *daar staan dat ...* [I] with verb-final dat-clauses.
- **Use:** Passing on the main point of a short notice, message or announcement.
- **Pitfalls:** Main-clause order inside the dat-clause (English, Spanish, French, Portuguese, Chinese speakers) [I]. Hindi speakers, used to verb-final order, manage the dat-clause but put the main-clause verb last [I].
- **Teach and prove:** Read or listen, then relay with a dat-clause. One productive use: a relayed point in a correct dat-clause.
- **Sources:** CEFR A2 mediation can-do [V-doc: `can-do.md` §1]; forms [I].

### `group-task-language`
- **Form:** *wat dink jy?*, *kom ons ...*, *ek stem saam*, *ek sal ... doen* [I].
- **Use:** Asking opinions, suggesting, agreeing and dividing a simple task.
- **Pitfalls:** *saamstem* is separable (*stem saam*) [I]; all learners keep it together. zh-Hans and hi speakers tend to disagree indirectly and may avoid a plain refusal of a task share [I]; English speakers over-use *okay* [I].
- **Teach and prove:** Scene target (plan a braai together), choose the phrase. One productive use: a suggestion or agreement in a group scene.
- **Sources:** CEFR A2 mediation can-do [V-doc: `can-do.md` §1]; phrases [I].

### `telling-what-you-did`
- **Form:** A short series of past events with *het ge-*, *toe* (then, with inversion) and *daarna*.
- **Use:** Telling about a weekend or a trip.
- **Pitfalls:** Missing inversion after *toe* and *daarna* (English, Spanish, French, Portuguese, Chinese); verb-last main clauses (Hindi).
- **Teach and prove:** Order pictures and narrate, typed short narrative. One productive use: two or more past events with correct *het ge-* and inversion.
- **Sources:** CEFR A2 can-do [V-doc: `can-do.md` §1]; *toe* narrative use: DON [I].

### `polite-requests`
- **Form:** *asseblief*, *sal jy ...?*, *kan ek ...?*, *wil jy ...?*, *sou jy ...?* (softest), *kan u ...?* in formal settings.
- **Use:** Softening requests with modals and *asseblief*.
- **Pitfalls:** English speakers translate "could you" with *kon jy* (less usual than *sal jy* or *sou jy*) [I]; Chinese and Hindi speakers over- or under-soften; French and Spanish speakers over-use *u*.
- **Teach and prove:** Choose the politeness level for a scene, Say-it. One productive use: an appropriately softened request in a scene.
- **Sources:** CEFR A2 can-do [V-doc: `can-do.md` §1]; usage [I].

### `informal-messages`
- **Form:** Chat openings and closings (*hallo*, *haai*, *baai*, *lekker dag*), abbreviations and emoji conventions [I].
- **Use:** Messages to friends and family.
- **Pitfalls:** Learners use *u* or formal closings; English speakers write fully in English.
- **Teach and prove:** Write a reply, choose an opening and closing. One productive use: an informal message with appropriate register.
- **Sources:** CEFR A2 can-do [V-doc: `can-do.md` §1]; usage [I].

### `english-in-everyday-afrikaans`
- **Form:** English words and switches common in everyday speech (discourse markers, technology and sport words) [I]; the AWS Afrikaans word taught alongside where it exists.
- **Use:** Recognised in listening; accepted in informal speech; the Afrikaans word expected in formal texts.
- **Pitfalls:** English speakers over-use English; learners from other languages miss the switch. Hindi speakers are used to similar English mixing (positive).
- **Teach and prove:** Listening recognition, pick the Afrikaans equivalent. Recognition of switches; one productive use is the Afrikaans word chosen in a formal item.
- **Sources:** Usage [I]; map policy, `docs/curriculum/af.md` header and §1 [V-doc].

### `adverbs-and-adverb-order`
- **Form:** Adjectives serve as adverbs with no ending; middle-field order time before manner before place [I]; *ook*, *al*, *nog*, *graag*, *gou* after the finite verb.
- **Use:** Adding when, how and where to clauses.
- **Pitfalls:** English speakers put place before time and add a "-ly" equivalent; Spanish, French and Portuguese speakers put adverbs between subject and verb; Chinese speakers put adverbs before the verb; Hindi speakers put them before the final verb.
- **Teach and prove:** Tile ordering with several adverbs, choose the position. One productive use: a learner-produced clause with two adverbials in correct order.
- **Sources:** DON, adverb placement [I].

### `quantity-words`
- **Form:** *baie*, *min*, *'n paar*, *'n bietjie*, *genoeg*, *elke*, *alle*, *meer*, *minder*; a measure noun directly followed by the noun, no "of" word; units without plural after numbers. *te* plus adjective for "too" (*te duur*, *te groot*) for shopping and complaints, recognised and produced from A2 (added 2026-12-09 after review B; *vir ... om te* stays at B1, `te-and-om-te-extended`) [I].
- **Use:** Shopping, cooking and descriptions.
- **Pitfalls:** English speakers insert *van* for "of"; Spanish, French and Portuguese speakers add *van* (*de*); Chinese speakers add a classifier; all add *-s* to units.
- **Teach and prove:** Choose-the-form, typed fill-blank, shopping list. One productive use: a correct quantity phrase in a learner-produced sentence.
- **Sources:** Wikipedia, "Afrikaans grammar" (units of measure take no plural), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09]; other forms: DON [I].

### `moet-nie-and-hoef-nie`
- **Form:** *moet* (must, have to); *moet nie* / *moenie* (must not); *hoef ... nie te ... nie* (need not); *nodig* for necessity.
- **Use:** Prohibition vs lack of obligation.
- **Pitfalls:** English speakers use *moet nie* for "don't have to"; Spanish, French and Portuguese speakers likewise (their "no tener que" / "ne pas devoir" split differs); Chinese speakers (*bù yòng* vs *bù yào*) map well (positive); Hindi speakers confuse the two.
- **Teach and prove:** Choose-the-meaning, transform, typed fill-blank. One productive use: a learner-produced *hoef nie te* or *moenie* clause with correct meaning and order.
- **Sources:** Wikipedia, "Afrikaans grammar" (*moenie* from *moet nie*), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09]; *hoef*: DON [I].

### `independent-possessives`
- **Form:** *myne*, *joune*, *syne*, *hare*, *ons s'n*, *julle s'n*, *hulle s'n*, *u s'n*; *s'n* after a name or noun; *wie s'n* for "whose" (standalone).
- **Use:** Possessives without a following noun.
- **Pitfalls:** English speakers use *se* or the determiner form alone; Spanish, French and Portuguese speakers add an article; Chinese speakers drop the noun after *de* (positive); Hindi speakers use the determiner form.
- **Teach and prove:** Choose-the-form, transform phrase to standalone. One productive use: a correct standalone possessive.
- **Sources:** Wikipedia, "Afrikaans grammar" (*syne*, *hare*, *ons s'n*, *hulle s'n*; *s'n* from *syne*), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09]; *myne* is also listed there [V, secondary, read 2026-12-09]; *joune*, *wie s'n*: AWS, DON [I].

### `confusable-verbs`
- **Form:** *weet* (facts) vs *ken* (people, places, skills); *leer* for both learn and teach; *bring* vs *neem*; *sit* as everyday "put", with *lê* and *plaas*; band A2.
- **Use:** Very frequent verbs where English splits meanings differently.
- **Pitfalls:** English speakers use *weet* for people; Spanish and Portuguese speakers (*saber/conhecer*) and French speakers (*savoir/connaître*) map *weet/ken* well (positive); Chinese speakers (*zhīdào/rènshi*) also (positive); Hindi speakers use one verb.
- **Teach and prove:** Choose-the-verb in context, typed fill-blank. One productive use: the right verb of a pair in a learner-produced clause.
- **Sources:** DON [I]; contrast notes, `docs/curriculum/af.md` §5 [V-doc].

## B1

### `passive`
- **Form:** Present passive: *word* plus the past participle at the end; past passive: *is* plus participle; *was* plus participle in formal writing for an earlier past; the doer with *deur*.
- **Use:** Processes, rules, news and instructions where the doer is unknown or unimportant. *is* plus participle in the past implies the result still exists; *was* implies it no longer does.
- **Pitfalls:** English speakers read *is gemaak* as present ("is made") rather than past ("was made") and use *was* for every past passive. Learners who know Dutch or German use *werd*/*wurde*. Spanish, French and Portuguese speakers use a reflexive passive. Chinese speakers (*bèi*) over-mark the doer. Hindi speakers use *jānā*-type auxiliaries mapped onto *gaan*.
- **Teach and prove:** Transform active to passive, choose *word* / *is*, typed answers. One productive use: a learner-produced passive with the right auxiliary for the tense and the participle at the end.
- **Sources:** Wikipedia, "Afrikaans grammar" (passive: *word* plus participle present; *is* plus participle past; *was* for pluperfect in formal writing and the exists-or-not nuance), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09]; *deur*: DON [I].

### `pronominal-adverbs`
- **Form:** *daar-*, *hier-* and *waar-* joined to a preposition instead of a pronoun for things: *daarmee*, *daarvan*, *daaroor*, *waarmee*, *hiermee*; *met* becomes *mee* and *tot* becomes *toe* in these forms [I]. In speech the parts are often split around other words (*daar ... mee*).
- **Use:** Referring to things (not people) after prepositions; questions with *waar-*.
- **Pitfalls:** English, Spanish, French and Portuguese speakers say preposition plus *dit*. Chinese and Hindi speakers drop the reference. Everyone keeps *met* instead of *mee*.
- **Teach and prove:** Transform preposition plus *dit* to a pronominal adverb, choose-the-form, recognition of split forms. One productive use: a correct pronominal adverb in a learner-produced clause.
- **Sources:** DON, chapter on pronominal adverbs [I].

### `relatives-beyond-wat`
- **Form:** After prepositions: preposition plus *wie* for people, *waar-* plus preposition for things (*waarmee*, *waarin*) [V WP Afrikaans grammar, en.wikipedia.org/wiki/Afrikaans_grammar, read 2026-12-09]; *waarvan* [I]; *wie se* for "whose" with people [V WP Afrikaans grammar, en.wikipedia.org/wiki/Afrikaans_grammar, read 2026-12-09] and *wat se* for things or people in speech [I].
- **Use:** Relative clauses with prepositions and possession.
- **Pitfalls:** English speakers strand prepositions or use *wat* after them. Spanish, French and Portuguese speakers translate *cuyo*/*dont*/*cujo* literally. Chinese speakers prenominal-modify. Hindi speakers use *jis* correlatives.
- **Teach and prove:** Join sentences, choose-the-form, typed answers. One productive use: a learner-produced relative clause with *waar-* plus preposition or *wie se*.
- **Sources:** Wikipedia, "Afrikaans grammar" (relative pronouns list including *wie se*), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09]; *waar-* forms, *wat se*: DON [I].

### `reported-speech`
- **Form:** *dat*-clauses for statements, *of*-clauses for yes/no questions, question-word clauses for open questions, all verb-final; pronouns and time words shift; the tense of the original is usually kept [I].
- **Use:** Relaying what someone said or asked.
- **Pitfalls:** English and French speakers backshift the tense; Spanish and Portuguese speakers backshift and use subjunctive-like forms; all learners keep main-clause order; Chinese speakers omit *dat*.
- **Teach and prove:** Transform direct to reported, typed answers, relay task. One productive use: a reported statement or question with correct conjunction and verb position.
- **Sources:** DON, reported speech [I].

### `unreal-conditions-sou`
- **Form:** *as* clause with *was*, *kon*, *sou* plus infinitive or *het* plus participle; main clause with *sou* plus infinitive; wishes with *ek wens* and *as ... maar* [I]; optative *mag* in fixed wishes, recognition only [I]; advice with *sou*.
- **Use:** Hypotheses, wishes and polite advice about the present and future.
- **Pitfalls:** English speakers use *sou* in both clauses inconsistently or *het*; Spanish, French and Portuguese speakers look for a subjunctive or conditional ending; Chinese speakers rely on context; Hindi speakers use a habitual-past form.
- **Teach and prove:** Transform real to unreal, choose-the-form, typed answers. One productive use: a learner-produced unreal condition with *sou* in the main clause and correct verb positions.
- **Sources:** Wikipedia, "Afrikaans grammar" (conditional with *sou* plus infinitive), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09]; wishes and advice: DON [I].

### `earlier-past`
- **Form:** Afrikaans has no true pluperfect; the earlier past is expressed with the plain perfect, made clear with *al* or *klaar* (the default, speech and writing) [V, secondary: WP "Afrikaans grammar", read 2026-12-09]; *het* plus participle plus *gehad* as a marked earlier past in speech and writing [I]; *was* plus participle for the formal passive pluperfect [V, secondary: WP "Afrikaans grammar", read 2026-12-09]; *had* plus participle is archaic, recognition only [I].
- **Use:** Ordering past events; the default is the perfect with *al*/*klaar*, the marked form *het ... gehad*.
- **Pitfalls:** English, Spanish, French and Portuguese speakers over-use a pluperfect where Afrikaans uses the plain past. Chinese and Hindi speakers rely on adverbs (positive with *al/klaar*).
- **Teach and prove:** Recognition in texts (including archaic *had* plus participle), choose the plain past with *al*/*klaar*, transform. One productive use: an earlier past correctly marked with *al* or *klaar*, or with *het ... gehad*.
- **Sources:** Wikipedia, "Afrikaans grammar" ("Modern Afrikaans also lacks a pluperfect", expressed with the perfect; *was* plus participle for the formal passive pluperfect; *had* a rare preterite), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09]; *het ... gehad* and archaic *had* plus participle: DON and usage [I]. Corrected 2026-12-09 after review A.

### `verb-clusters`
- **Form:** At the end of a subordinate clause: modal or auxiliary plus infinitive (*kan kom*, *sal moet werk*); participle before *het* (*gewerk het*); in the perfect of modals, *het* plus *kon/wou/moes* plus infinitive [I]. Main clauses keep only the finite verb second.
- **Use:** Subordinate clauses with modals and tenses together.
- **Pitfalls:** Learners who know German or Dutch use their cluster orders; English, Spanish, French and Portuguese speakers keep the cluster after the subject; Chinese speakers drop auxiliaries; Hindi speakers order them main verb first.
- **Teach and prove:** Tile ordering of clusters, transform main to subordinate. One productive use: a learner-produced subordinate clause with a two-verb cluster in correct order.
- **Sources:** DON, verb clusters [I].

### `associative-plural`
- **Form:** A name or kinship word plus *-hulle* for a person and their group (*ma-hulle*, a name plus *-hulle*), with a hyphen.
- **Use:** Very frequent in speech for family and friends; informal.
- **Pitfalls:** All learners read it as "mother and them" with a conjunction or think it is a plural of the noun. Hindi speakers (*vagairah*-like constructions) and Chinese speakers (*-men* with names in some uses) may find it familiar [I].
- **Teach and prove:** Listening recognition, choose the meaning, typed form. Recognised from A2 (feed pre-teaching item and A2 placement note, map) *(judgement)*; production counted at B1. One productive use: a correctly hyphenated *-hulle* form in a learner-produced clause.
- **Sources:** Wikipedia, "Afrikaans grammar" (associative plural *Thabo-hulle*, *ma-hulle*), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09].

### `time-and-reason-clauses`
- **Form:** *toe* (when, one past event), *terwyl*, *nadat*, *voordat*, *sodra*, *totdat*, *sodat*, *aangesien*; all verb-final.
- **Use:** Sequencing and explaining events.
- **Pitfalls:** English speakers use *wanneer* for past single events instead of *toe*; Spanish, French and Portuguese speakers confuse *sodat* (purpose/result) with *omdat*. All keep main-clause order.
- **Teach and prove:** Join clauses, choose the conjunction, tile ordering. One productive use: a learner-produced time or reason clause with verb-final order.
- **Sources:** DON, subordinating conjunctions [I].

### `te-and-om-te-extended`
- **Form:** *te* plus adjective or adverb ("too": *te groot*, *te veel*); *vir* plus subject plus *om ... te* for an infinitive with its own subject [I].
- **Use:** Saying something is excessive and expressing purpose or need for another person.
- **Pitfalls:** English speakers confuse *te* "too" with *te* "to"; Spanish, French and Portuguese speakers use a subjunctive-like clause; Chinese speakers use *tài*. All learners omit *vir* before the subject.
- **Teach and prove:** Choose-the-form, transform, typed answers. One productive use: a correct *te* plus adjective or *vir ... om te* clause.
- **Sources:** DON, the infinitive [I].

### `indefinite-pronouns`
- **Form:** *iemand*, *niemand*, *almal* [V WP Afrikaans grammar, en.wikipedia.org/wiki/Afrikaans_grammar, read 2026-12-09]; *iets*, *niks*, *elkeen*, *enige*, *iewers*, *nêrens* [I]; negative ones take the final *nie*.
- **Use:** Unspecified people and things; negatives in questions and answers.
- **Pitfalls:** English speakers use *iemand* plus *nie* instead of *niemand* and forget the final *nie*; Spanish, French and Portuguese speakers double negators in the wrong place; Chinese and Hindi speakers use question words as indefinites.
- **Teach and prove:** Choose-the-form, transform positive to negative. One productive use: a negative indefinite with the final *nie*.
- **Sources:** DON [I]; final *nie* with negatives: Wikipedia, "Afrikaans grammar" (negation), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09].

### `negation-in-complex-sentences`
- **Form:** The final *nie* closes the whole sentence after a subordinate clause when the main clause is negated; *ook nie*, *nog nie*, *nooit* take the final *nie*; two adjacent *nie*'s merge into one.
- **Use:** Long negative sentences in speech and writing.
- **Pitfalls:** All learners put the second *nie* at the end of the main clause before the subordinate clause, or double it at a clause boundary.
- **Teach and prove:** Tile ordering, choose the position, typed answers. One productive use: a learner-produced complex negative sentence with *nie* correctly placed.
- **Sources:** Wikipedia, "Afrikaans grammar" (first *nie* before the subordinate clause, second closing it), https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary, read 2026-12-09]; Biberauer [I].

### `van-in-writing`
- **Form:** *van* for possession of things and in titles; speech prefers *se*.
- **Use:** Formal writing, headings and fixed names.
- **Pitfalls:** Spanish, French and Portuguese speakers over-use *van* in speech; English speakers mix both in one phrase.
- **Teach and prove:** Choose *se* or *van* for a register, transform. One productive use: *van* used correctly in a formal written item.
- **Sources:** DON, possession [I].

### `work-and-study-vocab`
- **Form:** Jobs, workplaces, applications, schools and universities (*werk*, *aansoek*, *onderhoud*, *skool*, *universiteit*, *graad*); band B1.
- **Use:** Talking about work and study, applications.
- **Pitfalls:** *onderhoud* is an interview (also maintenance) [I]; *graad* is a degree and a school grade [I].
- **Teach and prove:** Read a job ad, typed recall. One productive use: a work word used correctly in a learner-produced text.
- **Sources:** CEFR B1 domain [V-doc: `can-do.md` §1]; meanings [I].

### `technology-internet-vocab`
- **Form:** Devices, apps and online services, AWS forms (*rekenaar*, *selfoon*, *webwerf*, *aflaai*) and the English words people use; band B1.
- **Use:** Everyday technology; English words common in speech.
- **Pitfalls:** Learners use only English words; separable *aflaai* splits.
- **Teach and prove:** Match AWS word to English, typed recall. One productive use: the Afrikaans word used in a formal item.
- **Sources:** CEFR B1 domain [V-doc: `can-do.md` §1]; forms [I].

### `housing-vocab`
- **Form:** Renting, flats, deposits, utilities and neighbours (*huur*, *woonstel*, *deposito*, *bure*, *krag*, *water*); band B1.
- **Use:** Renting and household problems.
- **Pitfalls:** *krag* is electricity (and strength) [I]; *huur* is rent as noun and verb.
- **Teach and prove:** Read an ad, scene target (problem with a landlord). One productive use: a housing word in a complaint or question.
- **Sources:** CEFR B1 domain [V-doc: `can-do.md` §1]; meanings [I].

### `everyday-admin-vocab`
- **Form:** Identity documents, banks, municipalities, forms and official letters (*ID*, *rekening*, *munisipaliteit*, *vorm*, *aansoek*); band B1.
- **Use:** Admin tasks and official letters.
- **Pitfalls:** *rekening* is a bill and an account [I].
- **Teach and prove:** Read a form, fill it in. One productive use: a correctly filled form or short admin message.
- **Sources:** CEFR B1 domain [V-doc: `can-do.md` §1]; meanings [I].

### `false-friends`
- **Form:** Words that look like words in the learner's language but differ in meaning, keyed by native language; band B1 (examples per language built with reviewers).
- **Use:** Avoiding misunderstandings.
- **Pitfalls:** English speakers with *slim*, *bly*, *pers* and *kwaad* [I]; Spanish, French and Portuguese speakers with Romance-looking loans; learners who know Dutch with shifted Dutch cognates.
- **Teach and prove:** Choose-the-meaning, typed translation. One productive use: correct use of a listed false friend.
- **Sources:** Contrast notes, `docs/curriculum/af.md` §5 [V-doc]; examples [I].

### `words-from-many-sources`
- **Form:** Everyday words from Malay, Portuguese, Khoekhoe and Bantu languages (examples to be checked against WAT etymologies); band B1.
- **Use:** Cultural knowledge: Afrikaans was shaped by many peoples.
- **Pitfalls:** Unverified etymologies spread easily; every etymology must be checked against WAT before use. Brazilian Portuguese speakers recognise Portuguese loans (positive).
- **Teach and prove:** Match word to source language, short reading. Recognition only (cultural vocabulary).
- **Sources:** Ponelis, *The Development of Afrikaans* (1993) [I]; WAT, https://www.wat.co.za [I for etymologies]; readiness brief `docs/languages/af.md` §6 [V-doc].

### `connected-speech-reductions`
- **Form:** Dropped endings, merged words and reduced function words in natural speech (including *nasal-vowels-before-s* and weak forms).
- **Use:** Following natural clips; production not required.
- **Pitfalls:** All learners miss the final *nie* and merged pronouns in fast speech.
- **Teach and prove:** Listening gap-fill, dictation. Recognition only; pronunciation concept, excluded from level-up (D8).
- **Sources:** DON [I]; placement *(judgement)*, `docs/curriculum/af.md` [V-doc].

### `intonation-patterns`
- **Form:** Falling melody for statements and commands; continuing (level or slightly rising) melody at non-final clause ends; echo-question rise [I].
- **Use:** Signalling finality, continuation and surprise.
- **Pitfalls:** Chinese speakers transfer lexical tone; French speakers use phrase-final rises everywhere; Hindi speakers use different focus marking.
- **Teach and prove:** Listen-and-choose, Say-it with feedback only. Pronunciation concept, excluded from level-up (D8).
- **Sources:** DON [I]; scoring policy, `docs/curriculum/af.md` §4 [V-doc].

### `modal-particles`
- **Form:** *mos* (as you know), *sommer* (just, for no special reason), *darem* (at least, after all), *nogal* (rather, surprisingly), *maar* (just, simply), *tog* (still, after all), *ook* (also, intensifying) [I]; in the middle field after the finite verb.
- **Use:** Attitude and shared knowledge in speech; very frequent.
- **Pitfalls:** All learners translate them literally or omit them; learners who know Dutch or German map *mos*/*tog* onto *toch*/*doch* imperfectly. Chinese speakers (sentence-final particles) grasp the function (positive).
- **Teach and prove:** Choose the particle for a context, listening recognition. One productive use: a particle used appropriately in a learner-produced spoken turn.
- **Sources:** DON [I]; usage [I].

### `spoken-fillers`
- **Form:** *ag*, *nou ja*, *jy weet*, *ja-nee*, *eintlik*, *soos* [I].
- **Use:** Hesitation, turn-taking and agreement; *ja-nee* is an idiomatic agreement or resignation marker [I].
- **Pitfalls:** All learners read *ja-nee* as contradictory; English speakers fill with English "like".
- **Teach and prove:** Listening recognition, choose the function. One productive use: a filler used naturally in a spoken scene.
- **Sources:** CEFR B1 can-do [V-doc: `can-do.md` §1]; usage [I].

### `idioms`
- **Form:** High-frequency idioms of conversation, taught as units with their register (list built from the frequency source and WAT) [I].
- **Use:** Understanding and using common idioms.
- **Pitfalls:** Literal translation by all learners; register mistakes.
- **Teach and prove:** Match idiom to meaning, choose the context. One productive use: an idiom used in a suitable context.
- **Sources:** CEFR B1 domain [V-doc: `can-do.md` §1]; WAT, https://www.wat.co.za [I].

### `sequencing-a-story`
- **Form:** *toe* (then), *daarna*, *later*, *eers*, *uiteindelik*, plus time clauses (`time-and-reason-clauses`), with inversion after fronted sequencers.
- **Use:** Telling a story or a film plot in order.
- **Pitfalls:** Missing inversion (English, Spanish, French, Portuguese, Chinese); *wanneer* for single past events.
- **Teach and prove:** Order pictures and narrate, typed story. One productive use: a sequence of three events with correct sequencers and order.
- **Sources:** CEFR B1 can-do [V-doc: `can-do.md` §1]; forms [I].

### `expressing-opinion`
- **Form:** *ek dink dat ...*, *volgens my*, *na my mening*, *ek glo* [I], with verb-final dat-clauses or V2 without *dat*.
- **Use:** Giving and asking for opinions with reasons.
- **Pitfalls:** Wrong order after *ek dink* with or without *dat* (all learners).
- **Teach and prove:** Scene target (discuss), typed opinion. One productive use: an opinion with a reason in correct order.
- **Sources:** CEFR B1 can-do [V-doc: `can-do.md` §1]; formulas [I].

### `cause-and-consequence`
- **Form:** *want*, *omdat*, *daarom* (with inversion), *sodat*, *dus* [I].
- **Use:** Explaining reasons and results.
- **Pitfalls:** No inversion after *daarom* (English, Spanish, French, Portuguese, Chinese); mixing *want*/*omdat* orders.
- **Teach and prove:** Join clauses, choose the connector. One productive use: a cause or result with correct order.
- **Sources:** CEFR B1 can-do [V-doc: `can-do.md` §1]; DON [I].

### `complaints-and-problems`
- **Form:** *ek het 'n probleem met ...*, *sou u ... kon ...?* [I], *ongelukkig*, polite requests and unreal *sou*.
- **Use:** Explaining a problem and asking for a solution politely.
- **Pitfalls:** English speakers are too indirect or too blunt; Chinese and Hindi speakers over-soften; Spanish and French speakers over-use *u*.
- **Teach and prove:** Scene target (complain at a shop), Say-it. One productive use: a polite complaint with a request.
- **Sources:** CEFR B1 can-do [V-doc: `can-do.md` §1]; formulas [I].

### `hopes-plans-ambitions`
- **Form:** *ek hoop om te ...*, *ek beplan om te ...*, *ek wil graag ...*, *ek sou graag wou ...* [I].
- **Use:** Talking about plans and wishes.
- **Pitfalls:** Missing *om ... te* or misplaced infinitive (all learners).
- **Teach and prove:** Scene target, typed answers. One productive use: a plan or hope with correct infinitive construction.
- **Sources:** CEFR B1 can-do [V-doc: `can-do.md` §1]; forms [I].

### `online-comments-and-replies`
- **Form:** Short comments, replies and clarification questions; opinion and agreement phrases.
- **Use:** Commenting on posts and replying.
- **Pitfalls:** Register mismatches (too formal or too blunt); English-only replies [I]. Spanish, French and pt-BR speakers write long, formal comments; zh-Hans and hi speakers soften disagreement indirectly and may read Afrikaans directness as rude [I].
- **Teach and prove:** Write a reply to a post, choose a reaction. One productive use: a suitable comment with correct order.
- **Sources:** CEFR B1 online can-do [V-doc: `can-do.md` §1].

### `summarising-a-short-text`
- **Form:** *die teks gaan oor ...*, *volgens die artikel ...*, dat-clauses [I].
- **Use:** Passing on the information in a clear short text.
- **Pitfalls:** Copying sentences instead of summarising; main-clause order in dat-clauses (English, Spanish, French, pt-BR, zh-Hans speakers) [I]; Hindi speakers put the main verb last [I].
- **Teach and prove:** Read then summarise (typed), choose the best summary. One productive use: a short correct summary.
- **Sources:** CEFR B1 mediation can-do [V-doc: `can-do.md` §1]; formulas [I].

### `checking-understanding`
- **Form:** *ekskuus?*, *wat bedoel jy?*, *kan jy dit herhaal?*, *bedoel jy dat ...?* [I].
- **Use:** Repeating back, asking for repetition and confirming details.
- **Pitfalls:** English speakers say "sorry" in English; Chinese and Hindi speakers avoid asking; *bedoel* vs *beteken* confusion (all learners) [I].
- **Teach and prove:** Scene target with unclear input, choose the phrase. One productive use: a clarification request in a scene.
- **Sources:** CEFR B1 can-do [V-doc: `can-do.md` §1]; formulas [I].

### `informal-go-between`
- **Form:** Relaying with *hy/sy sê ...*, *sy vra of ...*, and *jy*/*u* switching for the two parties.
- **Use:** Relaying the main sense between two people informally.
- **Pitfalls:** Wrong pronoun shift and register with each party [I]. English speakers keep *jy* for both parties; French and Spanish speakers over-use *u*; pt-BR speakers under-use it [I]; zh-Hans and hi speakers soften or omit a refusal when relaying [I].
- **Teach and prove:** Mediation scene. One productive use: a correctly relayed message to the other party.
- **Sources:** CEFR B1 mediation can-do [V-doc: `can-do.md` §1].

### `formal-register`
- **Form:** *Geagte* (Dear) openings, *u* throughout, set closings (*Die uwe*, *Vriendelike groete*) [I], formal conventions.
- **Use:** Formal letters and emails.
- **Pitfalls:** Mixing *jy* and *u*; English letter conventions; Spanish and French speakers over-elaborate.
- **Teach and prove:** Write a formal email, choose the opening and closing. One productive use: a formal message with consistent *u* and set formulas.
- **Sources:** CEFR B1 can-do [V-doc: `can-do.md` §1]; formulas [I].

### `spoken-and-written-afrikaans`
- **Form:** What speech does that writing avoids: *want* for *omdat*, *vir* before objects, *-hulle*, English words, dropped endings.
- **Use:** Choosing the right form for speech or writing; both are correct in their place.
- **Pitfalls:** Learners who studied a textbook judge speech as wrong; learners from clips write spoken forms in formal texts.
- **Teach and prove:** Sort features by speech or writing, rewrite. One productive use: a spoken feature correctly rewritten for writing.
- **Sources:** Map policy, `docs/curriculum/af.md` header [V-doc]; DON and usage [I].

### `varieties-introduction`
- **Form:** Afrikaans across communities and regions, including Kaaps, the Northern Cape and Namibia; common features recognised and accepted.
- **Use:** Respectful recognition; never treating a variety as wrong.
- **Pitfalls:** Learners treat non-standard features as errors; content must never present Kaaps as comedy or "bad Afrikaans".
- **Teach and prove:** Listening recognition with context. Recognition only.
- **Sources:** Kaaps Woordeboek (2026), via readiness brief `docs/languages/af.md` §1 and S13 [V, secondary]; usage [I].

### `habitual-and-background-past`
- **Form:** No imperfect: past habits with *gewoonlik*, *altyd*, *elke dag* plus *het ge-*; background with *was besig om te*; the present used to narrate past events in stories [I].
- **Use:** Describing past habits and setting scenes.
- **Pitfalls:** Spanish, French and Portuguese speakers look for an imperfect tense; English speakers translate "used to" literally; Chinese and Hindi speakers find adverb-based marking natural (positive).
- **Teach and prove:** Choose the form, transform. One productive use: a past habit expressed with an adverb and *het ge-*.
- **Sources:** DON [I].

### `causative-laat`
- **Form:** *laat* plus infinitive at the end for letting and having something done; *laat weet* for "let someone know"; in the perfect *het ... laat* plus infinitive [I].
- **Use:** Permission and causation.
- **Pitfalls:** English speakers use a participle ("have it done"); Spanish, French and Portuguese speakers (*hacer/faire/fazer*) map well (positive) but misplace the infinitive; Chinese speakers (*ràng*) map well (positive).
- **Teach and prove:** Transform, tile ordering. One productive use: a *laat* clause with the infinitive at the end.
- **Sources:** DON [I].

### `posture-verbs-en`
- **Form:** *sit*, *staan*, *lê*, *loop* plus *en* plus a second verb for ongoing action; past *het gesit en* plus bare verb (only the first verb takes *ge-*) [I].
- **Use:** Very frequent in speech and narrative for ongoing actions.
- **Pitfalls:** All learners add *ge-* to the second verb or read the posture literally.
- **Teach and prove:** Recognition in clips (pre-taught from A2 in the feed, map A2 placement note) *(judgement)*, transform to the past. One productive use at B1: a posture-verb construction with correct past form.
- **Sources:** DON [I].

## B2

### `passive-with-modals`
- **Form:** Present passive *word* + past participle, past passive *is* + past participle; with a modal or *sal* the cluster ends in participle + *word*: *moet* ... ge- ... *word*, *kan* ... ge- ... *word*, *sal* ... ge- ... *word* [I]. *Is* + participle also gives a state (resultative) reading, and *was* + participle an earlier-past or past-state reading [I]. The agent is introduced by *deur* [I]. Verbs with an unstressed prefix (*be-*, *ver-*, *ont-*, *her-*, *er-*, *ge-*) take no *ge-*: *besluit*, *vertel*, *ontdek* are their own participles [I].
- **Use:** Formal writing, news and official notices use the passive far more than conversation [I]. The contrast *word* (process, now) versus *is* (event in the past, or a resulting state) is the meaning point at this level; with modals the passive expresses obligation or possibility without naming who acts [I].
- **Pitfalls:** English speakers use *is* for "is being done" (that is *word*) and read *is* + participle only as a present state, missing the past-event reading [I]. Spanish, pt-BR and French speakers map *ser*/*être* onto *is* and use it for present passives, and try a reflexive passive (*se*) that Afrikaans lacks [I]. zh-Hans speakers (被 passive mainly for adverse events) and hi speakers (*jānā* passive, verb-final) tend to avoid the passive or forget the final *word* [I]. All learners add *ge-* to *be-*/*ver-* verbs.
- **Teach and prove:** Choose-the-form (*word* / *is* / *was*), transform active to passive with a modal, typed fill-blank of the final cluster; reading items from notices. One productive use = a correct modal or *sal* passive with participle + *word* in clause-final order in a typed or spoken answer.
- **Sources:** Passive with *word* (present) and *is* (past) and the absence of a separate preterite: Wikipedia, "Afrikaans grammar", https://en.wikipedia.org/wiki/Afrikaans_grammar [V, secondary: WP "Afrikaans grammar", read 2026-12-09]. Modal clusters, state reading, *deur*, prefixed verbs: Donaldson 1993, chapter on the passive [I].

### `participles-as-adjectives`
- **Form:** Past participles used before a noun take the attributive *-e*/*-de*/*-te* pattern of `adjective-endings`: *gekook* → *gekookte*, *gebak* → *gebakte* [I]. A set of old strong participles survive only as adjectives with their own meaning: *gebroke*, *verlore*, *geslote*, *gebonde*, *gesonke* [I]. Present participles end in *-ende* (*komende*, *lopende*, *brandende*), and *al* + *-ende* marks simultaneous action in written style [V, secondary: WP "Afrikaans grammar", read 2026-12-09, for *-ende*; I for the rest].
- **Use:** Mostly written and formal: news, reports, literature; speech prefers a relative clause with *wat* [I]. The old strong forms carry a figurative or fixed sense against the regular verbal participle (*gebreek* for the literal act, *gebroke* in fixed figurative uses) [I].
- **Pitfalls:** English, French, Spanish and pt-BR speakers leave the participle uninflected before the noun (English has no ending; Romance agreement is gender-based, not the Afrikaans attributive *-e*) [I]. Learners build *-ende* forms where Afrikaans uses a relative clause or a plain adjective, over-producing an archaic-sounding style [I]. zh-Hans and hi speakers (participle-like modifiers with 的 / *-vālā*, *-huā*) generally manage the pre-noun position but miss the ending [I].
- **Teach and prove:** Reading-first: match the participle to its verb; choose-the-form (*gebreek* / *gebroke*), typed fill-blank of the attributive ending. One productive use = a correctly inflected past participle before a noun in a typed answer; *-ende* forms are recognition only at B2 *(judgement)*.
- **Sources:** Present participle in *-ende*: [V, secondary: WP "Afrikaans grammar", read 2026-12-09]. Attributive endings, strong participles: Donaldson 1993, adjective and participle chapters [I]; AWS 2017 for spelling [I].

### `nominalisation`
- **Form:** Suffixes *-ing* (*verkiesing*, *regering*, *beplanning*; plural *-s* or *-e*), *-heid* (*vryheid*, *gesondheid*; plural *-hede*), *-skap* (*vriendskap*, *wetenskap*; plural *-skappe*), and the bare infinitive as a neuter-like noun with *die* (*die lees*, *die swem*) [I]. Nominal chains link with *van* and compounds [I].
- **Use:** Reports, news and formal writing pack events into nouns; conversation keeps verbs [I]. Recognising the verb inside the noun is the reading skill; producing *-ing*/*-heid* nouns is the writing skill.
- **Pitfalls:** Learners pick the wrong suffix by analogy with English *-ness*/*-ship*/*-ing* (English *-ing* nouns are much freer than Afrikaans *-ing*) [I]. French, Spanish and pt-BR speakers reach for Latinate *-sie* nouns where a Germanic *-ing* noun is the norm [I]. zh-Hans speakers, whose verbs nominalise without a suffix, drop the suffix [I]. Plurals *-hede*/*-skappe* are forgotten by all.
- **Teach and prove:** Transform verb → noun and adjective → noun (typed), choose-the-suffix, then rewrite a verbal clause in nominal style. One productive use = a correctly formed and pluralised *-ing*, *-heid* or *-skap* noun in a typed answer.
- **Sources:** Donaldson 1993, word-formation chapter [I]; AWS 2017 for spelling of derived forms [I].

### `formal-subordinators`
- **Form:** *hoewel* and *alhoewel* (although), *ofskoon* (although, literary), *tensy* (unless), *mits* (provided that), *indien* (if, formal). All are subordinating: the finite verb goes to the end of their clause, and a fronted subordinate clause is followed by the main-clause verb (V2 inversion) [I].
- **Use:** Formal writing and careful speech; *as* is the everyday "if" and *maar*/*al* the everyday concessives [I]. *Ofskoon* is bookish; *indien* belongs to rules, contracts and reports (`official-formulas`) [I].
- **Pitfalls:** All learners keep main-clause order after these words. French, Spanish and pt-BR speakers (*si*) and hi speakers (*agar*) confuse *as* (if) with *of* (whether) [I]. English speakers add a negation after *tensy* as if it meant "if ... not" in a doubled way [I]. zh-Hans speakers (虽然…但是) add *maar* to the main clause after *hoewel*, which Afrikaans style avoids in writing [I].
- **Teach and prove:** Choose-the-form (register: *as* / *indien*), word-order build (tiles), typed fill-blank of the clause-final verb, transform two sentences into one. One productive use = a correct *hoewel*/*tensy*/*indien* clause with final verb and correct main-clause inversion.
- **Sources:** Donaldson 1993, subordinating conjunctions [I]; map entry and policy on *indien*/*ofskoon*, `docs/curriculum/af.md` header [V-doc].

### `verb-first-conditions`
- **Form:** The condition clause starts with the finite verb and has no *as*: *sou* (should ... happen), *was* (were), *het* (had) + participle [I]. The main clause follows with its own verb in second position, often after *dan* [I].
- **Use:** Formal writing, instructions and literature; speech prefers *as* [I]. *Sou*-first is common in notices and terms and conditions [I].
- **Pitfalls:** English speakers know "Should you ..." and "Had I known" (positive) but forget main-clause inversion afterwards [I]. Learners read the verb-first clause as a question; Spanish, pt-BR, French, hi and zh-Hans have no verb-first conditional, so speakers of those languages need explicit recognition practice [I].
- **Teach and prove:** Recognition first: match a verb-first condition to its *as* equivalent; transform *as* clause → verb-first (typed). One productive use = a correct *sou*-first condition with main-clause inversion in a typed answer.
- **Sources:** Donaldson 1993, conditional sentences [I].

### `old-past-forms`
- **Form:** Beyond *was*, *kon*, *wou*, *moes*, *sou* and *had* (taught earlier), a few rare preterites survive: *wis* (knew), *werd* (became), *dog*/*dag* (thought) [V, secondary: WP "Afrikaans grammar", read 2026-12-09]. They appear in writing, older literature and fixed phrases [I].
- **Use:** Recognition only: the learner must understand them in texts; production uses the perfect with *het* [I]. All other past reference in Afrikaans uses the perfect [V, secondary: WP "Afrikaans grammar", read 2026-12-09].
- **Pitfalls:** Dutch and German knowledge (and English "thought/knew") tempts learners to produce simple-past forms of ordinary verbs, which do not exist in Afrikaans [I]. French, Spanish and pt-BR speakers, used to a simple past (*passé simple*, *pretérito*), look for one [I].
- **Teach and prove:** Recognition only: match form → present/perfect equivalent; spot the old form in a short quoted text. No production items.
- **Sources:** Wikipedia, "Afrikaans grammar", https://en.wikipedia.org/wiki/Afrikaans_grammar, read 2026-12-09: preterite replaced by the perfect except modals and *was*; *had*, *wis*, *werd*, *dog*/*dag* as rare preterites [V, secondary]. Recognition-only policy: `docs/curriculum/af.md` [V-doc].

### `fronting-and-afterthoughts`
- **Form:** Any constituent (object, adverbial, subordinate clause, infinitive phrase) can stand first; the finite verb stays second and the subject follows it [I]. In speech, prepositional phrases and some adverbials are placed after the clause-final verb cluster (extraposition) [I]. Spoken left dislocation repeats a fronted noun with a demonstrative such as *dié* or *daai* [I].
- **Use:** Fronting marks topic or contrast; extraposition lightens a heavy clause and is normal in speech, less so in formal writing [I].
- **Pitfalls:** All learners put the subject first after a fronted element (English, French, Spanish, pt-BR, zh-Hans order). hi speakers, used to free topic order with the verb last, front correctly but drop V2 [I]. Advanced learners over-apply extraposition in formal writing [I].
- **Teach and prove:** Word-order build with a given first element, transform (front the object or adverbial), Say-it with a contrast prompt. One productive use = a correct V2 clause with a non-subject first in a typed or spoken answer.
- **Sources:** Donaldson 1993, word order chapters [I]; V2 notes in `docs/launch-languages.md` §3.4 (Dutch, applies to Afrikaans) [V-doc].

### `negation-scope`
- **Form:** Sentence negation: *nie* after the finite verb (and pronoun objects) plus a final *nie* at the end of the clause [V, secondary: WP "Afrikaans grammar", read 2026-12-09]. Constituent negation: *nie* directly before the negated part, still with a clause-final *nie* [I]. Correction pattern *nie* ... *nie*, *maar* ... [I]. *Geen*, *niks*, *niemand*, *nooit*, *nêrens* also take the final *nie* [I]. When the first *nie* would end the clause, only one *nie* is said [I].
- **Use:** Position of the first *nie* sets the scope (whole clause versus one part); quantifier scope (*nie almal nie* versus *almal* ... *nie*) is a B2 meaning contrast [I].
- **Pitfalls:** English speakers drop the final *nie* or put the first *nie* in English position [I]. Spanish and pt-BR speakers (negative concord, *não* ... *não*) have a bridge but place the second element wrongly; French speakers carry *ne ... pas* placement [I]. zh-Hans and hi speakers (single preverbal 不/没, *nahīṃ*) forget the second *nie* [I]. All learners double *nie* in clauses where only one is said.
- **Teach and prove:** Choose-the-position (tiles), meaning-match (whole versus part negation), typed transform (affirmative → negated part). One productive use = a correctly placed constituent negation with final *nie* in a typed answer.
- **Sources:** Double negation integrated into the standard: [V, secondary: WP "Afrikaans grammar", read 2026-12-09]. Scope and constituent negation: Biberauer's work on Afrikaans negation [I]; Donaldson 1993, negation [I].

### `hearsay-in-the-news`
- **Form:** Adverbs *glo* (reportedly), *kwansuis* (supposedly, with doubt), *blykbaar*, *skynbaar*, *na bewering* (allegedly); *volgens* + source; *sou* + infinitive or *sou* + participle + *het* for an alleged action [I].
- **Use:** News distances itself from unconfirmed claims with these words; *kwansuis* adds scepticism or irony and is not neutral [I]. The reader must tell a reported claim from a confirmed fact (`cando.b2.mediation`).
- **Pitfalls:** Learners read *glo* only as the verb "believe" [I]. French (*conditionnel journalistique*), Spanish and pt-BR (journalistic conditional) speakers have a direct parallel to *sou* (positive) [I]. English, zh-Hans and hi speakers read *sou* + *het* as a counterfactual "would have" [I].
- **Teach and prove:** Reading items: classify statements as confirmed or reported; choose-the-word (*glo* / *kwansuis* / *volgens*). One productive use = relaying a claim with *glo* or *volgens* in a typed summary.
- **Sources:** Donaldson 1993, modal adverbs and *sou* [I]; usage in news reports [I].

### `news-and-media-vocab`
- **Form:** The broadcast and press field, band 5 (lemmas 3,001–5,000), the B2 owned band [V-doc: frequency/af.md]: *nuus*, *berig*, *verslag*, *koerant*, *uitsending*, *onderhoud*, *opskrif*, *verslaggewer*, *joernalis*, *redakteur*, *bron* [I].
- **Use:** Following radio and TV news (RSG, kykNET) and press reports, and talking about them [I].
- **Pitfalls:** *Berig* (a news report) and *verslag* (an account or formal report) are confused by all learners [I]. English speakers read *onderhoud* only as "maintenance" (it is also "interview") [I]. French speakers may link *koerant* to *courant*; the meaning is "newspaper" [I].
- **Teach and prove:** Flashcards from frequency order, listening match with news clips, typed fill-blank. One productive use = the target word typed or said correctly in context.
- **Sources:** Band from `docs/curriculum/frequency/af.md` "Lessons and feed" [V-doc]; word list from Okiri's frequency plan, `docs/languages/af.md` §2 [V-doc]; meanings [I], check against WAT (https://www.wat.co.za).

### `society-politics-vocab`
- **Form:** Institutions and politics in South Africa and Namibia, band 5 [V-doc: frequency/af.md]: *regering*, *parlement*, *verkiesing*, *party*, *minister*, *munisipaliteit*, *wetgewing*, *grondwet*, *stem* [I].
- **Use:** News and discussion of public life; political topics are never auto-published (brief §6) [V-doc].
- **Pitfalls:** *Stem* is both "vote" and "voice" (and the verb) [I]. *Party* is a political party and also a party (celebration) [I]. Learners from all six native languages import their own country's institutional terms; South African terms (*munisipaliteit*, *provinsie*) need teaching [I].
- **Teach and prove:** Flashcards, reading match with news headlines, typed fill-blank. One productive use = the word typed or said correctly in context.
- **Sources:** `docs/curriculum/af.md` §3 band [V-doc]; sensitivity policy `docs/languages/af.md` §6 [V-doc]; meanings [I].

### `business-and-economy-vocab`
- **Form:** Companies, jobs, farming, finance and trade, band 5 [V-doc: frequency/af.md]: *maatskappy*, *besigheid*, *werkloosheid*, *belasting*, *rente*, *aandeel*, *begroting*, *oes*, *uitvoer*, *invoer*, *rand* [I].
- **Use:** Business news, work talk, the farming economy [I].
- **Pitfalls:** *Maatskappy* (company) versus *geselskap* (company of people) [I]. English speakers use the English insertions (*business*, *budget*) where formal Afrikaans has its own word (`english-in-everyday-afrikaans`) [I].
- **Teach and prove:** Flashcards, reading match, typed fill-blank. One productive use = the word typed or said correctly in context.
- **Sources:** `docs/curriculum/af.md` §3 [V-doc]; meanings [I].

### `science-environment-vocab`
- **Form:** Drought, water, energy, health research, band 5 [V-doc: frequency/af.md]: *droogte*, *damvlak*, *beurtkrag* (load-shedding), *sonkrag*, *klimaatsverandering*, *navorsing*, *entstof*, *besoedeling* [I].
- **Use:** Environment and health news in a South African setting [I].
- **Pitfalls:** Long compounds with linking *-s-* (*klimaatsverandering*) are misspelt by all learners [I]. Learners use English *load-shedding* where the Afrikaans word is *beurtkrag* [I].
- **Teach and prove:** Flashcards, compound splitting, typed fill-blank. One productive use = the word typed or said correctly in context.
- **Sources:** `docs/curriculum/af.md` §3 [V-doc]; meanings [I].

### `arts-culture-vocab`
- **Form:** Literature, film, music, theatre and festivals, band 5 [V-doc: frequency/af.md]: *letterkunde*, *roman*, *digter*, *digbundel*, *toneel*, *rolprent*, *fliek*, *kunstefees*, *verhoog*, *resensie* [I].
- **Use:** Talking about books, film, music and the arts festivals (*kunstefees*) [I].
- **Pitfalls:** *Roman* is a novel, not "Roman" (all native languages with *romance*/*roman* cognates: French and pt-BR positive, English negative) [I]. *Fliek* (informal) versus *rolprent* (formal) is a register choice [I].
- **Teach and prove:** Flashcards, reading match with festival programmes, typed fill-blank. One productive use = the word typed or said correctly in context.
- **Sources:** `docs/curriculum/af.md` §3 [V-doc]; meanings [I].

### `word-building`
- **Form:** Prefixes *on-* (negation), *ver-*, *be-*, *ont-*, *her-*, *wan-*; suffixes *-heid*, *-ing*, *-skap*, *-lik*, *-baar*, *-loos*, *-agtig*, *-erig*, *-tjie* (`diminutives`); natural-gender suffixes for people *-es*, *-in*, *-ster* (lexical, not grammatical gender; recognised at A1 in `jobs-vocab`) [I]; compounds written as one word, with linking *-s-* or *-e-* [I].
- **Use:** Understanding new words from known parts and forming transparent derivations; the frequency plan counts transparent compounds with their parts [V-doc].
- **Pitfalls:** All learners write compounds as two words (English habit) [I]. *-lik* versus *-baar* (*sigbaar*, not a *-lik* form) and *on-* versus *nie-* are confused [I]. French, Spanish and pt-BR speakers reorder compound parts (head first) [I]; zh-Hans compounds are head-final like Afrikaans (positive) [I].
- **Teach and prove:** Split-the-compound, build-the-word from parts (typed), choose-the-affix. One productive use = a correctly formed and spelt derivation or compound in a typed answer.
- **Sources:** AWS 2017 for compound spelling [I]; Donaldson 1993, word formation [I]; counting rules `docs/curriculum/af.md` §3 [V-doc].

### `contrastive-focus-accent`
- **Form:** The main sentence accent moves to the word being contrasted or corrected, without a change of word order or a particle [I]. It combines with `negation-scope` in *nie* ... *maar* corrections [I].
- **Use:** Correcting, contrasting, answering "which one" [I].
- **Pitfalls:** English speakers do this naturally (positive) [I]. French speakers use a cleft or phrase-final stress instead; Spanish and pt-BR speakers move the word to the end [I]. zh-Hans speakers use 是 or word order and may use pitch inconsistently; hi speakers use the particle *hī* instead of accent [I].
- **Teach and prove:** Listen-and-choose (which word was contrasted), Say-it with a contrast prompt; scored as feedback only (map §4: intonation not scored). One productive use = a spoken answer with the accent on the contrasted word (feedback, not graded).
- **Sources:** Donaldson 1993, stress and intonation [I]; scoring policy `docs/curriculum/af.md` §4 [V-doc].

### `compound-and-prefix-stress`
- **Form:** Compounds stress the first part [I]. Verbs with *deur-*, *oor-*, *om-*, *onder-*, *voor-* exist in pairs: stressed separable prefix versus unstressed inseparable prefix, with different meanings and participles (*vóórkom* "occur", participle *voorgekom*; *voorkóm* "prevent", participle *voorkom*) [I].
- **Use:** The stress tells the listener which verb is meant and whether it separates [I].
- **Pitfalls:** All learners carry their native stress: French speakers stress phrase-finally; Spanish and pt-BR speakers stress the penultimate; zh-Hans speakers give equal weight to syllables; hi speakers place stress by syllable weight [I]. English speakers know noun–verb stress pairs (positive) but not separability [I].
- **Teach and prove:** Listen-and-choose the meaning, choose the participle, Say-it. One productive use = the correct participle for a stress pair in a typed answer. Spoken stress is feedback only: transcript matching cannot register stress (`docs/curriculum/phonology/af.md`, Speech technology notes) [V-doc].
- **Sources:** Donaldson 1993, separable and inseparable verbs [I]; scoring `docs/curriculum/phonology/af.md` Speech technology notes and map §4 [V-doc].

### `argument-connectors`
- **Form:** Adverbial connectors that take first position and trigger verb-second inversion: *verder*, *boonop*, *daarbenewens*, *buitendien*, *nietemin*, *tog*, *desondanks*, *gevolglik*, *dus*, *daarom* [I]. Coordinators *en*, *maar*, *of*, *want* keep normal order; subordinators (*omdat*, *hoewel*) send the verb to the end [I].
- **Use:** Adding, contrasting, conceding and concluding in essays, reports and discussion [I].
- **Pitfalls:** The three word-order classes are the core error for speakers of all six native languages: English, French, Spanish, pt-BR and zh-Hans speakers keep subject–verb after *daarom*/*dus*; hi speakers put the verb last everywhere [I]. *Dus* is less formal than *gevolglik* [I].
- **Teach and prove:** Sort connectors by word-order class, word-order build, typed fill-blank with the correct verb position. One productive use = a connector with correct word order in a typed paragraph.
- **Sources:** Donaldson 1993, conjunctions and adverbs [I].

### `concession-and-opposition`
- **Form:** *hoewel*/*alhoewel* (verb final), concessive *al* + verb directly after it, *weliswaar* ... *maar*, *ten spyte van*, *ondanks*, *tog*, *aan die ander kant*, *daarenteen* [I].
- **Use:** Granting a point before opposing it; *weliswaar* is written style [I].
- **Pitfalls:** Concessive *al* is confused with *al* (already, all) and its word order missed by all learners [I]. zh-Hans speakers pair *hoewel* with *maar* (虽然…但是) [I]. Spanish and pt-BR speakers want a subjunctive after *hoewel* (*aunque*, *embora*) and look for a mood change [I].
- **Teach and prove:** Choose-the-connector, word-order build, transform two clauses into one concession. One productive use = a correct concession with the right word order in a typed or spoken answer.
- **Sources:** Donaldson 1993, concessive clauses [I].

### `facilitating-a-discussion`
- **Form:** Question words and verbs for inviting and building: *wat*, *hoe*, *hoekom*, *saamstem*, *byvoeg*, *aanvul*, *voortbou*; second-person forms *jy*/*julle*/*u* [I].
- **Use:** Inviting reactions, giving the floor, linking one speaker's idea to another's (`cando.b2.mediation`) [I]. *U* in formal meetings, *julle* in groups [I].
- **Pitfalls:** Separable verbs (*saamstem*, *byvoeg*) are left unsplit by all learners [I]. English speakers overuse *jy* in formal meetings; hi speakers (*āp*) and French speakers (*vous*) map politeness well (positive) [I].
- **Teach and prove:** Scene target (chair a short meeting with Kiri), choose the appropriate invitation for a situation. One productive use = one well-formed invitation or building move in the scene.
- **Sources:** CEFR mediation descriptors via `docs/curriculum/can-do.md` §1 B2 [V-doc]; forms [I].

### `hedging-and-nuance`
- **Form:** *sou* + infinitive, modals *kan*, *mag*, *moet*; adverbs *miskien*, *dalk*, *waarskynlik*, *moontlik*, *blykbaar*, *seker*; particles *maar*, *darem*, *nogal* (`modal-particles`); degree words *effens*, *ietwat*, *taamlik* [I].
- **Use:** Softening claims and requests; sounding measured rather than blunt [I].
- **Pitfalls:** *Seker* means "sure" but also "probably" when it modifies a statement [I]. English speakers say *Ek dink* for everything; French, Spanish and pt-BR speakers overuse the conditional where an adverb is idiomatic [I]. zh-Hans and hi speakers rely on a single hedge (可能, *śāyad*) and miss the particles [I].
- **Teach and prove:** Rewrite a blunt statement more cautiously (typed), choose the hedge by strength, Say-it. One productive use = a correctly placed hedge (adverb or *sou*) in a typed or spoken answer.
- **Sources:** Donaldson 1993, modal verbs and adverbs [I]; particles: map `modal-particles` [V-doc].

### `online-collaboration`
- **Form:** Verbs and nouns for group work: *voorstel*, *terugvoer*, *byvoeg*, *aanvul*, *opdateer*, *dokument*, *taak*, *sperdatum* [I].
- **Use:** Shared documents, chats and comment threads for study or work (`cando.b2.online`) [I].
- **Pitfalls:** English insertions are common online and accepted in informal channels, but the Afrikaans word is taught for formal ones (`english-in-everyday-afrikaans`) [I]. Separable verbs in chat replies lose their particle [I].
- **Teach and prove:** Scene target (reply to a shared-document comment), typed fill-blank. One productive use = a contribution that links to another's point with a correct verb.
- **Sources:** `docs/curriculum/can-do.md` §1 B2 online [V-doc]; forms [I].

### `polite-disagreement`
- **Form:** *saamstem* with double *nie*, *verskil*, softeners *eintlik*, *tog*, *nie heeltemal nie*, *met respek*; *sou* for distance [I].
- **Use:** Disagreeing directly but politely; South African conversation tolerates directness when softened by *darem* or *tog* [I].
- **Pitfalls:** All learners drop the final *nie* in *saamstem* negatives and leave *saam* unseparated [I]. English speakers over-soften; zh-Hans and hi speakers may avoid open disagreement [I].
- **Teach and prove:** Scene target (disagree with Kiri on a topic), choose the politeness level. One productive use = a softened disagreement with correct negation in the scene.
- **Sources:** CEFR interaction descriptors via `docs/curriculum/can-do.md` [V-doc]; forms [I].

### `reformulating`
- **Form:** *met ander woorde*, *dit wil sê* (abbreviated *d.w.s.*), *ek bedoel*, *of liewer*, *inteendeel*, *eintlik* [I].
- **Use:** Clarifying, correcting oneself, restating for a listener [I].
- **Pitfalls:** *Inteendeel* (on the contrary) is used as "instead" by English speakers [I]. Abbreviations *d.w.s.*, *bv.*, *ens.* are unfamiliar to all learners [I].
- **Teach and prove:** Choose the reformulator, Say-it after a misunderstanding prompt. One productive use = a reformulation marker used correctly in a scene.
- **Sources:** Forms and abbreviations [I]; AWS 2017 for abbreviations [I].

### `relaying-detailed-arguments`
- **Form:** Reporting verbs *sê*, *beweer*, *verklaar*, *meen*, *aanvoer*, *benadruk*, *ontken*, *daarop wys*; *dat* + verb-final clause; pronoun shift (`reported-speech`) [I].
- **Use:** Passing on arguments from a complex text, keeping the stance of the source (`cando.b2.mediation`) [I].
- **Pitfalls:** All learners keep main-clause order after *dat* [I]. Spanish, pt-BR and French speakers apply sequence-of-tense backshift that Afrikaans does not need [I]. *Beweer* (claims, with distance) is used as neutral *sê* [I].
- **Teach and prove:** Summarise a short argument (typed), choose the reporting verb by stance. One productive use = a relayed claim with a stance verb and correct *dat* clause.
- **Sources:** Donaldson 1993, indirect speech [I].

### `structuring-an-argument`
- **Form:** *eerstens*, *tweedens*, *laastens*, *ten eerste*, *voorts*, *ten slotte*, *samevattend*; nouns *inleiding*, *slot*, *gevolgtrekking*, *paragraaf* [I]. Fronted ordinals trigger V2 [I].
- **Use:** Essays, presentations and formal discussion [I].
- **Pitfalls:** Missing inversion after fronted *eerstens* etc. (all six native languages) [I].
- **Teach and prove:** Order the parts of an argument, typed fill-blank with inversion. One productive use = a structured paragraph with two markers and correct word order.
- **Sources:** Forms [I]; CEFR descriptors via `docs/curriculum/can-do.md` [V-doc].

### `verb-noun-collocations`
- **Form:** Fixed pairs of formal Afrikaans: *besluit neem*, *aandag skenk*, *rol speel*, *vrae stel*, *beroep doen op*, *verantwoordelikheid aanvaar*, *toespraak lewer*, *maatreëls tref* [I].
- **Use:** Formal writing and reports; collocations are taught as units [I].
- **Pitfalls:** English speakers calque "make a decision" with *maak* [I]. French (*prendre*), Spanish and pt-BR (*tomar*) speakers have a matching verb for *neem* (positive) [I]. zh-Hans and hi speakers pick a general verb (*doen*, *maak*) [I].
- **Teach and prove:** Choose-the-verb, typed fill-blank, match noun to verb. One productive use = a correct collocation in a typed sentence.
- **Sources:** Forms [I]; check each pair in WAT (https://www.wat.co.za) [I].

### `professional-writing-register`
- **Form:** Letter openings *Geagte* + title, closings *Die uwe*, *Vriendelike groete*; *u* (lowercase; capital *U* is for God) [I]; minutes vocabulary *notule*, *sakelys*, *voorsitter*, *verskonings*, *besluit* [I].
- **Use:** Reports, minutes and work emails; email is less formal than letters [I].
- **Pitfalls:** *Liewe* is for personal letters, not business [I]. English speakers write *U* with a capital as a courtesy [I]. French and pt-BR speakers produce over-long formulaic closings [I].
- **Teach and prove:** Choose the opening and closing for a situation, write a short work email (typed, rubric-checked). One productive use = a work email with correct opening, *u* and closing.
- **Sources:** Forms and capitalisation [I]; check against AWS 2017 [I].

### `colloquial-afrikaans`
- **Form:** *lekker*, *jol*, *kuier*, *ja-nee*, *nou-nou*, *net-nou*, plus particles *sommer*, *mos* [V-doc for the map list; meanings I]. Youth and slang scope (added 2026-12-09 after review B): informal address words, intensifiers and clipped forms heard in youth media, as labels and single forms only, recognised; items chosen from verified sources (WAT, published slang lists) with reviewer sign-off [I]. Kaaps is a variety, not slang, and is not listed here (`kaaps-in-depth`).
- **Use:** Informal conversation; *kuier* (social visiting) and *lekker* are core everyday words; *jol* (party, have fun) is informal [I]. *Nou-nou* and *net-nou* refer to the near future or recent past, and the reading varies by speaker and region [I].
- **Pitfalls:** All learners take *nou-nou* as "right now" [I]. Learners overuse *lekker* in formal writing [I]. English speakers from South Africa know *lekker* and *now-now* (positive, with the time caution) [I].
- **Teach and prove:** Listening match from clips, choose formal versus colloquial, Say-it in a casual scene. One productive use = a colloquial word used in a fitting informal scene.
- **Sources:** Map list, `docs/curriculum/af.md` B2 [V-doc]; meanings and regional variation [I], check WAT.

### `south-african-english-contact`
- **Form:** Shared words such as *braai*, *bakkie*, *veld*, *lekker*, and South African English calques *now-now*, *just now* [I]. Switching to English inside an Afrikaans sentence is common in informal speech [I].
- **Use:** Understanding mixed speech and knowing when switching is fine (informal) versus not (formal writing, broadcast standard) [I].
- **Pitfalls:** South African English *just now* means later, not immediately [I]. Learners treat all switching as an error or all as acceptable; the norm depends on register and community [I].
- **Teach and prove:** Listening items with mixed speech, register sorting. Recognition mainly; one productive use = choosing the Afrikaans word for a formal context in a choose-the-form item.
- **Sources:** Usage [I]; map policy on English insertions, `docs/curriculum/af.md` [V-doc].

### `past-counterfactuals`
- **Form:** Condition *as* + participle + *het* (verb final); main clause *sou* + participle + *het*; *kon* + participle + *het* (could have), *moes* + participle + *het* (should have); regret with *wens* [I].
- **Use:** Unreal past conditions, missed chances, regrets and reproaches [I]. *As* + *het* alone can be a real past condition; context decides [I].
- **Pitfalls:** English speakers add a second auxiliary ("would have had") or put *sou* in the *as* clause; both occur in speech but the standard pattern is taught *(judgement)*. Spanish, pt-BR and French speakers look for a pluperfect subjunctive or a separate pluperfect [I]. zh-Hans speakers (要是…就) and hi speakers (*agar* ... *to*, *-tā*) lack the auxiliary cluster and drop *het* [I].
- **Teach and prove:** Transform a real past into an unreal one (typed), choose *kon*/*moes*/*sou*, Say-it a regret. One productive use = a correct *sou*/*kon*/*moes* + participle + *het* cluster in clause-final order.
- **Sources:** Conditional with *sou* + infinitive: [V, secondary: WP "Afrikaans grammar", read 2026-12-09]; past counterfactual clusters: Donaldson 1993 [I].

### `future-perfect-sal-het`
- **Form:** *sal* + participle + *het*; with *al* for a confident guess about the past [I].
- **Use:** "Will have done" by a time, and an inference about the past; mostly careful speech and writing; everyday speech often uses the perfect with a time phrase [I].
- **Pitfalls:** All learners put *het* before the participle or use *gaan* instead of *sal* (*gaan* + *het* is not the standard pattern) [I]. Spanish, pt-BR and French speakers know the conjectural future perfect (*habrá*, *terá*, *aura*), a direct bridge (positive) [I].
- **Teach and prove:** Choose-the-form, typed fill-blank of the cluster, meaning match (future versus guess). One productive use = a correct *sal* ... participle + *het* in a typed answer.
- **Sources:** Future with *sal* + infinitive: [V, secondary: WP "Afrikaans grammar", read 2026-12-09] (the page does not treat *sal* ... *het*); Donaldson 1993 [I].

## C1

### `literary-style-features`
- **Form:** Inversion and unusual word order for rhythm; old preterites (*wis*, *werd*, *dog*/*dag*); strong participles (*verlore*, *gebroke*); diminutives for tenderness or irony; dialect forms in dialogue; *dié* (stressed demonstrative) [I; preterites V, secondary: WP "Afrikaans grammar"].
- **Use:** Poetry, songs, literary prose; recognising when a form is chosen for effect rather than error [I].
- **Pitfalls:** Learners copy literary forms into their own neutral writing [I]. French, Spanish and pt-BR speakers expect a literary simple past throughout narrative [I].
- **Teach and prove:** Recognition only: identify the stylistic device in a quoted text and its neutral equivalent.
- **Sources:** Old preterites: [V, secondary: WP "Afrikaans grammar", read 2026-12-09]; Donaldson 1993 [I].

### `official-formulas`
- **Form:** *ingevolge*, *kragtens*, *behoudens*, *betreffende*, *insake*, *met ingang van*, *ondergetekende*, *onderskeidelik*; pronominal adverbs *hiermee*, *hierby*, *daarvan*, *waarvan* [I].
- **Use:** Notices, contracts, official letters [I].
- **Pitfalls:** Pronominal adverbs are split (*daar* ... *van*) in formal writing, which confuses all learners [I]. English speakers use *in terme van* (calque) for *ingevolge* [I].
- **Teach and prove:** Reading match, choose the formula, typed fill-blank in a template letter. One productive use = a correct formula in a typed official letter.
- **Sources:** Donaldson 1993, pronominal adverbs [I]; forms [I].

### `ellipsis-in-speech`
- **Form:** Dropped subject pronouns (especially *ek* before *weet*, *dink*), contractions *dis* (*dit is*), *'s* (*is*), *daai* (*daardie*), and in fast or casual speech a reduced or dropped negation element [I].
- **Use:** Understanding fast conversation; learners need not produce these [I].
- **Pitfalls:** Learners fail to hear the dropped elements and misparse negation [I]. hi, zh-Hans, Spanish and pt-BR speakers drop subjects in their own languages and may over-drop in writing [I].
- **Teach and prove:** Recognition only: listening items, restore the full form (typed).
- **Sources:** Usage [I]; the claim that the second *nie* drops in fast speech needs verification against a spoken corpus (map description) [I].

### `academic-lexicon`
- **Form:** University and specialist vocabulary, band 6 (lemmas 5,001–8,000), the C1 owned band [V-doc: frequency/af.md]: *navorsing*, *ondersoek*, *bevinding*, *gevolgtrekking*, *hipotese*, *verhandeling*, *proefskrif*, *bronnelys*; Latinate loans in *-sie* (*situasie*, *organisasie*) and *-iteit* [I].
- **Use:** Academic reading and writing [I].
- **Pitfalls:** Spelling of *-sie* where English and French have *-tion* and Dutch *-tie* [I]. French, Spanish and pt-BR speakers (positive cognates) over-borrow Latinate words where a Germanic word is preferred [I].
- **Teach and prove:** Flashcards, word building, typed fill-blank. One productive use = the word typed correctly in context.
- **Sources:** `docs/curriculum/af.md` §3 [V-doc]; forms [I].

### `proverbs-and-references`
- **Form:** *spreekwoorde*, *idiome*, *gesegdes*; references to songs, books and history, for example *Die Stem* (by C. J. Langenhoven) [V-doc]. Band about 5,001–8,000 [V-doc].
- **Use:** Understanding proverbs and allusions in speech, columns and comedy [I].
- **Pitfalls:** Literal translation into the learner's language (all six); proverbs must be taught as units with meaning and register, never paraphrased into new Afrikaans sentences [I].
- **Teach and prove:** Recognition mainly: match the proverb (quoted from a cited collection) to its meaning. Production only for proverbs from a verified source.
- **Sources:** Langenhoven and *Die Stem*: `docs/content-sources/by-language/germanic-nordic.md` §8 [V-doc]; proverbs to be quoted only from a cited collection [I].

### `synonym-precision`
- **Form:** Near-synonym sets differing in register: *sterf* / *doodgaan* / *oorlede* / *vrek* (animals, rude for people); *eet* / *vreet*; *kry* / *ontvang*; *koop* / *aankoop* [I].
- **Use:** Choosing the word that fits register and subject [I].
- **Pitfalls:** *Vrek* and *vreet* used for people sound rude (all learners) [I]. German- and Dutch-aware learners assume identical register [I].
- **Teach and prove:** Choose-the-word by context, register sorting. One productive use = the right synonym in a typed answer.
- **Sources:** Forms and register [I], check WAT (https://www.wat.co.za).

### `regional-lexis`
- **Form:** Words typical of Kaaps, the Northern Cape and Namibia, recognised; for example *laaitie* ('child, youngster'; also general South African colloquial usage) [I, verify in the Kaaps Woordeboek; the map cites only an IOL URL slug containing the word]. Further items to come only from the Kaaps Woordeboek and verified sources [I].
- **Use:** Understanding regional and community speech, songs and media [I].
- **Pitfalls:** Learners treat regional words as errors or slang; Okiri treats them as valid (map variety policy) [V-doc].
- **Teach and prove:** Recognition only: listening and reading match. Kaaps items need Kaaps-speaking reviewer sign-off (brief §6) [V-doc].
- **Sources:** Kaaps Woordeboek (2026) [V, secondary, via map §7]; `docs/languages/af.md` §6 [V-doc].

### `expressive-intonation`
- **Form:** Pitch range and contour for surprise, irony, impatience and warmth; interjections *sjoe*, *ag*, *eina*, *jis* [I].
- **Use:** Conveying attitude in speech; understanding it in film and conversation [I].
- **Pitfalls:** zh-Hans speakers carry lexical tone onto words; French speakers carry phrase-final rises; hi speakers carry Hindi contours [I]. English speakers mostly transfer well (positive) [I].
- **Teach and prove:** Listen-and-choose the attitude, Say-it; feedback only, not scored (map §4).
- **Sources:** Donaldson 1993 [I]; scoring policy `docs/curriculum/af.md` §4 [V-doc].

### `regional-phonology-recognition`
- **Form:** Sound features of Kaaps, Swartland, Northern Cape and Namibian speech, including a uvular *r* in parts of the former Cape Province [V, secondary: WP "Afrikaans phonology", as cited in `docs/curriculum/phonology/af.md`], localised to the Swartland and Malmesbury [I]; other vowel and intonation features to be documented in the phonology file [I].
- **Use:** Understanding speakers from different regions and communities [I].
- **Pitfalls:** Learners mistake regional features for errors; graded as accepted, never wrong (map §4) [V-doc].
- **Teach and prove:** Recognition only: listening items with regional recordings.
- **Sources:** `docs/curriculum/af.md` header and §4 [V-doc]; features [I], to be checked in `docs/curriculum/phonology/af.md`.

### `debate-and-persuasion`
- **Form:** *inteendeel*, *weerlê*, *teenargument*, *bewys*, *oortuig*; rhetorical questions; connectors from `argument-connectors` [I].
- **Use:** Persuading, rebutting and holding the floor in debate [I].
- **Pitfalls:** Word-order errors return under pressure (all learners) [I]. zh-Hans and hi speakers avoid direct contradiction (*inteendeel*) [I]; French speakers build long nominal arguments that read as formal [I].
- **Teach and prove:** Scene target (debate with Kiri), rubric-checked. One productive use = a rebuttal move with correct word order in the scene.
- **Sources:** CEFR descriptors via `docs/curriculum/can-do.md` C1 [V-doc]; forms [I].

### `explaining-cultural-references`
- **Form:** Culture vocabulary: *braai*, *potjiekos*, *boerewors*, *koeksister*, *sokkie*, *kunstefees* [I].
- **Use:** Explaining customs and references to outsiders (`cando.c1.mediation`) [I].
- **Pitfalls:** Learners explain from stereotypes; content shows all communities (brief §6) [V-doc].
- **Teach and prove:** Scene target (explain a custom to a visitor). One productive use = a correct explanation in the scene.
- **Sources:** `docs/languages/af.md` §6 [V-doc]; forms [I].

### `idiomatic-fluency`
- **Form:** Idioms (`idioms`) and colloquial words (`colloquial-afrikaans`) in use [V-doc].
- **Use:** Using idioms naturally in the right register [I].
- **Pitfalls:** Overuse and wrong register (all learners); calqued idioms from English [I].
- **Teach and prove:** Choose the idiom for a context, Say-it in a scene. One productive use = an idiom used appropriately in a scene.
- **Sources:** Map entries `idioms`, `colloquial-afrikaans` [V-doc].

### `irony-and-understatement`
- **Form:** Understatement with negation (*nie sleg nie*), particles *nogal*, *darem*, *mos*; *kwansuis* for ironic distance [I].
- **Use:** Recognising and using irony in conversation and online [I].
- **Pitfalls:** Literal readings (all learners); hi and zh-Hans speakers may read understatement as weak praise [I].
- **Teach and prove:** Recognition: choose the intended meaning; production: one understated reply in a scene.
- **Sources:** Forms [I].

### `steering-a-discussion`
- **Form:** Open questions with *hoe*, *hoekom*, *wat as*; summarising nouns *samevatting*; verbs *saamvat*, *terugkom op* [I].
- **Use:** Guiding a group with questions and summaries [I].
- **Pitfalls:** Separable verbs left unsplit (all) [I].
- **Teach and prove:** Scene target (lead a group discussion). One productive use = a summary or redirect in the scene.
- **Sources:** CEFR via `docs/curriculum/can-do.md` [V-doc]; forms [I].

### `storytelling-and-anecdote`
- **Form:** Narrative perfect with *het*; historic present; *toe* as "then" (V2 inversion after it) versus *toe* as "when" (subordinator, verb final); *skielik*, *eers* [I].
- **Use:** Telling a story with timing and effect [I].
- **Pitfalls:** The two *toe*s confuse all learners [I]. French, Spanish and pt-BR speakers look for an imperfect/perfective contrast that Afrikaans expresses with *het* + adverbs [I].
- **Teach and prove:** Word-order build with *toe*, tell an anecdote (Say-it). One productive use = both *toe* patterns correct in one told story.
- **Sources:** Donaldson 1993 [I].

### `synthesis-of-sources`
- **Form:** *volgens*, *daarenteen*, *terwyl*, *albei*, *ooreenstem*, *teenstrydig* [I].
- **Use:** Combining information from several sources (`cando.c1.writing`) [I].
- **Pitfalls:** *Terwyl* as "while/whereas" sends the verb to the end (all learners keep order) [I].
- **Teach and prove:** Typed synthesis of two short texts, rubric-checked. One productive use = a comparison sentence citing two sources with correct order.
- **Sources:** Forms [I].

### `wordplay-and-humour`
- **Form:** Puns on compounds and homophones (*ei*/*y* sound the same), diminutives, register clashes [I; *ei*/*y*: map §4 V-doc].
- **Use:** Understanding Afrikaans comedy and cabaret [I].
- **Pitfalls:** Humour that relies on community stereotypes must be handled with care (brief §6) [V-doc].
- **Teach and prove:** Recognition only: explain why a quoted pun works.
- **Sources:** `docs/curriculum/af.md` §4 [V-doc]; humour [I].

### `written-cohesion`
- **Form:** Reference words *hierdie*, *daardie*, *dié*, *eersgenoemde*, *laasgenoemde*; pronominal adverbs *daarvan*, *waarvan*; connectors [I].
- **Use:** Making long texts read smoothly [I].
- **Pitfalls:** *Waarvan*/*daarvan* split in formal writing confuses all learners [I].
- **Teach and prove:** Reorder paragraphs, fill-blank with reference words. One productive use = a cohesive paragraph with two reference devices.
- **Sources:** Donaldson 1993 [I].

### `register-switching`
- **Form:** *jy*/*u*, titles, vocabulary choice, English insertions, particles [I].
- **Use:** Moving between formal, neutral and colloquial in one exchange [I].
- **Pitfalls:** English speakers stay too informal; hi, French and pt-BR speakers stay too formal [I].
- **Teach and prove:** Scene target with a register change. One productive use = an appropriate switch in a scene.
- **Sources:** Forms [I].

### `online-tone-and-register`
- **Form:** Informal online writing: lowercase, dropped diacritics, English switching, emoji; *jy* as default [I].
- **Use:** Adapting tone in comments, chats and posts [I].
- **Pitfalls:** Formal letter style in chats, or chat style in formal emails (all) [I].
- **Teach and prove:** Rewrite a message for another channel. One productive use = an appropriately toned reply.
- **Sources:** Usage [I].

### `strong-language-awareness`
- **Form:** Categories: mild exclamations (*vervlaks*), strong swearing (*bliksem*), and racist slurs from South Africa's history; the slurs are not listed in these notes [I].
- **Use:** Recognition only: understanding how strong a word is, never producing it; never in exercises or by Kiri [V-doc].
- **Pitfalls:** Learners underestimate the weight of slurs; English cognate swear words feel weaker to non-native ears [I].
- **Teach and prove:** Recognition only: rate strength in context.
- **Sources:** Policy: `docs/curriculum/af.md` C1 placement and `docs/languages/af.md` §6 [V-doc]; forms [I].

### `literary-and-journalistic-register`
- **Form:** Genres *hoofartikel*, *rubriek*, *berig*, *resensie*; literary *prosa*, *digkuns*; features: nominal style, passive, hearsay adverbs [I].
- **Use:** Reading literature and journalism with awareness of register [I].
- **Pitfalls:** Copying literary register into neutral writing (all) [I]. French, Spanish and pt-BR speakers expect a literary simple past and long periodic sentences [I]; English speakers miss the hearsay adverbs that mark reported claims in news [I].
- **Teach and prove:** Classify a quoted text by genre and register. One productive use = identifying the register features of a text.
- **Sources:** Forms [I].

### `kaaps-in-depth`
- **Form:** Kaaps as a variety: its vocabulary, its own spellings in writing (for example *woriboek* in a 2026 press headline [V-doc via map §7]), English mixing as a norm, a literature, hip-hop and theatre tradition, and its first dictionary (2026) [V, secondary via map].
- **Use:** Following Kaaps songs, theatre and speech; recognition, never correction [V-doc].
- **Pitfalls:** Treating Kaaps as "bad Afrikaans" or comedy (all learners, and standard-speaker attitudes) [V-doc].
- **Teach and prove:** Recognition only: listening and reading items, with a Kaaps-speaking reviewer's sign-off.
- **Sources:** Kaaps Woordeboek and UWC/IOL reports [V, secondary, cited in `docs/curriculum/af.md` §7]; policy `docs/languages/af.md` §6 [V-doc]; poets and artists to name only after verification [I].

### `reading-dutch-with-afrikaans`
- **Form:** Correspondences: Dutch *ij* ↔ Afrikaans *y*; Dutch *-cht* ↔ Afrikaans *-g* (*nacht*/*nag*); Dutch *sch-* ↔ *sk-*/*s*; Dutch *-tie* ↔ *-sie*; Dutch person endings, *de*/*het*, simple past and *zijn*/*hebben* where Afrikaans has none or one form [I].
- **Use:** Reading written Dutch with Afrikaans as a base [I].
- **Pitfalls:** False friends and missing double negation in Dutch; Afrikaans speakers over-trust similarity [I].
- **Teach and prove:** Recognition only: match Dutch forms to Afrikaans equivalents.
- **Sources:** Donaldson 1993 [I]; Dutch notes `docs/launch-languages.md` §3.4 [V-doc].

## C2

### `early-afrikaans-texts`
- **Form:** Older Afrikaans and Dutch-influenced spellings (pre-1930s texts on Project Gutenberg) [V-doc]; Arabic Afrikaans, written in Cape Town madrasas from the 1830s, earliest dated text *Hidyat al-Islam* (1845), and Abu Bakr Effendi's 1869 work [V].
- **Use:** Reading historical texts with support; knowing the history of the written language [I].
- **Pitfalls:** Learners read old spellings as errors or as Dutch [I].
- **Teach and prove:** Recognition only: modernise a quoted old spelling; history items.
- **Sources:** Wikipedia, "Arabic Afrikaans", https://en.wikipedia.org/wiki/Arabic_Afrikaans, read 2026-12-09 [V]; `docs/content-sources/by-language/germanic-nordic.md` §8 [V-doc]; Ponelis 1993 [I].

### `stylistic-choice`
- **Form:** Active versus passive, fronting, nominal versus verbal style, diminutive versus base, *want* versus *omdat* in writing [I].
- **Use:** Choosing forms for emphasis and style [I].
- **Pitfalls:** Over-nominal style or uniform word order (all) [I].
- **Teach and prove:** Rewrite a text for a different effect, rubric-checked. One productive use = a justified stylistic rewrite.
- **Sources:** Donaldson 1993 [I].

### `connotation-and-nuance`
- **Form:** Near-synonyms with different connotations; terms for population groups carry apartheid history and are handled with reviewers [I].
- **Use:** Choosing words with awareness of their associations [I].
- **Pitfalls:** English false friend *slim* (Afrikaans: clever) [I]; learners use historically loaded terms neutrally [I].
- **Teach and prove:** Rank or choose by connotation. One productive use = a justified choice in a typed answer.
- **Sources:** Forms [I]; sensitivity `docs/languages/af.md` §6 [V-doc].

### `rare-and-literary-lexicon`
- **Form:** Literary, archaic and specialist words, bands 7–8 (lemmas 8,001–12,000 and beyond) [V-doc: frequency/af.md]: *derhalwe*, *geensins*, *voorwaar* [I].
- **Use:** Recognition in literature and formal texts [I].
- **Pitfalls:** Using archaic words in neutral writing (all) [I].
- **Teach and prove:** Recognition mainly; match to modern equivalent.
- **Sources:** `docs/curriculum/af.md` §3 [V-doc]; forms [I].

### `prosody-for-precision`
- **Form:** Accent placement, pauses and pitch to separate fine meanings, building on `contrastive-focus-accent` [I].
- **Use:** Making subtle distinctions clear in speech [I].
- **Pitfalls:** Native prosody transfer persists (all six) [I].
- **Teach and prove:** Say-it pairs differing in focus; feedback only (map §4).
- **Sources:** `docs/curriculum/af.md` §4 [V-doc]; [I].

### `regional-accents`
- **Form:** Regional and community varieties at natural speed [I].
- **Use:** Following any speaker [I].
- **Pitfalls:** Treating accents as errors [V-doc].
- **Teach and prove:** Recognition only: listening items.
- **Sources:** `docs/curriculum/af.md` header [V-doc]; [I].

### `allusion-and-wordplay`
- **Form:** Allusions to songs, literature (for example *Die Stem*) and history [V-doc].
- **Use:** Understanding layered meaning [I].
- **Pitfalls:** Missing the reference entirely (all) [I].
- **Teach and prove:** Recognition only: identify the source of a quoted allusion.
- **Sources:** `docs/content-sources/by-language/germanic-nordic.md` §8 [V-doc]; [I].

### `building-consensus`
- **Form:** *saamstem*, *ooreenkoms*, *kompromie*, *gemeenskaplike grond* [I].
- **Use:** Guiding a discussion to agreement [I].
- **Pitfalls:** Separable verbs and double *nie* under pressure (all) [I].
- **Teach and prove:** Scene target. One productive use = a consensus move in the scene.
- **Sources:** CEFR via `docs/curriculum/can-do.md` [V-doc]; [I].

### `explaining-how-a-text-works`
- **Form:** *toon*, *register*, *ironie*, *standpunt*, *skeefheid* [I].
- **Use:** Explaining slant and irony in a text [I].
- **Pitfalls:** Summarising instead of analysing (all) [I].
- **Teach and prove:** Typed analysis, rubric-checked. One productive use = a correct analysis.
- **Sources:** [I]; CEFR via `docs/curriculum/can-do.md` [V-doc].

### `fine-modification`
- **Form:** Degree words *taamlik*, *redelik*, *effens*, *ietwat*, *enigsins*, *heeltemal*, *glad nie* [I].
- **Use:** Precise qualification [I].
- **Pitfalls:** *Glad* (smooth) versus *glad nie* (not at all) [I].
- **Teach and prove:** Order by strength, typed fill-blank. One productive use = an accurate qualifier.
- **Sources:** [I].

### `genre-conventions`
- **Form:** Genres *toespraak*, *resensie*, *huldeblyk*, *rubriek*; address formulas such as *Dames en here* [I].
- **Use:** Writing and speaking in a genre's conventions [I].
- **Pitfalls:** Importing native-language genre habits (all) [I].
- **Teach and prove:** Write in a genre, rubric-checked. One productive use = a genre-conforming text.
- **Sources:** [I].

### `managing-online-friction`
- **Form:** De-escalating moves, apology and clarification forms (*jammer*, *verskoning*, *misverstand*) [I].
- **Use:** Handling heated reactions online [I].
- **Pitfalls:** Over-formal or curt replies (all) [I].
- **Teach and prove:** Scene target with a hostile comment. One productive use = a tactful reply.
- **Sources:** [I].

### `self-repair-and-restructuring`
- **Form:** Restart markers *of liewer*, *ek bedoel*; restructuring to avoid a difficult form [I].
- **Use:** Smooth recovery in speech [I].
- **Pitfalls:** Visible hesitation, switching to English (all) [I].
- **Teach and prove:** Say-it with an imposed constraint. One productive use = a smooth restructure.
- **Sources:** [I].

### `social-meaning-of-variation`
- **Form:** Concepts: *variëteit*, *standaard*, *aksent*, *kodewisseling* [I].
- **Use:** Discussing what variety and switching signal, with care and balance [V-doc].
- **Pitfalls:** Stereotyping speakers or communities (all) [V-doc].
- **Teach and prove:** Discussion scene with balanced sources; rubric-checked.
- **Sources:** `docs/languages/af.md` §6 [V-doc]; [I].

### `institutional-and-diplomatic-register`
- **Form:** *Agbare*, *Sy Edele*, ceremonial formulas, parliamentary terms [I].
- **Use:** Institutions, ceremonies, diplomacy [I].
- **Pitfalls:** Wrong title for an office (all) [I].
- **Teach and prove:** Choose the title, write a formal address. One productive use = a correct formal address.
- **Sources:** [I].

### `cross-cultural-mediation`
- **Form:** Mediation moves between language communities; history of Afrikaans (contact with Khoekhoe, Malay and Portuguese creole, Bantu languages) [V-doc].
- **Use:** Mediating between South Africa's communities with balance [V-doc].
- **Pitfalls:** One-sided history (all) [V-doc].
- **Teach and prove:** Scene target with mediation. One productive use = a balanced mediation.
- **Sources:** `docs/languages/af.md` §6 [V-doc]; [I].
