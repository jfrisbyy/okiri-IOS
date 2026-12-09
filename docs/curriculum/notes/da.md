# Danish (da): grammar and usage notes

```gate
language: da
concepts: 220
written_by: workflow notes agents, 2026-12-09
```

This file holds one grammar and usage entry per concept of the Danish map
(`docs/curriculum/da.md`), in map order and grouped by level, in the format of
`docs/languages/STANDARD.md` §2.2: Form, Use, Pitfalls (with the native languages en, es, zh-Hans,
hi, pt-BR and fr in mind), Teach and prove, and Sources. It was written by AI notes agents on
9 December 2026. Abbreviations follow the map's §7: DCG = Lundskær-Nielsen & Holmes, *Danish: A
Comprehensive Grammar* (Routledge); GDS = Hansen & Heltoft, *Grammatik over det Danske Sprog*
(2011); PHON = Grønnum, *Fonetik og fonologi*, and Basbøll, *The Phonology of Danish* (2005);
RO = *Retskrivningsordbogen*, 5th ed. (November 2024), current update 5.1 (16 December 2025) [V, https://ordregister.dk, read 2026-12-09]; DSN = Dansk Sprognævn; DU = Danskuddannelse and
Prøve i Dansk 3 / Studieprøven. Every factual claim carries an evidence tag: [V] verified on
2026-12-09 against the URL named (https://lex.dk/komma and
https://lex.dk/retskrivningsreformen_i_1948 were read that day), [V-doc] taken from the Okiri
document named, [V-att] attested in a named corpus, [I] the authors' knowledge, unverified and to
be checked. Target-language material is limited to labels, morphemes, function words and single
forms; there are no invented example sentences. No native speaker has checked this file.

**Review resolution, 2026-12-09.** The entries were corrected after two independent AI reviews
(`docs/curriculum/reviews/da.md`): four entries moved from B1 to A2 with the map
(`relative-clauses-som-der`, `object-shift`, `adjective-irregularities`, `da-vs-naar`), two were
added (`consonant-clusters`, `verb-and-adjective-prepositions`), and phrase-length Danish was
reduced to frame labels with open slots (written *a* + *b* + slot) or described in English.

## A1

### `noun-gender-en-et`
- **Form:** Two genders, shown by the indefinite article: common gender (*fælleskøn*) *en*, neuter (*intetkøn*) *et*. Roughly three nouns in four are common gender [I]. Weak cues only: nouns in *-hed*, *-ing*, *-ion*, *-dom* and agent nouns in *-er* are common (*en frihed*, *en station*, *en lærer*); nouns in *-um* and *-eri* are mostly neuter (*et museum*, *et bageri*) [I]. Living beings are mostly common, with frequent exceptions such as *et barn*, *et menneske*, *et dyr* [I].
- **Use:** Gender decides the article, the definite ending (`definite-suffix`), adjective agreement (`adjective-agreement-indefinite`), the possessive form (*min*/*mit*) and the pronoun *den* or *det* for a thing. It is learnt with every noun, not deduced.
- **Pitfalls:** Speakers of es, pt-BR, fr and hi expect their masculine/feminine to map onto en/et (it does not; neuter is new to them and biological sex does not decide gender). zh-Hans speakers drop articles altogether. en speakers learn the bare noun and then guess, usually defaulting to *en* (which is right three times in four, so errors cluster on neuter nouns).
- **Teach and prove:** Every noun is presented with its article (card front *et hus*, never *hus*). Items: choose-the-article, typed fill-blank of *en*/*et*, sort-by-gender. One productive use = a correct article typed or said with a noun in a fill-blank, translate or Say-it item.
- **Sources:** DCG, chapter on nouns: gender [I]; GDS, nominal morphology [I]; proportion of common-gender nouns [I]; scope from the map [V-doc: docs/curriculum/da.md, A1 table].

### `definite-suffix`
- **Form:** The definite article is a suffix: common *-en* (*-n* after unstressed *-e*: *en kone*, *konen*), neuter *-et* (*-t* after *-e*: *et æble*, *æblet*), plural *-ne* after a plural in *-er* or *-e* (*bilerne*, *husene*) and *-ene* after an unchanged plural (*år*, *årene*) [I]. A final single consonant after a short stressed vowel doubles before the suffix (*en kat*, *katten*; *en bus*, *bussen*). Nouns in unstressed *-el*, *-er* often lose the *e* (*en onkel*, *onklen*) [I].
- **Use:** The suffix marks something known, unique or already mentioned, much as English *the*. With an adjective in front, a separate article *den*/*det*/*de* replaces the suffix (`adjective-definite-form`, A2); after a possessive or genitive there is no suffix (`possessives`).
- **Pitfalls:** en, es, pt-BR and fr speakers put a separate word in front (*den bil*), which in Danish means "that car" with stress (`demonstratives-spoken`). zh-Hans and hi speakers, with no article system, leave definiteness unmarked. All learners forget the consonant doubling in writing; learners who know Norwegian or Swedish add the suffix after an adjective as well.
- **Teach and prove:** Pair tables (indefinite, definite singular, definite plural) per noun. Items: transform indefinite to definite, typed fill-blank, choose-the-form with a picture showing first versus second mention. One productive use = a correct definite form, spelling included, typed or said in context.
- **Sources:** DCG, chapter on nouns: definiteness [I]; GDS, the definite article [I]; consonant doubling, RO spelling rules [I].

### `plural-patterns`
- **Form:** Three main indefinite plural types: *-er* (*en bil*, *biler*; *-r* after *-e*: *en pige*, *piger*), *-e* (*en hund*, *hunde*; *et hus*, *huse*) and no ending (*et år*, *år*; *en sko*, *sko*; *en fisk*, *fisk*). Many one-syllable neuter nouns take no ending [I]. Frequent irregulars with a vowel change: *mand*/*mænd*, *barn*/*børn*, *bog*/*bøger*, *hånd*/*hænder*, *fod*/*fødder*, *tand*/*tænder*, *nat*/*nætter*, *bror*/*brødre*, *datter*/*døtre*; and *øje*/*øjne* [I]. Some English loans take *-s* [I].
- **Use:** The plural is learnt with each noun alongside gender; the definite plural adds *-ne* or *-ene* (`definite-suffix`). Numerals above one take the ordinary plural.
- **Pitfalls:** en, es, pt-BR and fr speakers over-apply one regular ending (usually *-er*) to zero-plural nouns. zh-Hans speakers omit plural marking (Mandarin has no obligatory plural); hi speakers mark plural but cannot predict the type. Everyone regularises *mand* and *barn*.
- **Teach and prove:** A four-slot table per noun (singular and plural, indefinite and definite); the vowel-change set as its own deck. Items: transform singular to plural, typed fill-blank with picture counts, choose-the-form. One productive use = a correct indefinite or definite plural typed or said.
- **Sources:** DCG, chapter on nouns: plural formation [I]; RO for individual plural forms (not looked up today) [I].

### `personal-pronouns`
- **Form:** Subject forms *jeg*, *du*, *han*, *hun*, *den*, *det*, *vi*, *I*, *de* (formal *De*); object forms *mig*, *dig*, *ham*, *hende*, *den*, *det*, *os*, *jer*, *dem* (formal *Dem*). *Den* refers to a common-gender thing, *det* to a neuter thing. Plural "you" is written with a capital *I*, distinct from the preposition *i*.
- **Use:** Subject pronouns are obligatory, since the verb has no person ending (`present-tense-one-form`). The object form follows verbs and prepositions and is used alone and after *end* and *som* in speech (*mig* as a one-word answer) [I]. *De* and *dem* are often confused in natives' writing [I]; content must not model it.
- **Pitfalls:** es and pt-BR speakers drop the subject (their verb endings carry person); hi speakers may too. en speakers use *det* for every "it" and fr, es and pt-BR speakers use *han*/*hun* for things by their own gender. zh-Hans speakers, whose spoken *tā* does not distinguish he and she, mix *han* and *hun*. Everyone writes lower-case *i* for plural you.
- **Teach and prove:** Two-column table; *den*/*det* taught with nouns of known gender. Items: choose-the-form, typed fill-blank (subject or object slot), transform a noun phrase into a pronoun. One productive use = a correct subject or object pronoun, case and gender right, in a typed or spoken item.
- **Sources:** DCG, chapter on pronouns: personal pronouns [I]; *de*/*dem* confusion as a native error [I]; capital *I* noted in the readiness brief [V-doc: docs/languages/da.md §2.3].

### `present-tense-one-form`
- **Form:** The present adds *-r* to the infinitive: *spise*, *spiser*; *bo*, *bor*; *gå*, *går*; *se*, *ser*. The same form serves every person. Exceptions without the plain *-r* pattern: *er* (*være*), *gør* (*gøre*), *ved* (*vide*), the modals *kan*, *vil*, *skal*, *må*, *tør*, *bør*, and the s-verbs (*synes*, `s-verbs`) [I].
- **Use:** One present for habitual, general and ongoing meanings, and very often for the future with a time word (`future-expressions`). Ongoing action can be stressed with a periphrasis (`progressive-periphrases`, A2), never with *er* plus a verb.
- **Pitfalls:** en speakers build a progressive from *er* plus the verb. hi speakers may do the same by transfer from *rahā hai* / *tā hai* with *hai* [I]. zh-Hans speakers leave the infinitive without *-r*. es, pt-BR and fr speakers have a positive transfer (one tense) but sometimes look for person endings that do not exist. Everyone adds *-r* to the modals. In writing, learners and natives confuse the present *-er* and the infinitive *-e*, which sound alike in speech (`schwa-and-reduced-endings`) [I].
- **Teach and prove:** Present as one rule plus the short exception list. Items: typed fill-blank, transform infinitive to present, choose-the-form against a progressive distractor, choose *-e* or *-er* after a given word. One productive use = a correct present form (including the exceptions) typed or said.
- **Sources:** DCG, chapter on verbs: present tense [I]; contrast notes [V-doc: docs/curriculum/da.md §5].

### `infinitive-with-at`
- **Form:** Infinitives end in unstressed *-e* (*spise*, *arbejde*); verbs whose stem ends in a stressed vowel have no *-e* (*bo*, *gå*, *se*, *få*, *dø*). The infinitive marker is *at*. It is left out after the modals (`modal-verbs`), after *lade* and, in many constructions, after perception verbs such as *se* and *høre* [I]. In speech *at* and *og* are both commonly pronounced like a short unstressed *å* sound [I].
- **Use:** *at* plus infinitive follows most verbs, adjectives and nouns that take a verbal complement (expanded at B1, `infinitive-clauses-and-purpose`). The same spelling *at* is also the conjunction "that" (`subordinate-clause-order`).
- **Pitfalls:** en speakers insert *at* after modals by analogy with "to" (and with "have to", "want to"). es, pt-BR and fr speakers have no marker after their modals, a positive transfer, but leave it out where Danish needs it. Learners and natives alike confuse *at* and *og* in writing, because they sound alike [I]. zh-Hans and hi speakers use a bare verb with no marker (Mandarin has no infinitive marker; Hindi's *-nā* form is not a separate word) [I]. Writing *-er* for the infinitive *-e* (or the reverse) after *at* and modals, because the two endings sound alike in speech (`schwa-and-reduced-endings`), is a frequent spelling error of natives and learners [I].
- **Teach and prove:** Present the infinitive as the dictionary form, *at* as its label, and the modal exception early. Items: choose *at* or nothing, typed fill-blank, *at*/*og* spelling choice, choose *-e* or *-er* after a given word (*at*, a modal, a subject). One productive use = a correct infinitive with or without *at* in a typed or spoken item.
- **Sources:** DCG, chapter on verbs: the infinitive [I]; PHON on the pronunciation of *at* and *og* [I]; map description [V-doc: docs/curriculum/da.md, A1 table].

### `vaere-and-have`
- **Form:** *være*: *er*, *var*, *har været*; *have*: *har*, *havde*, *har haft*. In speech *have* and *har* are often shortened (an *ha*-like form) [I].
- **Use:** *være* for identity, origin, job, description and age (*er* plus a number, optionally *år gammel*); *have* for possession and relationships, and as the perfect auxiliary (`present-perfect`, A2). Hunger and similar states use *være* plus an adjective (*sulten*, *tørstig*) or a verb (*fryser*), not *have*.
- **Pitfalls:** es, pt-BR and fr speakers say age and hunger with *have* (from *tener*, *ter*, *avoir*). hi speakers express possession with a postposition (*ke pās*) and may avoid *have* [I]. zh-Hans speakers use *have* for existence (from *yǒu*) instead of *der er* (`der-er-existential`). en speakers do well, except that a job takes no article after *er* (`jobs-vocab`).
- **Teach and prove:** Four-form table per verb. Items: choose *er*/*har*, typed fill-blank about age and origin, Say-it introductions (`introducing-yourself`). One productive use = a correct *er*/*har*/*var*/*havde* in a typed or spoken item, with age said with *være*.
- **Sources:** DCG, chapter on verbs: irregular verbs [I]; contrast notes [V-doc: docs/curriculum/da.md §5].

### `verb-second`
- **Form:** In a main clause the finite verb is the second element. The first position (*fundamentfelt*) holds the subject, or a time or place adverbial, an object or a whole subordinate clause; if anything other than the subject is first, the subject follows the verb (*i dag* + verb + subject). The field model (*sætningsskema*) labels the slots as first position, finite verb, subject, sentence adverbial, non-finite verb, objects, other adverbials [I].
- **Use:** Danes very often start with a time word or the topic, so inversion is in nearly every turn. Coordinating conjunctions (*og*, *men*, *eller*, *for*) stand outside the count (`coordinating-conjunctions`).
- **Pitfalls:** Speakers of en, es, pt-BR, fr and zh-Hans keep subject-verb order after a fronted adverbial (*i dag* + subject + verb). hi speakers, from a verb-final language, delay the verb [I]. en speakers also put adverbs between subject and verb (`sentence-adverbial-placement`, A2).
- **Teach and prove:** Field-model chart with coloured slots; word tiles at A1 (as the readiness brief plans). Items: tile ordering, transform (front the time word), choose the correct order. One productive use = a main clause with a fronted non-subject and correct inversion, typed, tiled or said.
- **Sources:** GDS, the field model (*sætningsskema*) [I]; DCG, chapter on word order [I]; tiles for V2 [V-doc: docs/languages/da.md §2.3].

### `questions-hv-and-verb-first`
- **Form:** Yes/no questions put the finite verb first (verb + subject …?). Open questions start with a *hv*-word followed by the verb: *hvad*, *hvem*, *hvor* (where; also "how" before an adjective, as in *hvor gammel*, *hvor meget*, *hvor mange*), *hvornår*, *hvordan*, *hvorfor*, *hvilken*/*hvilket*/*hvilke*, and colloquial *hvad for en*/*et* [I].
- **Use:** Word order carries the question; intonation adds little (`question-intonation`). A statement-form question with a tag (*ikke?*) is common in speech for checking.
- **Pitfalls:** zh-Hans speakers leave the question word in place and add a final particle. es, pt-BR and fr speakers rely on intonation with statement order; fr speakers may look for an *est-ce que* equivalent. hi speakers put *kyā* first and keep verb-final order. en speakers sometimes insert a "do" (*gør*), which Danish never uses for questions.
- **Teach and prove:** Present the two patterns side by side with the *hv*-words as a set. Items: transform a statement into a question, tile ordering, choose the *hv*-word for an answer, Say-it. One productive use = a correctly ordered question (either type) typed or said.
- **Sources:** DCG, chapter on word order: questions [I]; contrast notes [V-doc: docs/curriculum/da.md §5].

### `negation-ikke`
- **Form:** *ikke* follows the finite verb in a main clause (and follows the subject when it is inverted); with an auxiliary or modal, *ikke* comes after it and before the infinitive or participle (*kan ikke*, *har ikke*). Negative determiners *ingen* (common and plural) and *intet* (neuter) exist, but speech mostly uses *ikke nogen* and *ikke noget* [I]. *ikke* is often reduced in speech (an *ik'*-like form) [I].
- **Use:** Sentence negation and short negative answers (*nej*, *ikke*). In subordinate clauses *ikke* moves before the verb (`sentence-adverbial-placement`, A2). Pronoun objects move in front of *ikke* in a simple tense (`object-shift`, A2).
- **Pitfalls:** es, pt-BR, fr (*ne*), hi and zh-Hans speakers put the negator before the verb. en speakers look for a "do" and put *ikke* after an auxiliary correctly but before a main verb wrongly. Learners over-use the written *ingen*/*intet*, which sounds bookish in speech; the readiness brief lists this as a known LLM failure too.
- **Teach and prove:** Field-model chart with *ikke* in the adverbial slot. Items: transform positive to negative, tile ordering, typed fill-blank. A1 items use noun objects, or the few fixed chunks with a shifted pronoun (verb + *det* + *ikke*) taught as units; no tile item has a free pronoun object before `object-shift` (A2). *ikke nogen* and *ikke noget* are recognised at A1 as fixed chunks; choosing them against *ingen*/*intet* by register is practised in `negation-scope-and-heller` (B1). One productive use = a main clause with *ikke* correctly placed, typed or said.
- **Sources:** DCG, chapter on negation [I]; spoken preference for *ikke nogen* [I]; LLM failure mode [V-doc: docs/languages/da.md §5].

### `ja-nej-jo`
- **Form:** *ja* (yes), *nej* (no), *jo* (yes, contradicting a negative question or statement); softer or emphatic variants *jamen*, *nej da*, *jo da* [I]. Stressed answer *jo* is distinct from the unstressed modal particle *jo* (`modal-particles`, B1).
- **Use:** After a negative question or statement, *jo* asserts the positive and *nej* confirms the negative; a bare *ja* there is ambiguous and is avoided [I].
- **Pitfalls:** fr speakers have *si*, a positive transfer. en, es and pt-BR speakers answer *ja* to a negative question meaning the positive, which is ambiguous or wrong. zh-Hans and hi speakers tend to answer the proposition (confirming "right, not"), so their *ja* can mean the opposite of what a Dane hears [I].
- **Teach and prove:** Present with a two-question chart (positive and negative question, each with its answers). Items: choose *ja*/*nej*/*jo* for a pictured situation, listening response. One productive use = a correct *jo* or *nej* after a negative question in a choose or Say-it item.
- **Sources:** DCG, chapter on interjections and answers [I].

### `modal-verbs`
- **Form:** *kan*, *vil*, *skal*, *må* (and later *tør*, *bør*) with a bare infinitive; present has no *-r* added (`present-tense-one-form`). Fixed chunks: *vil gerne* (would like to), *vil gerne have* + noun (ordering), *skal* + direction without a motion verb (*skal hjem*, *skal i byen*) [I].
- **Use:** *kan* ability and possibility, *vil* wanting or intending (not a plain future), *skal* obligation, plans and arrangements, *må* permission (and obligation, `necessity-and-prohibition`, A2). *gerne* softens and is the everyday way of saying "would like".
- **Pitfalls:** en speakers read *vil* as "will" and use it as a future auxiliary; they also insert *at* after modals. es, pt-BR and fr speakers translate "want" with *vil* correctly but do not know *gerne*. hi speakers transfer *cāhnā* constructions with an infinitive and may add *at*. Everyone omits the infinitive *gå*/*tage* wrongly or keeps it where the chunk drops it.
- **Teach and prove:** Present the four modals with one meaning each, then the *gerne* chunks. Items: choose the modal for a pictured situation, typed fill-blank (no *at*), scene target (ordering). One productive use = a modal plus a bare infinitive, typed or said in a scene.
- **Sources:** DCG, chapter on verbs: modal verbs [I]; DU module 1 content [I]; map [V-doc: docs/curriculum/da.md, A1 table].

### `der-er-existential`
- **Form:** *der er* / *der var* + an indefinite noun phrase; *der* is a dummy subject, so it inverts after a fronted adverbial (place + *er der*). In questions: *er der*. Distinct from relative *der* (`relative-clauses-som-der`) and place adverb *der* (there).
- **Use:** Saying what exists or is available (in a room, in a shop, in town). The noun after *der er* is normally indefinite; a known thing is located with *være* or a position verb instead (`posture-verbs`, A2).
- **Pitfalls:** en speakers say *det er* for "there is" (and *der er* for "it is"), the commonest confusion at A1. zh-Hans speakers use *har* (from *yǒu*), and pt-BR speakers may use *har* by transfer from existential *tem* [I]. es and fr speakers have *hay* and *il y a*, a conceptual match but no form cue. Pro-drop speakers omit *der*.
- **Teach and prove:** Present against *det er* with pictures (what is there versus what it is). Items: choose *der er*/*det er*, typed fill-blank, Say-it describing a room. One productive use = *der er* with an indefinite noun phrase, typed or said.
- **Sources:** GDS, the expletive subject *der* [I]; DCG, chapter on pronouns: *der* and *det* [I].

### `adjective-agreement-indefinite`
- **Form:** Base form with a common-gender singular (*en stor bil*), *-t* with a neuter singular (*et stort hus*), *-e* in the plural (*store biler*). The same endings apply after *er* (predicative: *bilen er stor*, *huset er stort*, *bilerne er store*). Exceptions (adjectives in *-sk*, *-t*, a stressed vowel, indeclinables, *lille*) are B1 (`adjective-irregularities`).
- **Use:** Agreement with the noun's gender and number in every indefinite position and after *være* and *blive*.
- **Pitfalls:** en and zh-Hans speakers, with no agreement, leave the bare form. es, pt-BR and fr speakers agree by their own gender and place adjectives after the noun. hi speakers agree (masculine *-ā*, feminine *-ī*) but by a different system and forget the neuter *-t*. Everyone forgets agreement in predicative position.
- **Teach and prove:** Three-column table (en, et, plural) with the same adjective. Items: typed fill-blank of the ending, transform (change the noun), choose-the-form. One productive use = a correctly agreeing adjective (attributive or predicative) typed or said.
- **Sources:** DCG, chapter on adjectives: inflection [I].

### `possessives`
- **Form:** *min*/*mit*/*mine*, *din*/*dit*/*dine*, *hans*, *hendes*, *dens*, *dets*, *vores* (written formal *vor*/*vort*/*vore*), *jeres*, *deres* (formal *Deres*). *min*, *din* and *sin* agree with the thing owned; the others do not change. The noun after a possessive takes no definite ending (*min bil*, not *min bilen*). Reflexive *sin* is A2 (`reflexive-possessive-sin`).
- **Use:** Possessive before the noun, as in English. A postposed possessive (noun + *min*) is Norwegian usage (and dialectal elsewhere), not standard Danish [I].
- **Pitfalls:** en speakers forget agreement (*min hus*). es, pt-BR and fr speakers expect agreement and get it right in principle, but match the owner's gender. hi speakers agree *merā*/*merī* with the owned noun, a positive transfer for the idea. Learners with Norwegian exposure add the definite ending or postpose the possessive.
- **Teach and prove:** Table with en/et/plural columns for *min*/*din*. Items: choose-the-form, typed fill-blank, transform (*bilen* to *min bil*). One productive use = a correctly agreeing possessive with a bare noun, typed or said.
- **Sources:** DCG, chapter on pronouns: possessives [I].

### `past-frequent-verbs`
- **Form:** A small fixed set: *var* (*være*), *havde* (*have*), *gik* (*gå*), *så* (*se*), *kom* (*komme*), *gjorde* (*gøre*), and on the same card *sagde* (*sige*), *tog* (*tage*), *fik* (*få*) [I]. One form for every person.
- **Use:** Enough past for a short post or answer about what you did; the systematic past is A2 (`past-tense-weak`, `past-tense-strong`). *så* (saw) is a homograph of the adverb *så* (then, so), and *var* also appears in fixed evaluations of a finished event [I].
- **Pitfalls:** All learners regularise (*gåede*, *seede*). zh-Hans and hi speakers keep the present with a time word, since Mandarin has no tense inflection and Hindi marks the past differently [I]. es, pt-BR and fr speakers tend to reach for the perfect (`preterite-vs-perfect`).
- **Teach and prove:** Present as a picture-and-verb set with the infinitive. Items: transform present to past, typed fill-blank with *i går*, scene target (a weekend post). One productive use = one of the set's past forms correct in a typed or spoken item.
- **Sources:** DCG, verb lists [I]; selection by frequency (§3 of the map) [V-doc: docs/curriculum/da.md §3]; placement *(judgement)* [V-doc: docs/curriculum/da.md, A1 placement].

### `imperative`
- **Form:** The imperative is the stem, the infinitive minus its unstressed *-e*: *spis*, *vent*, *hjælp*, *kom* (a double consonant is simplified at word end: *komme*, *kom*). Verbs without *-e* keep their form (*gå*, *se*, *bo*). Negative: imperative + *ikke*, or *lad være med at* + infinitive [I].
- **Use:** Instructions, recipes, directions and signs. In speech a bare imperative to a person is often softened with *lige* or *bare* (`softening-with-lige-and-bare`, A2) or replaced by a question (`polite-requests`).
- **Pitfalls:** All learners keep a double consonant in writing (*komm*) or drop a needed letter. en, es, pt-BR and fr speakers look for a word for "please" (Danish has no everyday one, `tak-routines`) and may use the written *venligst*, which sounds like a sign. hi and zh-Hans speakers transfer politeness particles and may produce bare imperatives that sound abrupt.
- **Teach and prove:** Present the stem rule with spelling notes. Items: transform infinitive to imperative, typed fill-blank in a recipe or directions frame, listening for instructions. One productive use = a correctly spelled imperative typed or said.
- **Sources:** DCG, chapter on verbs: imperative [I]; RO spelling of final double consonants [I].

### `basic-prepositions`
- **Form:** *i* (in; months, years, cities and countries), *på* (on; days, islands such as *Fyn*, many institutions and workplaces), *til* (to), *fra* (from), *med* (with; also transport), *om* (about; and per unit of time, as *om ugen*), *hos* (at someone's place, like French *chez*). Which of *i* and *på* a place noun takes is learnt per noun (*på arbejde*, *på biblioteket*, *i banken*) [I].
- **Use:** Taught as chunks for time and place, not as rules; the time uses are expanded at A2 (`time-expressions`).
- **Pitfalls:** es and pt-BR speakers map one preposition (*en*, *em*) to both *i* and *på*. en speakers map "at" unpredictably. fr speakers have a positive transfer for *hos* (*chez*). hi speakers map postpositions *mẽ* to *i* and *par* to *på*, which works only partly [I]. zh-Hans speakers drop prepositions where Mandarin uses a verb or a locative after the noun.
- **Teach and prove:** Present per chunk with the place noun (word card front: *på biblioteket*). Items: choose *i*/*på*, typed fill-blank in a scene, picture prompts. One productive use = a correct preposition in a place or time chunk, typed or said.
- **Sources:** DCG, chapter on prepositions [I]; chunk-first approach *(judgement)* [V-doc: docs/curriculum/da.md, A1 table].

### `coordinating-conjunctions`
- **Form:** *og* (and), *men* (but), *eller* (or), *for* (for, because; mainly written). They join words and main clauses and do not count as the first position, so the clause after them keeps subject-verb order (`verb-second`). *og* sounds like *at* in speech [I].
- **Use:** Joining simple statements. *for* gives a reason in a main clause and contrasts with *fordi*, which introduces a subordinate clause (`subordinate-clause-order`, A2).
- **Pitfalls:** All learners invert after *og* or *men* by analogy with fronted adverbials. en speakers read *for* only as a preposition. es, pt-BR and fr speakers have direct equivalents (positive). *og*/*at* spelling confusion is shared with natives.
- **Teach and prove:** Present the four as a set with the "they do not count" rule on the field chart. Items: join two clauses (tiles), choose the conjunction, typed fill-blank. One productive use = two clauses joined with correct order after the conjunction, typed or said.
- **Sources:** DCG, chapter on conjunctions [I]; GDS, the conjunction slot of the field model [I].

### `compound-nouns`
- **Form:** Compounds are one word; the last part is the head and gives gender and plural (*en tand* + *en læge* = *en tandlæge*; *skrive* + *et bord* = *et skrivebord*). Linking elements: *-s-* (*arbejdsdag*) and *-e-* (*julegave*) or none; they are learnt with frequent first parts [I].
- **Use:** Compounding is the main way Danish forms new nouns; a learner who knows the parts can decode many compounds (the map's counting rule, §3).
- **Pitfalls:** en, es, pt-BR and fr speakers write the parts separately (*særskrivning*), which natives also do and RO counts as wrong [I]. es, pt-BR and fr speakers expect the head first (*de*-phrases) and read the parts in the wrong order. zh-Hans speakers have head-final compounds, a positive transfer. All take the gender from the first part.
- **Teach and prove:** Present as part + part = word with colour for the head. Items: build a compound from two cards, choose the gender of a compound, typed fill-blank. One productive use = a correctly written one-word compound with the right article, typed.
- **Sources:** GDS, word formation: compounds [I]; RO on writing compounds as one word [I]; compound rule [V-doc: docs/curriculum/da.md §3].

### `everyday-vocab`
- **Form:** The first few hundred lemmas of spoken Danish by frequency (function words, frequent nouns, verbs, adverbs and discourse words), ranked from FrequencyWords 2018 (OpenSubtitles) and re-weighted for discourse words with Danish Dynaword `spont` [V-doc: docs/curriculum/frequency/da.md]; each noun carries gender and plural.
- **Use:** The core of every A1 lesson and the pre-teaching list for feed clips.
- **Pitfalls:** Gender and plural traps as in `noun-gender-en-et`. Norwegian or Swedish forms leaking into Danish in generated content (Bokmål *meg*, *deg*, *hva* for Danish *mig*, *dig*, *hvad*; Swedish *inte*, *jag* for *ikke*, *jeg*) [I], a known LLM failure [V-doc: docs/languages/da.md §5]. False friends for en speakers start here (*mad*, *gift*, *glad*; `false-friends`).
- **Teach and prove:** Spaced word cards with audio of the spoken form; items: picture match, typed fill-blank, listening match. One productive use = the word typed or said correctly in a context item (nouns with the right article).
- **Sources:** Frequency plan [V-doc: docs/curriculum/frequency/da.md, Sources and Build]; Norwegian leakage [V-doc: docs/languages/da.md §5]; Bokmål and Swedish markers [I].

### `numbers-time`
- **Form:** 0–20 and the tens up to 40 (*tyve*, *tredive* often said *tredve*, *fyrre*); from 21 the unit comes first, joined with *og* in one word (*enogtyve*, *femogtredive*) [I]. *hundrede*, *tusind*. Prices in *kroner* (*kr.*); the decimal separator is a comma and thousands take a full stop [I]. Clock: *klokken*, *kvart over*, *kvart i*, *halv* + next hour (*halv tre* = 2:30); the 24-hour clock in writing and schedules, the 12-hour clock common in speech [I].
- **Use:** Prices, ages, times, phone numbers (eight digits, often said in pairs [I]) and addresses.
- **Pitfalls:** en, es, pt-BR, fr and zh-Hans speakers read *halv tre* as 3:30 (zh-Hans *liǎng diǎn bàn* = 2:30 matches the clock time but not the wording). hi speakers have *sāṛhe tīn* = 3:30 and *ḍhāī* = 2:30, so the "half" word maps wrongly [I]. Speakers of tens-first languages (en, es, pt-BR, fr, zh-Hans) mishear unit-first numbers; Hindi numerals 21–99 are fused unit-first forms, a partial positive [I].
- **Teach and prove:** Listening first: number dictation, clock-face matching, price tags. Items: listening match, typed numerals from audio, Say-it of times. One productive use = a number or time correctly given in a typed or spoken item.
- **Sources:** DCG, chapter on numerals [I]; clock and phone conventions [I]; map [V-doc: docs/curriculum/da.md, A1 table].

### `vigesimal-tens`
- **Form:** *halvtreds* (50), *tres* (60), *halvfjerds* (70), *firs* (80), *halvfems* (90), shortened from *halvtredsindstyve* etc., counting in scores (*tres* = 3 × 20; *halvtreds* = 2½ × 20, with *halv-* meaning "half of the next") [I]. Combined unit-first: *femoghalvfems* (95) [I].
- **Use:** In every price and age; learners must decode them at speed. The etymology is a memory aid, not something to compute in real time.
- **Pitfalls:** All learners. fr speakers have *soixante-dix* and *quatre-vingts*, a partial positive. Everyone confuses *halvtreds* and *halvfjerds* by ear and *tres* with *tre* [I].
- **Teach and prove:** Drilled by ear until automatic: fast dictation, price-tag matching, bingo-style listening. One productive use = a correct numeral typed from audio or said for a written number between 50 and 99.
- **Sources:** DCG, chapter on numerals [I]; Danish-specific concept *(judgement)* [V-doc: docs/curriculum/da.md, A1 placement].

### `family-vocab`
- **Form:** *mor*, *far*, *forældre* (plural only), *bror*/*brødre*, *søster*/*søstre*, *søn*/*sønner*, *datter*/*døtre*, *søskende*, *mormor*, *farmor*, *morfar*, *farfar* (maternal and paternal grandparents; generic *bedstemor*/*bedstefar*) [I], *kæreste*, *mand* (husband) and *kone* (wife), *gift*, *skilt*. A1 frequency band.
- **Use:** Introductions, ages, marital status.
- **Pitfalls:** *kæreste* covers both girlfriend and boyfriend; en, es, pt-BR and fr speakers look for two words. *forældre* has no singular. hi and zh-Hans speakers have maternal/paternal grandparent words, a positive transfer. Irregular plurals.
- **Teach and prove:** Family tree cards with audio; items: picture match, typed fill-blank with possessives, Say-it about your family. One productive use = a family word with correct form in context.
- **Sources:** CEFR topic list via can-do layer [V-doc: docs/curriculum/can-do.md]; Danish forms [I].

### `food-drink-vocab`
- **Form:** Meals *morgenmad*, *frokost* (lunch), *aftensmad*; *mad* (food), *brød*, *rugbrød*, *smørrebrød* (open sandwich), *rundstykke*, *wienerbrød*, *kaffe*, *te*, *vand*, *mælk*, *øl*; A1–A2 band.
- **Use:** Menus, bakeries, shopping lists, ordering (`everyday-transactions`).
- **Pitfalls:** en speakers read *mad* as "mad" and *gift* (poison, married) wrongly; *frokost* is lunch, not breakfast (a trap for learners who know Norwegian *frokost*) [I]. Gender of food nouns must be learnt (*et brød*, *en kage*).
- **Teach and prove:** Picture cards, menu reading; items: picture match, typed fill-blank, scene target ordering. One productive use = a food word with correct article or form in an ordering scene.
- **Sources:** CEFR topic [V-doc: docs/curriculum/can-do.md]; forms and meanings [I].

### `home-vocab`
- **Form:** *et hus*, *en lejlighed*, *et værelse*, *en stue*, *et køkken*, *et badeværelse*, *et soveværelse*, *en seng*, *et bord*, *en stol*, *en dør*, *et vindue*; A1 band.
- **Use:** Describing where you live; *der er* and position verbs.
- **Pitfalls:** *værelse* is neuter despite looking like *-else* nouns that learners guess as common [I]. *stue* is the living room, not a kitchen stove. *vinduer* is the regular plural (*-r* after a final *-e*, as *pige*, *piger* in `plural-patterns`), not an irregular one [I].
- **Teach and prove:** Floor-plan picture items; typed fill-blank with articles; Say-it describing a home. One productive use = a home word with correct article in context.
- **Sources:** CEFR topic [V-doc: docs/curriculum/can-do.md]; genders [I].

### `colors-vocab`
- **Form:** *rød*, *grøn*, *blå*, *gul*, *hvid*, *sort*, *grå*, *brun*, *lilla*, *orange*, *lyserød*; with *-t* and *-e* forms (*rødt*, *røde*); *lilla* and *orange* do not inflect; *sort* adds no *-t*; *blå*, *grå* add *-t* [I].
- **Use:** Clothes, objects, descriptions.
- **Pitfalls:** Agreement as in `adjective-agreement-indefinite`; es, pt-BR and fr speakers place colours after the noun. The forms that break the rule (*sort*, *lilla*, *orange*) are learnt as whole forms at A1; the rule comes at A2 (`adjective-irregularities`).
- **Teach and prove:** Picture items with en/et/plural nouns; typed fill-blank of the ending. One productive use = a colour with correct ending in context.
- **Sources:** DCG, adjectives [I].

### `body-vocab`
- **Form:** *et hoved*, *et øje*/*øjne*, *et øre*/*ører*, *en næse*, *en mund*, *en tand*/*tænder*, *en hånd*/*hænder*, *en fod*/*fødder*, *et ben*, *en arm*, *en mave*, *en ryg*; A1–A2 band.
- **Use:** Health (`health-vocab`), describing people.
- **Pitfalls:** Irregular plurals; *ben* is both leg and bone [I].
- **Teach and prove:** Labelled body picture; items: picture match, singular-to-plural transform. One productive use = a body word with correct number form.
- **Sources:** CEFR topic [V-doc: docs/curriculum/can-do.md]; forms [I].

### `clothing-vocab`
- **Form:** *en jakke*, *en trøje*, *en skjorte*, *en bluse*, *en kjole*, *en nederdel*, *bukser* (plural; *et par bukser*), *sko* (zero plural), *strømper*, *en hue*; sizes; A1–A2 band.
- **Use:** Shopping, describing what someone wears (*have på*).
- **Pitfalls:** *bukser* is plural with plural agreement; *sko* has no plural ending. Wearing is *have på*, a particle chunk (`particle-verbs`, A2).
- **Teach and prove:** Shop scene with picture items; typed fill-blank with colours. One productive use = a clothing word with correct number and agreement in a scene.
- **Sources:** CEFR topic [V-doc: docs/curriculum/can-do.md]; forms [I].

### `weather-vocab`
- **Form:** *vejr*, *regn*, *sne*, *vind*, *sol*, *sky*, *grader*; dummy-subject verbs *det regner*, *det sner*, *det blæser*; adjectives *koldt*, *varmt* (neuter after *det er*) [I].
- **Use:** Small talk, weather posts and forecasts. The weather and time *det* is taught here as A1 chunks; `dummy-det` (B1) covers only *det* as a placeholder for a following clause.
- **Pitfalls:** es, pt-BR and fr speakers calque *hace frío*/*faz frio*/*il fait froid* with *gøre*; pro-drop speakers (es, pt-BR) and zh-Hans and hi speakers omit *det*. The adjective after *det er* takes *-t*.
- **Teach and prove:** Forecast pictures; items: choose-the-form, typed fill-blank, Say-it. One productive use = a weather chunk with *det* and the correct form.
- **Sources:** DCG, dummy *det* [I].

### `places-town-vocab`
- **Form:** *en butik*, *et supermarked*, *en bager*, *et apotek*, *en station*, *et bibliotek*, *en kirke*, *et torv*, *et rådhus*, *et hospital*/*sygehus*, *en café*; with their *i*/*på* chunk; A1 band.
- **Use:** Signs, directions, errands.
- **Pitfalls:** *i* versus *på* per place (`basic-prepositions`); *en bager* is both the baker and the bakery in speech [I].
- **Teach and prove:** Map scene; items: picture match, choose *i*/*på*, typed fill-blank. One productive use = a place word with correct article and preposition chunk.
- **Sources:** CEFR topic [V-doc: docs/curriculum/can-do.md]; forms and chunks [I].

### `directions-vocab`
- **Form:** *til venstre*, *til højre*, *ligeud*, *over for*, *ved siden af*, *foran*, *bagved*, *hjørnet*, *lyskrydset*; imperatives *drej*, *gå*, *kør*, *tag*.
- **Use:** Asking for and following directions.
- **Pitfalls:** *til* is required with left and right; *gå* (walk) versus *køre* (drive, ride) (`confusable-verb-pairs`).
- **Teach and prove:** Map-following listening items; typed fill-blank. One productive use = a correct direction chunk in a scene.
- **Sources:** CEFR topic [V-doc: docs/curriculum/can-do.md]; forms [I].

### `jobs-vocab`
- **Form:** *lærer*, *læge*, *sygeplejerske*, *ingeniør*, *pædagog*, *elev*, *studerende*, *arbejdsløs*, *pensionist*; mostly one form for women and men; some *-inde* forms are receding [I]. After *er* a job takes no article (*er lærer*).
- **Use:** Introductions; *arbejde som*.
- **Pitfalls:** en speakers insert *en* (*er en lærer*). es, pt-BR and fr speakers have the same no-article rule (positive). *pædagog* is a childcare and social educator, not a teacher of pedagogy [I].
- **Teach and prove:** Items: picture match, typed fill-blank, Say-it introducing a job. One productive use = a job word without article after *er*.
- **Sources:** DCG, articles with predicative nouns [I].

### `days-months-seasons`
- **Form:** *mandag* … *søndag*, *januar* … *december*, *forår*, *sommer*, *efterår*, *vinter*, all lower case. Chunks: *på mandag* (this coming Monday), *om mandagen* (on Mondays), *i mandags* (last Monday); *i januar*; *i sommer* (this summer, past or coming), *om sommeren* (in summer, generally) [I].
- **Use:** Arrangements, schedules, dates.
- **Pitfalls:** en speakers capitalise. All learners miss the meaning difference between *på mandag*, *om mandagen* and *i mandags*. es, pt-BR and fr speakers have lower case already (positive).
- **Teach and prove:** Calendar items: choose the chunk for a marked date, typed fill-blank. One productive use = a correct day or month chunk for a given time reference.
- **Sources:** RO, lower case for days and months [I]; DCG, time expressions [I].

### `ordinals-and-dates`
- **Form:** *første*, *anden*/*andet*, *tredje*, *fjerde*, *femte*, *sjette*, *syvende*, *ottende*, *niende*, *tiende*, *ellevte*, *tolvte*, then mostly *-ende* (*tyvende*, *enogtyvende*), with the irregular *tredivte* (30th) and *enogtredivte* (31st) needed for dates [I]; the score-based tens' ordinals (*halvtredsindstyvende* etc.) are recognised only. Dates: *den* + ordinal + month; written with a full stop (*1.*) [I].
- **Use:** Dates, floors (*på tredje sal*), rankings.
- **Pitfalls:** es, pt-BR, fr, hi and zh-Hans speakers use cardinals for dates. en speakers order month before day. *anden* (second) is also the word for "other" [I].
- **Teach and prove:** Calendar and birthday items; listening dictation of dates. One productive use = a date said or typed with the correct ordinal.
- **Sources:** DCG, numerals: ordinals [I]; RO on the full stop after ordinals [I].

### `common-adjectives`
- **Form:** The most frequent adjectives: *god*, *stor*, *lille* (plural *små*), *ny*, *gammel* (*gamle*), *ung*, *lang*, *kort*, *høj*, *lav*, *glad*, *dårlig*, *billig*, *dyr*, *varm*, *kold*, *sød*, *fin*, *flot*; with *-t*/*-e* forms.
- **Use:** Description, reactions (*godt*, *fint* as one-word reactions) [I].
- **Pitfalls:** *lille*/*små* and *gammel*/*gamle* are irregular: learnt as whole forms at A1, the rule comes at A2 (`adjective-irregularities`); *dyr* is expensive and also the noun "animal" [I]; *glad* is stronger "happy" than en "glad".
- **Teach and prove:** Opposites cards; typed fill-blank with agreement. One productive use = a correctly inflected frequent adjective.
- **Sources:** Frequency list [V-doc: docs/curriculum/da.md §3]; forms [I].

### `common-verbs`
- **Form:** The most frequent verbs in speech with present and past: *være*, *have*, *gå*, *komme*, *se*, *sige*, *få*, *tage*, *gøre*, *give*, *vide*, *synes*, *tro*, *lave*, *spise*.
- **Use:** Everyday actions; past forms marked for A2.
- **Pitfalls:** *gøre* versus *lave* (make, cook: *lave mad*); *få* has many meanings (get, may have); en speakers map "make" to *gøre* [I].
- **Teach and prove:** Verb cards with audio; items: picture match, typed present form. One productive use = a correct present form of a frequent verb in context.
- **Sources:** Frequency list [V-doc: docs/curriculum/da.md §3]; meanings [I].

### `vowel-inventory`
- **Form:** Nine vowel letters (*a e i o u y æ ø å*) for a large set of vowel qualities with long and short variants; front rounded *y* and *ø*; *a* has a front and a back quality depending on neighbouring sounds (back near *r*) [I]. Full inventory in the phonology file.
- **Use:** Vowel quality separates many frequent words; the letter does not reliably predict the sound.
- **Pitfalls:** es, pt-BR, hi and zh-Hans speakers collapse qualities into their smaller systems; en, es, pt-BR and hi speakers lack front rounded vowels; fr speakers have them (positive).
- **Teach and prove:** Listening discrimination, then Say-it with feedback. Pronunciation concepts do not count for level-up (D8); practice = a scored Say-it attempt.
- **Sources:** PHON (Grønnum; Basbøll), vowel chapters [I]; scoring policy [V-doc: docs/curriculum/da.md §4].

### `soft-d`
- **Form:** After a vowel, *d* is usually the soft approximant: *mad*, *gade*, *rød*. English voiced *th* is a partial bridge only: the Danish sound is a velarised approximant that learners often hear as an *l*, and English *th* is too fricative and too dental [V-doc: docs/curriculum/phonology/da.md, citing Grønnum via WIKI, secondary]. After *l*, *n* and *r* in many words *d* is silent (*holde*, *mand*, *bord*) [I].
- **Use:** Recognising frequent words; a hard *d* is understood but marked.
- **Pitfalls:** fr, pt-BR, hi and zh-Hans speakers use a stop [d]; hi speakers may use a dental or retroflex stop. es speakers have a similar intervocalic sound (positive). en speakers have a partial bridge in voiced *th*, but it is too fricative and too dental, and they lack the spelling link [V-doc: phonology/da.md].
- **Teach and prove:** Listening (hard versus soft), Say-it with feedback on soft against hard *d* (expected to be scorable once phone-level scoring exists; not measured, map §4). Practice only, not level-up.
- **Sources:** PHON, consonants [I]; scoring note [V-doc: docs/curriculum/da.md §4].

### `vocalised-r`
- **Form:** A uvular approximant or fricative before a vowel (*rød*); after a vowel it becomes a vowel-like glide that colours the vowel (*bord*, *mor*); the ending *-er* is a single vowel sound [I].
- **Use:** Recognition of endings and frequent words.
- **Pitfalls:** es, pt-BR (tap), hi (tap or trill) and en (approximant) speakers produce their own r; fr speakers have a uvular r (positive) but keep it after vowels. zh-Hans speakers use a retroflex r.
- **Teach and prove:** Listening, Say-it with care-level scoring. Practice only.
- **Sources:** PHON, r [I]; scoring [V-doc: docs/curriculum/da.md §4].

### `sound-spelling-patterns`
- **Form:** Silent *h* in *hv-* and *hj-* (*hvad*, *hjem*); silent or soft *d* (`soft-d`); soft *g* and *v* after vowels (`soft-g-and-v`, A2); *-ig* said like *-i* (*billig*); a double consonant marks a short vowel; final unstressed *-e* a weak schwa [I].
- **Use:** Reading aloud and spelling from sound.
- **Pitfalls:** All learners pronounce every letter; en and zh-Hans (pinyin) letter values interfere [V-doc: contrast notes].
- **Teach and prove:** Read-aloud Say-it; dictation (typed spelling from audio). Practice only.
- **Sources:** PHON [I]; RO spelling [I]; contrast notes [V-doc: docs/curriculum/da.md §5].

### `high-frequency-spoken-forms`
- **Form:** Reduced forms of the most frequent words: *jeg*, *det*, *hvad*, *og*, *at*, *af*, *også*, *meget*, *noget*, each with a spoken form far from its spelling (for example *og* and *at* both a short *å*-like vowel; *meget* close to a two-syllable *majet*-like form) [I]. Exact transcriptions are in the phonology file. Also for recognition from A1: the few lexicalised topic-drop chunks, where *jeg* or *det* is left out before a frequent verb and *ikke* (the "know not" chunk *ved* + *ikke*; the "can not" chunk *kan* + *ikke*) [I]; productive topic drop stays at C1 (`subject-and-verb-ellipsis`).
- **Use:** Listening targets from week one; learners may produce the spelling pronunciation without penalty.
- **Pitfalls:** All learners fail to recognise words they can read. en speakers expect the spelling to guide them.
- **Teach and prove:** Recognition only in production terms: listening match of spoken form to written word; clips with Danish subtitles. Practice only.
- **Sources:** PHON [I]; spoken-forms policy *(judgement)* [V-doc: docs/curriculum/da.md, header and §6].

### `stoed-awareness`
- **Form:** Stød, a creaky laryngeal feature on some long vowels and voiced consonants; it separates many pairs, including noun-verb pairs, though context usually disambiguates (*hun*, *hund*; *man*, *mand*) [V-doc: docs/curriculum/phonology/da.md, citing Grønnum 1998, JIPA p. 103, "an abundance of minimal contrasts"].
- **Use:** Recognition only at A1; never graded.
- **Pitfalls:** zh-Hans speakers may hear it as a tone; others do not hear it. Regional speakers lack it, so it is never marked wrong.
- **Teach and prove:** Recognition only: listening pairs with pictures. Practice only.
- **Sources:** PHON, stød [I]; Grønnum 1998, JIPA p. 103 [V-doc: docs/curriculum/phonology/da.md]; policy [V-doc: docs/curriculum/da.md §4].

### `plosive-aspiration`
- **Form:** Initial *p*, *t*, *k* strongly aspirated (*t* also affricated); *b*, *d*, *g* voiceless unaspirated; the contrast is aspiration, not voicing [I].
- **Use:** Distinguishing word-initial stops.
- **Pitfalls:** es, pt-BR and fr speakers (voicing contrasts, no aspiration) hear Danish *b*, *d*, *g* as *p*, *t*, *k* and produce unaspirated *p*, *t*, *k*. hi speakers have an aspiration contrast (positive) and zh-Hans pinyin *b*/*p* is the same contrast (positive). en is mostly positive.
- **Teach and prove:** Listening discrimination, Say-it. Practice only.
- **Sources:** PHON, stops [I]; map [V-doc: docs/curriculum/da.md, A1 table].

### `consonant-clusters`
- **Form:** Initial clusters: *s* + consonant (*sk-*, *sp-*, *st-*, *skr-*, *spr-*, *str-*), consonant + *l* or *r* (*bl-*, *fl-*, *kl-*, *pl-*, *br-*, *dr-*, *fr-*, *gr-*, *kr-*, *pr-*, *tr-*); final clusters (*-st*, *-sk*, *-nd*, *-lt*, *-rt*) and the past endings *-ede* and *-te* after a stem consonant [I]. Single-word examples: *skole*, *sprog*, *stor*, *blå*, *frisk*, *hjælpe* [I].
- **Use:** Saying words with clusters without an added vowel at the start (prothesis) or inside the cluster (epenthesis), so the word keeps its syllable count and stays recognisable.
- **Pitfalls:** es speakers add a prothetic *e* before *s* + consonant [V-doc: docs/curriculum/da.md §5]; pt-BR speakers add an *i*-like vowel after final and cluster consonants; zh-Hans and hi speakers insert a vowel inside clusters or after final consonants [V-doc: docs/curriculum/da.md §5; docs/curriculum/phonology/da.md]. fr speakers have most clusters (positive) [I]; en speakers have the *s* clusters (positive) [I].
- **Teach and prove:** Listening (count the syllables), Say-it with feedback on added vowels. Practice only (pronunciation, D8).
- **Sources:** PHON [I]; contrast notes [V-doc: docs/curriculum/da.md §5]; phonology entry [V-doc: docs/curriculum/phonology/da.md].
### `word-stress-first-syllable`
- **Form:** Stress on the first syllable of native words; unstressed prefixes *be-*, *for-* and *ge-* (*betale*, *forstå*; *ge-* as in JIPA's examples) [I for *for-*; *be-*, *ge-* V-doc: docs/curriculum/phonology/da.md]; final or late stress in many loans (*restaurant*, *universitet*, verbs in *-ere* such as *studere*) [I].
- **Use:** Intelligibility; expected to be scorable once phone-level scoring exists, not measured (map §4).
- **Pitfalls:** fr speakers stress the last syllable; es and pt-BR the penultimate; zh-Hans speakers give every syllable full weight.
- **Teach and prove:** Stress marking items; Say-it with stress feedback. Practice only.
- **Sources:** PHON, stress [I].

### `alphabet-and-spelling-aloud`
- **Form:** 29 letters: *a*–*z* plus *æ*, *ø*, *å* at the end of the alphabet; *c*, *q*, *w*, *x*, *z* mainly in loans and names. For email: *snabel-a* (@), *punktum* (.), *bindestreg* (-) [I].
- **Use:** Spelling names and addresses on the phone.
- **Pitfalls:** All learners confuse the letter names of *e*, *i* and *æ*; sorting *aa* names as *å* [I].
- **Teach and prove:** Listening dictation of spelled names; Say-it spelling. Practice only.
- **Sources:** RO alphabet [I]; symbols [I].

### `question-intonation`
- **Form:** Questions are marked mainly by word order and tags (*ikke?*); declarative questions and tags carry a modest rise; overall Danish intonation falls through the utterance [I].
- **Use:** Recognising questions; not over-rising.
- **Pitfalls:** es, pt-BR, fr and hi speakers rely on a strong final rise with statement order. zh-Hans speakers may expect a final particle (the tag *ikke?* plays a similar role) [I]. en speakers over-rise on questions and tags, as the phonology entry notes [V-doc: docs/curriculum/phonology/da.md]; English rise patterns sound insistent in Danish [I].
- **Teach and prove:** Listening (question or statement), Say-it; feedback only. Practice only.
- **Sources:** PHON, intonation [I].

### `introducing-yourself`
- **Form:** Chunk frames with an open slot: *jeg hedder* + name, *jeg kommer fra* + place, *jeg bor i* + city, *jeg er* + age, *jeg er* + job, *jeg taler* + language; question frames *hvad* + *hedde* + *du* and *hvor* + *komme* + *du* + *fra* (asking name and origin) [I].
- **Use:** First meetings; first names (`du-as-default`).
- **Pitfalls:** en speakers say *mit navn er* (possible but stiff) [I]; fr speakers calque *je m'appelle* with a reflexive; es, pt-BR and fr speakers give age with *have*; en speakers add *en* before a job.
- **Teach and prove:** Scene target (meeting someone); Say-it; typed fill-blank. One productive use = a correct self-introduction turn (name, origin or age) in a scene.
- **Sources:** CEFR as French D3 [V-doc: docs/curriculum/da.md, A1 table]; frames [I].

### `likes-and-dislikes`
- **Form:** *kan lide* + noun or *at* + infinitive, *kan godt lide*, *kan ikke lide*, *kan bedst lide* (prefer); verb + *gerne* (like doing); *elsker*, *hader* [I].
- **Use:** Preferences, reactions to posts.
- **Pitfalls:** es and pt-BR speakers reverse subject and object (from *gustar*); hi speakers do the same from the dative *mujhe pasand hai* [I]. fr speakers over-use *elske* for *aimer*. Learners drop *at* before the infinitive after *kan lide* [I].
- **Teach and prove:** Scene target (food preferences); typed fill-blank. One productive use = a correct *kan lide* or *gerne* statement.
- **Sources:** CEFR as French D3 [V-doc]; forms [I].

### `everyday-transactions`
- **Form:** Ordering chunks *jeg vil gerne have* + item, *kan jeg få* + item, *jeg skal have* + item [I]; *hvad koster*; answers *det bliver* + price, *værsgo*, *tak*; bakery queue: *tag et nummer* [I]; card or mobile payment.
- **Use:** Shops, cafés and bakeries.
- **Pitfalls:** No everyday "please": en, es, pt-BR, fr and hi speakers insert *venligst* (sign language) or an English *please* [I]. Bare imperatives sound abrupt.
- **Teach and prove:** Scene target (bakery, café); Say-it. One productive use = a polite order with a correct chunk in a scene.
- **Sources:** CEFR; DU module 1 [I]; map [V-doc: docs/curriculum/da.md, A1 table].

### `simple-online-posts`
- **Form:** Form labels: *navn*, *fornavn*, *efternavn*, *adresse*, *postnummer*, *by*, *CPR-nummer*, *telefon*, *fødselsdato*; addresses as street + number, then a four-digit postcode before the town [I]; posts with frequent past forms.
- **Use:** Filling forms, short posts and reactions.
- **Pitfalls:** en speakers put the house number first. Date order day-month-year [I].
- **Teach and prove:** Form-filling items; typed short post. One productive use = a correctly filled form field or a short post with a correct past form.
- **Sources:** CEFR as French D9 [V-doc]; Danish formats [I].

### `relaying-simple-information`
- **Form:** Sign words (*åben*, *lukket*, *åbningstider*, *indgang*, *udgang*, *træk*, *skub*) and numbers, times, prices and places. Signs often use the s-passive (*sælges*, *lejes*, *åbnes*): recognised here as whole chunks meaning "for sale", "for rent", "opens" [I]; the rule is taught in `s-passive` (B1).
- **Use:** Passing on a detail from a sign or a person.
- **Pitfalls:** *træk* (pull) and *skub* (push) confused [I]; number hearing (`vigesimal-tens`).
- **Teach and prove:** Mediation items: read a sign, relay the detail (typed, either language as the item says). One productive use = a correctly relayed detail.
- **Sources:** CEFR as French D9 [V-doc]; sign words [I].

### `greetings-politeness`
- **Form:** *hej* (hello in nearly all registers), *hej hej* (bye), *godmorgen*, *goddag* (more formal), *god aften*, *godnat*, *hvordan går det*, *godt, tak*, *vi ses*, *farvel* (more final or formal), *undskyld* (sorry, excuse me) [I].
- **Use:** Opening and closing everyday encounters.
- **Pitfalls:** Learners use *farvel* as the default bye (sounds final) [I]; en speakers do not expect *hej* as bye; *undskyld* also for getting attention.
- **Teach and prove:** Scene targets; Say-it. One productive use = a fitting greeting or leave-taking in a scene.
- **Sources:** CEFR; spoken-usage note [I].

### `du-as-default`
- **Form:** *du*/*dig*/*din* for everyone; plural *I*/*jer*/*jeres*; formal *De*/*Dem*/*Deres* (capitalised) recognised only.
- **Use:** First names and *du* with teachers, doctors and managers; *De* only for the royal family, some very formal letters and some older speakers [I].
- **Pitfalls:** fr, es, pt-BR and hi speakers carry their formal pronoun and choose *De*, which sounds odd or distant; zh-Hans speakers map *nín* to *De*. Titles plus surnames in speech are unusual [I].
- **Teach and prove:** Scene contrast items (choose *du* in every everyday scene); *De* recognised in a reading item. One productive use = *du* used in a formal-seeming scene (doctor, teacher).
- **Sources:** DCG, pronouns [I]; DSN guidance [I]; Kiri persona [V-doc: docs/languages/da.md §5].

### `tak-routines`
- **Form:** *tak*, *mange tak*, *tusind tak*; *tak for mad* (after a meal; answer *velbekomme*); *tak for sidst* (next time you meet someone); *tak for i dag*; answers *selv tak*, *tak i lige måde*, *det var så lidt* [I].
- **Use:** Expected routines; tone and *tak* do the work of "please".
- **Pitfalls:** All learners omit *tak for mad* and *tak for sidst*; en, es, pt-BR, fr speakers look for "please" (*venligst* is written-sign language).
- **Teach and prove:** Scene targets (dinner, meeting again); choose the routine. One productive use = the right routine in a scene.
- **Sources:** DCG [I]; cultural note [I].

## A2

### `past-tense-weak`
- **Form:** Two regular patterns. Group 1 adds *-ede* to the stem, participle *-et*: *lave*, *lavede*, *lavet*; *bo*, *boede*, *boet*; *vente*, *ventede*. Group 2 adds *-te*, participle *-t*: *spise*, *spiste*, *spist*; *købe*, *købte*; *høre*, *hørte*. There is no fully reliable rule for the group; group 1 is the productive default, taking new and loan verbs and the verbs in *-ere* (*studere*, *studerede*) [I].
- **Use:** The simple past for finished events at a stated or understood time (`preterite-vs-perfect`). In speech *-ede* is heavily reduced and can sound like the infinitive (`schwa-and-reduced-endings`).
- **Pitfalls:** All learners guess the wrong group, most often over-applying *-ede*. en speakers transfer "-ed" spelling habits. zh-Hans and hi speakers leave verbs unmarked for tense, relying on time words. Mishearing past as present in speech is universal.
- **Teach and prove:** Present verbs with three forms on the card (infinitive, past, participle), grouped. Items: transform present to past, typed fill-blank with a time word, choose the group. One productive use = a correct weak past form typed or said.
- **Sources:** DCG, chapter on verbs: conjugations [I]; productive default for new verbs [I].

### `past-tense-strong`
- **Form:** Strong and irregular verbs change the vowel and take no ending in the past: *gå*, *gik*, *gået*; *komme*, *kom*, *kommet*; *se*, *så*, *set*; *tage*, *tog*, *taget*; *få*, *fik*, *fået*; *give*, *gav*, *givet*; *drikke*, *drak*, *drukket*; *finde*, *fandt*, *fundet*; *skrive*, *skrev*, *skrevet*; *sidde*, *sad*; *ligge*, *lå*; *stå*, *stod*. Irregular weak verbs: *sige*, *sagde*, *sagt*; *gøre*, *gjorde*, *gjort*; *vide*, *vidste*; *spørge*, *spurgte*; *sælge*, *solgte*; *lægge*, *lagde*; *sætte*, *satte* [I].
- **Use:** These are the most frequent verbs, so they dominate narrative past.
- **Pitfalls:** All learners regularise (*gåede*, *drikkede*). *lå* (lay, from *ligge*) and *lagde* (laid, from *lægge*) are confused by learners and natives [I]. zh-Hans and hi speakers omit tense marking.
- **Teach and prove:** Sets ranked by frequency, learnt by vowel pattern where one exists. Items: transform, typed fill-blank, listening for past forms in a story. One productive use = a correct strong or irregular past form typed or said.
- **Sources:** DCG, list of strong and irregular verbs [I]; frequency ranking [V-doc: docs/curriculum/da.md §3].

### `present-perfect`
- **Form:** *har* + past participle (*har spist*, *har set*). *er* + participle with verbs of movement towards a goal and change of state: *er gået*, *er kommet*, *er rejst*, *er flyttet*, *er blevet*, *er død* [I]. Some motion verbs take *har* when the activity, not the arrival, is meant [I]. Participles end in *-et* (group 1 and many strong verbs) or *-t* (group 2). Participles of *være* and *have*: *været*, *haft*.
- **Use:** Experience, present relevance and duration up to now (`preterite-vs-perfect`); also future completion in time clauses (B1).
- **Pitfalls:** en, es and pt-BR speakers use *har* for every verb. fr speakers have an *être*/*avoir* split that partly matches (positive), though the sets differ. zh-Hans and hi speakers do not expect an auxiliary for a completed action.
- **Teach and prove:** Present the *har* default, then the *er* list as "going somewhere, becoming something". Items: choose *har*/*er*, typed fill-blank, transform past to perfect. One productive use = a correct auxiliary and participle typed or said.
- **Sources:** DCG, chapter on verbs: compound tenses [I].

### `preterite-vs-perfect`
- **Form:** Simple past (*spiste*) against present perfect (*har spist*).
- **Use:** The past for finished time, stated or understood (*i går*, *sidste år*); the perfect for experience, unspecified time, present result and duration up to now. Usage is close to English; Danish uses the perfect a little more freely for very recent events [I].
- **Pitfalls:** fr speakers use the perfect for every past, including with *i går* (from the *passé composé*). pt-BR speakers read the perfect as repeated or continuing action, from the Portuguese compound perfect [V-doc: contrast notes]. es speakers vary with their variety. zh-Hans and hi speakers mark aspect, not tense, and mix both freely. en speakers have a positive transfer.
- **Teach and prove:** Present with a timeline and the time words that force each tense. Items: choose-the-form with a time word, transform, translate. One productive use = the correct tense for a given time reference, typed or said.
- **Sources:** DCG, chapter on verbs: use of the tenses [I]; contrast notes [V-doc: docs/curriculum/da.md §5].

### `future-expressions`
- **Form:** Present + time word (default); *skal* + infinitive (plans, arrangements); *vil* + infinitive (intention; formal prediction); *kommer til at* + infinitive (prediction, what will happen regardless of will); *bliver* for future states [I].
- **Use:** Danish has no future tense; the choice expresses plan, intention or prediction.
- **Pitfalls:** en speakers use *vil* as a neutral "will". es, pt-BR and fr speakers look for a future tense and over-use *vil* or *skal* where the present is normal. zh-Hans and hi speakers mark future with a time word (close to Danish) but miss *kommer til at*.
- **Teach and prove:** Contrast chart (plan, intention, prediction). Items: choose-the-form in a calendar scene, typed fill-blank, Say-it plans. One productive use = a fitting future expression for the meaning asked.
- **Sources:** DCG, chapter on verbs: future time [I].

### `adjective-definite-form`
- **Form:** *den*/*det*/*de* + adjective in *-e* + noun without the definite suffix: *den store bil*, *det store hus*, *de store biler*. The same *-e* form after possessives and genitives (*min nye bil*). *lille* stays *lille* in the singular, plural *små* [I]. No double definiteness (unlike Norwegian and Swedish).
- **Use:** Definite noun phrases with an adjective; describing known people and things.
- **Pitfalls:** Learners keep the suffix as well (*den store bilen*), especially those who know Norwegian or Swedish. en, es, pt-BR and fr speakers forget the *-e*. zh-Hans and hi speakers omit the article.
- **Teach and prove:** Three-way table (indefinite, definite without adjective, definite with adjective). Items: transform, typed fill-blank, choose-the-form. One productive use = a correct *den/det/de* + adjective *-e* + bare noun phrase.
- **Sources:** DCG, chapter on adjectives: definite form [I]; GDS, the definite article [I].

### `comparative-superlative`
- **Form:** *-ere* and *-est* (*billig*, *billigere*, *billigst*; definite *den billigste*). Long adjectives, participles and adjectives in *-sk* take *mere*/*mest* (*mere praktisk*) [I]. Irregular: *god*, *bedre*, *bedst*; *dårlig*, *værre*, *værst*; *gammel*, *ældre*, *ældst*; *ung*, *yngre*, *yngst*; *stor*, *større*, *størst*; *lille*, *mindre*, *mindst*; *lang*, *længere*, *længst*; *mange*, *flere*, *flest*; *meget*, *mere*, *mest*; *få*, *færre* [I]. *end* = than; *lige så … som* = as … as.
- **Use:** Comparing prices, people, places.
- **Pitfalls:** es, pt-BR and fr speakers use *mere* with every adjective (*más*, *mais*, *plus*). en speakers have a close match. zh-Hans (*bǐ*) and hi (*se* … *zyādā*) speakers use a comparison word without morphology [I]. All regularise *god* and *gammel*.
- **Teach and prove:** Three-form cards; items: transform, typed fill-blank with *end*, choose-the-form. One productive use = a correct comparative or superlative form in context.
- **Sources:** DCG, chapter on adjectives: comparison [I].

### `subordinate-clause-order`
- **Form:** Subordinators *at*, *fordi*, *hvis*, *når*, *da*, *om*, *selvom*, *mens*, *før*: conjunction + subject + (sentence adverbial) + finite verb + rest; no inversion inside. A fronted subordinate clause fills the first position, so the main clause starts with its verb [I].
- **Use:** Reasons, conditions, reported content, times.
- **Pitfalls:** All learners invert inside the clause after training on V2, or forget the inversion in the main clause after a fronted clause (en, es, pt-BR, fr, zh-Hans). hi speakers may push the verb to the end [I].
- **Teach and prove:** Field model for subordinate clauses next to the main-clause model. Items: tile ordering, join two sentences with a subordinator, transform (front the clause). One productive use = a subordinate clause plus main clause with both orders correct.
- **Sources:** DCG, chapter on word order [I]; GDS, *sætningsskema* for subordinate clauses [I].

### `sentence-adverbial-placement`
- **Form:** Sentence adverbials *ikke*, *altid*, *aldrig*, *også*, *nok*, *gerne*, *bare*, *jo*: in a main clause after the finite verb (and after an inverted subject); in a subordinate clause before the finite verb [I].
- **Use:** The single most frequent word-order decision in Danish; the subordinate placement is the most persistent learner error [V-doc: map A2 placement].
- **Pitfalls:** en speakers put *altid* or *også* between subject and verb in main clauses. All learners put *ikke* after the verb in subordinate clauses by analogy with main clauses.
- **Teach and prove:** Paired field charts. Items: tile ordering, transform main to subordinate clause, typed fill-blank. One productive use = a sentence adverbial correctly placed in a subordinate clause.
- **Sources:** GDS, the field model [I]; DCG, adverbials [I]; placement note [V-doc: docs/curriculum/da.md, A2 placement].

### `particle-verbs`
- **Form:** Verb + stressed particle with its own meaning: *stå op*, *finde ud af*, *komme ind*, *tage på*, *tage af*, *slå op*, *give op*. The particle carries the stress and the verb loses it (`unit-accent-and-rhythm`). An object, pronoun or short noun phrase, normally comes between verb and particle in Danish (verb + object + particle); a long object may follow the particle [I].
- **Use:** Among the most frequent verbs of speech.
- **Pitfalls:** es, pt-BR, fr, hi and zh-Hans speakers have no particle verbs and translate literally or drop the particle. en speakers have particle verbs (positive) but put a noun object after the particle by English habit [I].
- **Teach and prove:** Each particle verb is its own vocabulary card with stress marked. Items: choose the particle, tile ordering with a pronoun object, typed fill-blank. One productive use = a particle verb with correct particle and placement.
- **Sources:** DCG, chapter on verbs: particle verbs [I]; GDS, particle placement [I].

### `reflexive-verbs`
- **Form:** Reflexive pronouns *mig*, *dig*, *sig*, *os*, *jer*, *sig*; *sig* only in the third person (and with *man*). Frequent verbs: *sætte sig*, *lægge sig*, *glæde sig til*, *skynde sig*, *føle sig*, *vaske sig*, *klæde sig på* [I]. The reciprocal pronoun *hinanden* (each other) is the default reciprocal for most verbs; a few verbs use the reciprocal *-s* form instead (*mødes*, *ses*; `s-verbs`) [I].
- **Use:** Everyday routine and feelings.
- **Pitfalls:** en, zh-Hans and hi speakers omit the pronoun. fr, es and pt-BR speakers have reflexives (positive) but their verb sets differ, and they may use *sig* for every person (from *se*). Object shift (A2) applies to the reflexive. es, pt-BR and fr speakers use the reflexive (*se*, *sig*) for "each other" where Danish uses *hinanden* [I].
- **Teach and prove:** Verb cards with the pronoun slot; items: choose the pronoun, typed fill-blank, choose *sig* or *hinanden*. One productive use = a reflexive verb with the correct pronoun.
- **Sources:** DCG, chapter on pronouns: reflexive [I].

### `reflexive-possessive-sin`
- **Form:** *sin*/*sit*/*sine* for something owned by the third-person singular subject of the same clause, against *hans*/*hendes* for someone else's. It never stands in the subject itself. With a plural subject, standard Danish uses *deres*, not *sin* (unlike Norwegian and Swedish) [I].
- **Use:** Disambiguating "his own" from "his (another's)".
- **Pitfalls:** en, es (*su*), pt-BR (*seu*) and fr (*son*) speakers use *hans*/*hendes* throughout. hi speakers have reflexive *apnā*, a positive transfer, but extend it to first and second person [I]. Learners put *sin* in the subject or use it with a plural subject.
- **Teach and prove:** Picture pairs (own or another's). Items: choose *sin*/*hans*, typed fill-blank. One productive use = a correct choice in a third-person sentence.
- **Sources:** DCG, chapter on pronouns: reflexive possessive [I]; plural-subject rule [I].

### `s-verbs`
- **Form:** Verbs always in *-s*: *synes* (past *syntes*), *findes*, *lykkes* (past *lykkedes*), *mødes*, *ses*, *skændes*, *slås* [I]. Present has no extra *-r*. *lykkes* is impersonal with *det* [I].
- **Use:** Opinion, existence, success, reciprocal actions. *synes* (personal opinion or experience) against *tror* (belief about a fact) and *mener* (considered stance).
- **Pitfalls:** en, es, fr and pt-BR speakers use *tror* for every "think" (*think*, *creer*/*pensar*, *penser*, *pensar*); pt-BR *achar* matches *synes* (positive) [I]. All learners add *-r* or conjugate like normal verbs. Confusion with the s-passive (B1).
- **Teach and prove:** The *synes*/*tror*/*mener* contrast as a scene set. Items: choose-the-verb, typed fill-blank. One productive use = the right "think" verb for an opinion or a belief.
- **Sources:** DCG, chapter on verbs: deponent and reciprocal verbs [I].

### `demonstratives-spoken`
- **Form:** Speech: *den her*, *det her*, *de her* (this, these) and *den der*, *det der*, *de der* (that, those), followed by the noun without the definite suffix [I]. Writing: *denne*, *dette*, *disse*, and stressed *den*/*det*/*de*.
- **Use:** Pointing and referring in conversation; the written forms are recognised.
- **Pitfalls:** en speakers use *denne* in speech (stiff, the LLM failure mode too). Learners add the definite suffix after *den her*. es and pt-BR three-way systems map onto two Danish forms.
- **Teach and prove:** Pointing scenes. Items: choose-the-form by register, typed fill-blank. One productive use = a spoken demonstrative with a bare noun in a scene.
- **Sources:** DCG, demonstratives [I]; spoken usage [I]; LLM failure [V-doc: docs/languages/da.md §5].

### `genitive-s`
- **Form:** *-s* with no apostrophe (*Peters*, *bilens*); after *s*, *x*, *z* an apostrophe only (*Lars'*) [I]. The owned noun takes no definite suffix.
- **Use:** Possession by people and things.
- **Pitfalls:** en speakers write an apostrophe. es, pt-BR and fr speakers use an *af*-phrase. All add the suffix to the owned noun.
- **Teach and prove:** Items: transform, typed fill-blank, spelling choice. One productive use = a correct *-s* genitive with a bare owned noun.
- **Sources:** DCG, nouns: genitive [I]; RO apostrophe rule [I].

### `man-and-indefinite-pronouns`
- **Form:** *man* (one; object *en*, possessive *ens*), *nogen* (someone, anyone), *noget* (something), *nogle* (some, plural; pronounced like *nogen*) [I], *ingen*, *intet*, *alle*, *alt*.
- **Use:** General statements, instructions and signs; generic *du* also occurs in speech [I].
- **Pitfalls:** fr speakers have *on* (positive). es speakers use a reflexive *se* construction instead. *man* and *mand* confused in spelling. *nogle*/*nogen* spelling confused, as by natives.
- **Teach and prove:** Items: choose-the-form, typed fill-blank in instructions. One productive use = a correct indefinite pronoun in context.
- **Sources:** DCG, indefinite pronouns [I].

### `adverbs-of-motion-and-place`
- **Form:** Pairs: *hjem*/*hjemme*, *ud*/*ude*, *ind*/*inde*, *op*/*oppe*, *ned*/*nede*, *over*/*ovre*, *hen*/*henne*, *bort*/*borte* [I]. Short form with motion, *-e* form for location.
- **Use:** *gå hjem* against *være hjemme*.
- **Pitfalls:** All learners; en has one form; es, pt-BR and fr distinguish by preposition (a conceptual help).
- **Teach and prove:** Movement or location pictures; choose-the-form. One productive use = the correct form for motion or location.
- **Sources:** DCG, adverbs [I].

### `time-expressions`
- **Form:** *for* + time + *siden* (ago), *i* + period (duration), *om* + period (in, from now), *på* + period (time taken), *siden* + point (since, with the perfect); *i går*, *i morgen*, *i morges*, *i aftes* [I].
- **Use:** Placing events in time.
- **Pitfalls:** en speakers use *i* for "in two days" (Danish *om*). es (*hace*), pt-BR (*há*) and fr (*il y a*) speakers calque with *gør*, *har* or *der er*. hi speakers place *pahle* after the period and may forget *for* [I]. zh-Hans speakers similar (*qián*).
- **Teach and prove:** Timeline items; choose-the-preposition; typed fill-blank. One productive use = a correct time expression.
- **Sources:** DCG, prepositions of time [I].

### `modal-past-and-polite-forms`
- **Form:** Past modals *kunne*, *ville*, *skulle*, *måtte*, plus *burde* and *turde*; they are also the infinitives (*at kunne*). Polite chunks: *kunne du* + infinitive, *vil du ikke* + infinitive, *må jeg (godt) få* + item, *jeg skal have* + item at a counter [I].
- **Use:** Past ability, intention and obligation; politeness, where the past form or a negative question softens a request; *skulle* for advice and for plans seen from the past [I]. Hearsay *skulle* (reports) is B2 (`modal-perfect-hearsay`).
- **Pitfalls:** en speakers map "would" only to *ville* and read *vil du ikke* as a negative rather than a polite request. es, pt-BR and fr speakers look for a conditional mood. zh-Hans and hi speakers rely on particles or honorific forms for politeness and produce bare present modals [I].
- **Teach and prove:** Present a politeness ladder (imperative, present modal, past modal, negative question). Items: transform a request up the ladder, choose-the-form, scene target (asking a favour). One productive use = a past modal used correctly for past meaning or for a polite request.
- **Sources:** DCG, chapter on verbs: modal verbs [I]; politeness use [I].

### `posture-verbs`
- **Form:** Position: *ligge* (*lå*, *ligget*), *stå* (*stod*, *stået*), *sidde* (*sad*, *siddet*). Placing: *lægge* (*lagde*, *lagt*), *stille* (*stillede*, *stillet*), *sætte* (*satte*, *sat*) [I].
- **Use:** Saying where things and people are, often where English uses "be": flat things and towns *ligger*, upright things *står*, things that are fixed in or on something *sidder*; written text *står* in a document [I]. The placing verbs follow the same shapes (lay down, stand up, put into).
- **Pitfalls:** en, es, pt-BR, fr, zh-Hans and hi speakers use *være* everywhere (understood but unidiomatic) [I]. All learners confuse *ligge* and *lægge* (natives do too in writing) and *stille* versus *sætte*.
- **Teach and prove:** Picture sets by shape and position. Items: choose-the-verb, typed fill-blank, transform position to placing. One productive use = a correct position or placing verb for a pictured object.
- **Sources:** DCG, chapter on verbs: verbs of position [I].

### `progressive-periphrases`
- **Form:** *være ved at* + infinitive; *være i gang med* (+ *at* + infinitive or a noun); a position or motion verb + *og* + main verb, both in the same tense (*sidder og*, *står og*, *ligger og*, *går og*; past *sad og*) [I]. *være ved at* can also mean "be about to" [I].
- **Use:** Danish has no progressive tense; the plain present usually suffices, and a periphrasis is used to stress that an action is under way or to say what someone is doing in a position.
- **Pitfalls:** en speakers build *er* + verb or an *-ende* form; es and pt-BR speakers calque *estar* + gerund the same way; hi (*rahā hai*) and zh-Hans (*zài*) speakers look for one marker. Learners mix tenses across *og* (*sad og læser*).
- **Teach and prove:** Picture scenes of ongoing action. Items: choose the periphrasis, transform, Say-it describing a picture. One productive use = a correct periphrasis with matching tenses.
- **Sources:** DCG, expressing aspect [I]; GDS, pseudo-coordination [I].

### `adverb-formation-t`
- **Form:** Manner adverbs = adjective + *-t*, identical to the neuter adjective (*hurtig*, *hurtigt*; *langsom*, *langsomt*; *god*, *godt*). Adjectives that take no *-t* (in *-sk*, in *-t*, indeclinables; `adjective-irregularities`) use the bare form [I]. Many frequent adverbs are not derived (*meget*, *lidt*, *gerne*, *ofte*).
- **Use:** Describing how something is done; *godt* as "well".
- **Pitfalls:** en speakers drop the *-t*. es, pt-BR and fr speakers look for a suffix like *-mente*/*-ment*. hi speakers use a postposition (*se*) pattern and zh-Hans speakers a particle (*de*), and may leave the adjective unchanged [I].
- **Teach and prove:** Items: transform adjective to adverb, typed fill-blank, choose adjective or adverb. One productive use = a correct *-t* adverb in context.
- **Sources:** DCG, chapter on adverbs: formation [I].

### `quantifiers-meget-mange`
- **Form:** *meget* (much; with mass nouns) and *mange* (many; with plurals); *lidt* (a little) and *få* (few); comparatives *mere* (mass) and *flere* (count); *nogle* (some, plural) and *nogen* (any, in questions and negatives; also "some" for people), pronounced alike [I]; *hver* (common) and *hvert* (neuter); *begge*, *alle*; *al*/*alt* with mass nouns [I].
- **Use:** Quantities in shopping, cooking and description. *meget* is also "very" before adjectives.
- **Pitfalls:** en speakers use *mere* for plurals ("more books"). fr (*beaucoup de*), es (*mucho*) and pt-BR (*muito*) speakers use one word root for both. zh-Hans speakers use one word (*duō*) [I]. *få* (few) is confused with the verb *få*.
- **Teach and prove:** Count/mass sorting, then choose-the-form and typed fill-blank. One productive use = a correct quantifier for a count or mass noun.
- **Sources:** DCG, chapter on pronouns and quantifiers [I].

### `necessity-and-prohibition`
- **Form:** *skal* (must, by rule or arrangement), *må* (may; in some contexts must), *må ikke* (must not, prohibition), *behøver ikke* (*at*) (need not), *være nødt til at* (have to, necessity) [I].
- **Use:** Rules, signs, instructions and permissions; *må ikke* on signs is a ban, not an absence of obligation.
- **Pitfalls:** en speakers read *må* only as "may" and miss its "must" sense, and confuse *behøver ikke* (need not) with *må ikke* (must not) [I]. en, es (*tener que*), pt-BR (*ter que*) and fr (*avoir à*) speakers calque "have to" with *have at*. hi speakers use a dative construction (*mujhe … hai*) and may avoid a personal subject [I].
- **Teach and prove:** Sign and rule scenes. Items: choose *må ikke*/*behøver ikke*, typed fill-blank, translate a rule. One productive use = a correct necessity, prohibition or no-need form.
- **Sources:** DCG, chapter on verbs: modal verbs [I].

### `relative-clauses-som-der`
- **Form:** *som* for subject or object; *der* for subject only; the object *som* may be left out; a preposition goes to the end of the clause (stranding), since *som* and *der* cannot follow a preposition. Subordinate order inside, with *ikke* before the verb [I].
- **Use:** Defining people and things after the noun; A2 since the review resolution, because A2 descriptions and short texts need it (*som* rank 36, *der* rank 19 in the pinned frequency list [V computed, frequency/da.md pin]). *hvor* for places and *hvis* for possession are B2 (`advanced-relatives`).
- **Pitfalls:** en speakers use *hvem* and *hvad* as relatives (from "who", "which"). fr speakers split *qui*/*que* and look for two forms; es and pt-BR *que* maps to *som* (positive). zh-Hans and hi speakers put the modifier before the noun or use correlatives (*jo … vo*) [I]. Learners put *der* in object position.
- **Teach and prove:** Combine-two-sentences items; choose *som*/*der*/nothing; tile ordering with stranded prepositions. One productive use = a relative clause with a correct relative word (or omission) and order.
- **Sources:** DCG, relative clauses [I]; GDS [I].

### `object-shift`
- **Form:** An unstressed pronoun object (including a reflexive) moves in front of *ikke* and other sentence adverbials when the main verb is the only verb in a main clause; it does not move when there is an auxiliary or modal, or in a subordinate clause; full noun objects never move [I].
- **Use:** Natural word order with pronouns; *ikke* + stressed pronoun is possible for contrast [I]. A2 since the review resolution: A1–A2 items with a pronoun object and *ikke* need the rule.
- **Pitfalls:** All learners put *ikke* before the pronoun everywhere, or shift the pronoun past an auxiliary. en speakers, whose order happens to match with "not" after auxiliaries, are confused by the simple-tense case.
- **Teach and prove:** Field-model items; tile ordering in simple and compound tenses; choose-the-order. One productive use = correct pronoun-and-*ikke* order in a simple tense.
- **Sources:** GDS, object shift [I]; DCG [I].

### `adjective-irregularities`
- **Form:** *lille* (singular, both genders and definite), *små* (plural); adjectives in *-el*, *-en*, *-er* drop the *e* before *-e* (*gammel*, *gamle*; *sikker*, *sikre*); adjectives in *-sk* (mostly) and *-t* take no *-t* (*dansk*, *sort*) [I]; adjectives in a stressed vowel take *-t* (*nyt*, *blåt*) and may omit *-e* (*blå*) [I]; indeclinables *lilla*, *orange*, *moderne*, *stille*, *gratis*, *fælles* [I].
- **Use:** Correct agreement with frequent adjectives. A2 since the review resolution: the most frequent irregulars (*små*, *gamle*, *sort*, *lilla*, nationality adjectives in *-sk*) are met at A1 as whole forms (`common-adjectives`, `colors-vocab`, `introducing-yourself`), and the rule is taught here.
- **Pitfalls:** All learners over-apply *-t* and *-e*. Learners say *lille* in the plural.
- **Teach and prove:** Exceptions as sets; transform and fill-blank. One productive use = a correct form of an irregular adjective.
- **Sources:** DCG, adjective inflection [I]; RO forms [I].

### `da-vs-naar`
- **Form:** *da* = when, for one event in the past; *når* = when(ever), for repeated events in any tense and for single events in the present or future [I]. *da* also means "as, since" (`causal-concessive-result`) and is a modal particle (`modal-particles`).
- **Use:** Time clauses with subordinate order. A2 since the review resolution: past narratives (`telling-what-you-did`) need the single-event *da*.
- **Pitfalls:** en, es (*cuando*), pt-BR (*quando*), fr (*quand*), hi (*jab*) and zh-Hans (*de shíhou*) speakers all have one word and choose by chance [I].
- **Teach and prove:** Timeline items: one-off or repeated, past or not. Items: choose *da*/*når*, typed fill-blank. One productive use = the correct choice in a time clause.
- **Sources:** DCG, temporal conjunctions [I].
### `shopping-money-vocab`
- **Form:** *et tilbud* (offer), *udsalg*, *rabat*, *en pose*, *en kasse* (till), *en bon*/*kvittering*, *pant* (bottle and can deposit), *kontant*, *kort*, mobile payment, *en størrelse*, *prisen*; A2 band [I].
- **Use:** Shops and supermarkets, deposits returned at machines, paying.
- **Pitfalls:** en speakers read *billet* as "bill" (it is a ticket) and look for "bill" (*regning*, *seddel* for a banknote) [I]. *tilbud* also means "offer" in a job sense.
- **Teach and prove:** Supermarket scene; picture match and typed fill-blank. One productive use = a shopping word used correctly in a scene.
- **Sources:** CEFR topic [V-doc: docs/curriculum/can-do.md]; Danish items [I].

### `travel-transport-vocab`
- **Form:** *et tog*, *en bus*, *metroen*, *S-tog*, *en cykel*, *en cykelsti*, *en billet*, *et rejsekort* (travel card, check in and out) [I], *et spor*/*en perron*, *afgang*, *ankomst*, *forsinket*, *aflyst*; A2 band.
- **Use:** Tickets, platforms, announcements, cycling.
- **Pitfalls:** *gå* versus *køre* (`confusable-verb-pairs`); transport takes *med* (*med toget*). Announcement Danish is fast and reduced.
- **Teach and prove:** Listening to announcement-style audio; picture match. One productive use = a transport word with correct chunk in a scene.
- **Sources:** CEFR topic [V-doc]; Danish items [I].

### `health-vocab`
- **Form:** *syg*, *feber*, *hoste*, *forkølet*, *have ondt i* + body part, *hovedpine*, *en læge*, *egen læge*, *telefontid* (doctor's phone hour), *et apotek*, *en recept*, *melde sig syg*, *det gule sundhedskort* [I], *skadestuen*.
- **Use:** Calling the doctor, the pharmacy, calling in sick.
- **Pitfalls:** es and pt-BR speakers calque *me duele* with a verb for "hurt"; *ondt i* takes *i*. en speakers miss *telefontid* as a concept.
- **Teach and prove:** Doctor's phone scene; typed fill-blank. One productive use = describing a symptom with *have ondt i*.
- **Sources:** CEFR; DU [I].

### `daily-routine-vocab`
- **Form:** *vågne*, *stå op*, *gå i bad*, *børste tænder*, *klæde sig på*, *spise morgenmad*, *tage på arbejde*, *komme hjem*, *lave mad*, *gå i seng*, *falde i søvn* [I].
- **Use:** Describing a typical day.
- **Pitfalls:** fr and es speakers use reflexive *rejse sig* for "get up" (it means stand up from sitting) [I]; particles dropped.
- **Teach and prove:** Day-timeline pictures; Say-it. One productive use = a routine verb with its particle or reflexive.
- **Sources:** CEFR [V-doc]; forms [I].

### `leisure-sports-vocab`
- **Form:** *fritid*, *en forening*, *en klub*, *fodbold*, *håndbold*, *svømning*, *cykling*, *løbe*, *dyrke sport*/*motion*, *spille* (games, instruments, ball sports), *lege* (children's play), *gå i biografen* [I].
- **Use:** Hobbies, clubs and associations.
- **Pitfalls:** *spille* versus *lege* for "play"; *dyrke* with sport (literally "cultivate") surprises everyone.
- **Teach and prove:** Picture match; choose *spille*/*lege*. One productive use = a hobby chunk used correctly.
- **Sources:** CEFR [V-doc]; collocations [I].

### `describing-people`
- **Form:** *høj*, *lav* (short in height), *tynd*, *slank*, *tyk* (blunt), *lyst*/*mørkt hår*, *briller*, *skæg*; character *sød*, *rar*, *flink*, *sjov*, *venlig*, *genert*, *doven*, *ærlig* [I].
- **Use:** Appearance and personality.
- **Pitfalls:** *kort* is not used for people's height (*lav*) [I]; *tyk* is rude; *sød* is nice as well as sweet.
- **Teach and prove:** Picture descriptions with definite adjectives. One productive use = a correct description with adjective form.
- **Sources:** CEFR [V-doc]; usage [I].

### `feelings-vocab`
- **Form:** *glad*, *ked af det* (sad), *vred*, *sur*, *træt*, *bange* (*for*), *nervøs*, *stresset*, *forelsket*, *glæde sig til*, *kede sig*, *føle sig* [I].
- **Use:** Saying how you feel.
- **Pitfalls:** *kede sig* (be bored) versus *være ked af det* (be sad) [I]. es, pt-BR and fr speakers calque "have fear" with *have*.
- **Teach and prove:** Emotion pictures; choose-the-form. One productive use = a feeling word used correctly.
- **Sources:** CEFR [V-doc]; forms [I].

### `nature-and-animals-vocab`
- **Form:** *en kyst*, *en strand*, *et hav* (sea), *en sø* (lake), *en skov*, *en mark*, *en ø*/*øer*, animals *en hund*, *en kat*, *en ko*/*køer*, *en hest*, *en gris*, *et får*/*får*, *en fugl*, *en fisk*/*fisk* [I].
- **Use:** Landscape and animals.
- **Pitfalls:** en speakers read *sø* as "sea" (it is a lake) [I]; irregular and zero plurals.
- **Teach and prove:** Picture match with plurals. One productive use = correct nature word with plural.
- **Sources:** CEFR [V-doc]; forms [I].

### `confusable-verb-pairs`
- **Form:** *vide* (know a fact; *ved*, *vidste*), *kende* (know a person or place), *kunne* (know a language or skill); *gå* (walk) versus *køre* (go by vehicle); *bo* (live somewhere) versus *leve* (be alive); *tage*, *hente* (fetch), *bringe* (deliver); *lægge*/*stille*/*sætte* [I]. *være* (be) against *blive* (become); *blive* also means stay (against *bo*, live somewhere) and is the passive and future-state auxiliary (`blive-passive`, `future-expressions`) [I].
- **Use:** High-frequency verbs where one learner word maps to several.
- **Pitfalls:** fr (*savoir*/*connaître*), es (*saber*/*conocer*), pt-BR (*saber*/*conhecer*) and zh-Hans (*zhīdào*/*rènshi*) speakers have the vide/kende split (positive). en and hi speakers do not. en speakers say *gå* for any going. Learners use *være* where a change of state needs *blive*; en speakers miss the "stay" sense of *blive* [I].
- **Teach and prove:** Contrast scenes; choose-the-verb (including *være*/*blive* and *blive*/*bo*). One productive use = the correct verb in a contrast item.
- **Sources:** DCG [I].

### `schwa-and-reduced-endings`
- **Form:** Unstressed *e* (schwa) is weak and often merges with a neighbouring *r*, *d*, *n* or *l*, or disappears, so the endings *-e*, *-er*, *-en*, *-et*, *-ene* and *-ede* can sound very alike; the past *-ede* can sound close to the infinitive *-e* [I]. Detailed transcriptions are in the phonology file.
- **Use:** A listening target: the learner identifies tense, number and definiteness from context and from neighbouring words rather than from the ending alone.
- **Pitfalls:** All learners expect each written ending to be audible. es, pt-BR, hi and zh-Hans speakers, whose languages keep unstressed vowels clearer, over-articulate endings (understood, but unnatural); fr speakers partly drop *e*-sounds already (a partial positive).
- **Teach and prove:** Listening: choose the written form for a heard word in a phrase (past or present, singular or plural). Say-it practice for imitation. Pronunciation is practice only, outside level-up (D8).
- **Sources:** PHON (Grønnum; Basbøll), schwa assimilation [I]; scoring policy [V-doc: docs/curriculum/da.md §4].

### `soft-g-and-v`
- **Form:** After a vowel, *g* and *v* usually become glides that form diphthongs: *g* after a back vowel and *v* become a *u*-like glide (*bog*, *hav*), *g* after a front vowel an *i*-like glide (*mig*, *regn*); in some frequent words *g* is silent (*pige*, *sige*, *kage*) [I]. Initial *g* and *v* are stops and fricatives as expected.
- **Use:** Recognising and reading aloud frequent words; part of the spelling-to-sound system.
- **Pitfalls:** All learners pronounce a hard *g* after vowels. es speakers, whose language merges *b* and *v*, may turn post-vocalic *v* into a *b*-like sound [I]; pt-BR speakers keep a full fricative [v] instead of the glide [w] [I]; hi speakers, who have one *v*/*w* sound, have a partial positive for the *v* glide [V-doc: contrast notes].
- **Teach and prove:** Word lists grouped by pattern; listening match and Say-it with feedback. Practice only.
- **Sources:** PHON, consonant lenition and diphthongs [I]; contrast notes [V-doc: docs/curriculum/da.md §5].

### `vowel-length-and-double-consonants`
- **Form:** Long and short vowels contrast in stressed syllables. In spelling, a double consonant after a vowel (in inflected forms such as *katten*, *bussen*) marks the vowel as short; a single consonant between vowels usually goes with a long vowel; at word end the spelling is often ambiguous [I].
- **Use:** Distinguishing words and spelling inflected forms correctly (`definite-suffix` doubling).
- **Pitfalls:** es, pt-BR, fr and zh-Hans speakers do not use vowel length to separate words and ignore it [I]. hi speakers have long and short vowels (a partial positive). In writing, all learners forget to double the consonant.
- **Teach and prove:** Listening pairs (long or short); dictation of inflected forms. Length is scorable "with care" per the map. Practice only.
- **Sources:** PHON, vowel length [I]; RO spelling [I]; scoring [V-doc: docs/curriculum/da.md §4].

### `stoed-minimal-pairs`
- **Form:** Pairs separated mainly by stød: *hun* (she) and *hund* (dog), *man* (one) and *mand* (man); some noun-verb pairs such as *maler* (painter) and *maler* (paints) [I]. The pair list for content comes from the phonology file.
- **Use:** Recognising the word in context; context almost always disambiguates, so the goal is noticing, not production.
- **Pitfalls:** zh-Hans speakers may interpret stød as a tone and over-produce it; es, pt-BR, fr, hi and en speakers do not perceive it at first. Regional speakers without stød are correct, so imitation is never graded.
- **Teach and prove:** Recognition only: picture choice for heard members of a pair; imitation encouraged with feedback, not graded. Practice only.
- **Sources:** PHON, stød [I]; policy [V-doc: docs/curriculum/da.md §4].

### `everyday-connectors`
- **Form:** Coordinating *og*, *men*, *eller*, *for* (main-clause order after them); subordinating *fordi*, *da* (as, since) (subordinate order, `subordinate-clause-order`); *så*, which as a conjunction "so, therefore" is followed by subject-verb order and as an adverb "then" takes the first position and causes inversion [I]. Correlatives: *både* … *og* (both … and), *enten* … *eller* (either … or), *hverken* … *eller* (neither … nor); a fronted *enten* can take inversion [I].
- **Use:** Linking simple sentences in speech and short texts.
- **Pitfalls:** All learners invert after *og* and *men*, or treat *fordi* like *for*. en speakers do not notice the two kinds of *så*. es, pt-BR and fr speakers have one-to-one equivalents in meaning (positive) but no word-order cue. en speakers build "neither" with *ikke* instead of *hverken* … *eller* [I].
- **Teach and prove:** Sort connectors into "no change", "subordinate order" and "inversion". Items: join two clauses with a given connector (tiles), choose the connector, typed fill-blank, join two items with a correlative. One productive use = two clauses joined with the correct order for the connector.
- **Sources:** DCG, chapter on conjunctions [I]; *så* double use [I].

### `invitations-and-arrangements`
- **Form:** Chunk frames with an open slot: *har du lyst til at* + infinitive, *skal vi* + infinitive, the come-along question *vil* + *du* + *med*; accepting with *gerne* (alone or after *vil*); declining with *desværre* plus a reason with *for* or *fordi*; times with *på* + day, *klokken* + time, *i næste uge* [I].
- **Use:** Inviting, accepting, declining and fixing a time; Danes often plan social meetings well ahead and use calendars for friends too [I].
- **Pitfalls:** en speakers translate "do you want to" literally with *vil du*, which is fine but *har du lyst til* is more natural for invitations [I]. es, pt-BR and hi speakers may treat a spontaneous invitation as normal and a vague "maybe" as yes; a non-committal reply in Danish often means no [I].
- **Teach and prove:** Scene target: arrange a meeting in a chat. Items: choose the reply, typed chat turn, Say-it. One productive use = an invitation, acceptance or reasoned refusal with a time chunk in a scene.
- **Sources:** CEFR [V-doc: docs/curriculum/can-do.md]; cultural note [I].

### `online-transactions`
- **Form:** Interface words: *log ind*, *log ud*, *bekræft*, *kurv*, *betaling*, *kvittering*, *ordrebekræftelse*, *book*/*bestil*, *afbestil*, *opret en bruger*, *adgangskode*; MitID as the national digital ID (it replaced NemID) [I].
- **Use:** Booking, ordering, registering and logging in.
- **Pitfalls:** *bestille* (order, book) versus *afbestille* (cancel); en speakers expect English labels and are thrown by Danish ones; the loan *booke* is accepted colloquially [I].
- **Teach and prove:** Simulated screens; items: choose the button for a task, typed form fields. One productive use = completing a simulated booking step correctly.
- **Sources:** CEFR as French D9 [V-doc: docs/curriculum/da.md, A2 table]; MitID [I].

### `relaying-the-main-point`
- **Form:** Reporting frames *der står, at* (for written notices), *han siger, at*, *de skriver, at*, followed by subordinate-clause order with sentence adverbials before the verb [I].
- **Use:** Passing on the gist of a notice, message or announcement to someone else.
- **Pitfalls:** All learners keep main-clause order after *at* (*ikke* after the verb). en speakers drop *at* (Danish allows dropping it in speech, but it is taught in writing) [I]. hi and zh-Hans speakers relay as direct speech.
- **Teach and prove:** Mediation items: read a short notice, relay the point in one sentence (typed or spoken; target language as the item says). One productive use = a correct *at*-clause carrying the main point.
- **Sources:** CEFR as French D9 [V-doc]; DCG, *at*-clauses [I].

### `group-task-language`
- **Form:** Opinion question frame *hvad* + *synes* + subject; *skal vi* + infinitive; *lad os* + infinitive; *jeg kan tage* + task; *god idé*; *enig*; agreeing with *fint* ("fine by me"); asking who does which part with *hvem* + *gøre* + *hvad* [I].
- **Use:** Suggesting, agreeing and dividing up a practical task with others.
- **Pitfalls:** *lad os* (let's) confused with *lad være* (don't) [I]. en, es and fr speakers use *tror* for opinion questions (`s-verbs`). Very direct instructions can sound bossy in a group of equals [I].
- **Teach and prove:** Scene target: plan a shared task in chat or voice. Items: choose the suggestion form, typed turn. One productive use = a suggestion or division of a task with a correct chunk.
- **Sources:** CEFR as French D9 [V-doc]; chunks [I].

### `telling-what-you-did`
- **Form:** Past-tense sequences with time words *først*, *så*, *bagefter*, *til sidst*, *i går*, *i weekenden*, each fronted with inversion [I].
- **Use:** Short narratives about the weekend, a trip or work.
- **Pitfalls:** fr and pt-BR speakers use the perfect throughout (`preterite-vs-perfect`). All learners forget inversion after *så* and *bagefter*. zh-Hans and hi speakers drop tense marking after the first verb. Learners use *når* for a single past event where Danish needs *da* (`da-vs-naar`, A2).
- **Teach and prove:** Picture-story prompts; typed or spoken short narrative graded per clause. One productive use = a past clause with a fronted time word and correct inversion.
- **Sources:** CEFR [V-doc: docs/curriculum/can-do.md]; DCG, word order [I].

### `polite-requests`
- **Form:** *kunne du* + infinitive, *vil du (ikke)* + infinitive, *må jeg (godt) få*, *jeg vil gerne have*, with *lige* (`softening-with-lige-and-bare`); the written *venligst* belongs on signs and forms [I].
- **Use:** Requests to strangers, colleagues and staff; a question form replaces "please".
- **Pitfalls:** en, es, pt-BR, fr and hi speakers look for "please" and use *venligst* in speech [I]. Learners read *vil du ikke* as a negative. zh-Hans and hi speakers may produce bare imperatives that sound abrupt.
- **Teach and prove:** Politeness ladder; scene targets. One productive use = a softened request in a scene.
- **Sources:** CEFR [V-doc]; politeness forms [I].

### `informal-messages`
- **Form:** Openings *hej*, *hejsa*; closings *kh* (*kærlig hilsen*, to friends and family), *vh* (*venlig hilsen*), *mvh* (*med venlig hilsen*, more formal), *knus* (hug); *tak for i dag*, *ses*; English abbreviations and emoji are common [I].
- **Use:** Chats and short notes to friends.
- **Pitfalls:** *kh* to a manager is too intimate; *mvh* to a friend is cold [I]. Learners translate English letter openings ("Dear") into *Kære* in chats.
- **Teach and prove:** Choose the closing for a recipient; typed short message. One productive use = a message with a register-appropriate opening and closing.
- **Sources:** CEFR [V-doc]; conventions [I].

### `softening-with-lige-and-bare`
- **Form:** *lige* (just, for a moment) in requests (*kan du lige* + infinitive), *bare* (just, feel free) in permissions and offers (*bare* + imperative), *gerne* (gladly; *du må gerne*) [I].
- **Use:** Making requests and permissions friendly; without them a request can sound abrupt [V-doc: map A2 placement].
- **Pitfalls:** en speakers have "just" (partial positive) but omit it; es, pt-BR and fr speakers have no direct equivalent. zh-Hans (*yíxià*) and hi (*zarā*) have similar softeners, a positive transfer [I]. *lige* also means "straight, equal, exactly", and *bare* also "only" [I].
- **Teach and prove:** Pair items (abrupt versus softened), scene targets. One productive use = a request or permission with *lige*, *bare* or *gerne* correctly placed in the adverbial slot.
- **Sources:** DCG, modal adverbs [I]; placement *(judgement)* [V-doc: docs/curriculum/da.md, A2 placement].

## B1

### `s-passive`
- **Form:** Infinitive + *-s*: *sælges*, *spises*, *bruges*; the present has the same form (no *-r*); with modals *skal betales*, *kan købes*. The past (*-edes*, *-tes*: *solgtes*) exists but is rare in speech and is recognition-only [I].
- **Use:** Rules, instructions, signs, recipes, adverts and general statements where the doer does not matter; single past events prefer the *blive*-passive (`blive-passive`, `passive-choice` at B2).
- **Pitfalls:** All learners confuse s-passives with s-verbs (`s-verbs`), which are active. es, pt-BR and fr speakers calque a reflexive passive with *sig*. zh-Hans (*bèi*) and hi (*jānā* passive) speakers use one passive for everything [I].
- **Teach and prove:** Authentic-style sign and recipe frames (labels only). Items: transform active to s-passive, choose s-passive or *blive*-passive, typed fill-blank after a modal. One productive use = a correct present or modal s-passive typed or said; the past is recognition only.
- **Sources:** DCG, chapter on verbs: the passive [I]; GDS, passive [I]; past recognition-only policy [V-doc: docs/curriculum/da.md, header].

### `blive-passive`
- **Form:** *blive* (*bliver*, *blev*, *er blevet*) + past participle (*blev bygget*, *bliver hentet*); agent with *af*. *være* + participle describes a resulting state (*er lukket*) [I].
- **Use:** Events and processes, especially single events in the past and in news.
- **Pitfalls:** en speakers use *var* for "was built" (giving a state reading). es and pt-BR (*fue*, *foi* + participle) and fr (*a été*) speakers do the same [I]. Learners pick *ved* or *fra* for the agent.
- **Teach and prove:** Event versus state picture pairs. Items: transform active to passive, choose *blev*/*var*, typed fill-blank. One productive use = a correct *blive*-passive with participle (and *af* if an agent is given).
- **Sources:** DCG, the passive [I].

### `pluperfect`
- **Form:** *havde* + participle; *var* + participle with the verbs that take *er* in the perfect (*var gået*, *var kommet*) [I].
- **Use:** An event before another past event; often after *efter at* and in narratives (`temporal-conjunctions`).
- **Pitfalls:** es, pt-BR and fr speakers have a pluperfect (positive) but pt-BR speakers may prefer the simple past [I]. zh-Hans and hi speakers mark anteriority with words, not tense. All choose *havde* for *er*-verbs.
- **Teach and prove:** Timeline with two past events. Items: choose the tense, typed fill-blank, combine two events with *efter at*. One productive use = a correct pluperfect in a two-event context.
- **Sources:** DCG, compound tenses [I].

### `indirect-questions-and-speech`
- **Form:** Yes/no questions are reported with *om* (whether), open questions with the *hv*-word, both with subordinate order; when the *hv*-word is the subject, *der* is added (*hvem der*, *hvad der*) [I]. Reported statements with *at*; tense is usually shifted back after a past reporting verb [I].
- **Use:** Asking politely (*ved du, om* …), reporting what was said or asked.
- **Pitfalls:** en (*if*), es (*si*), pt-BR (*se*) and fr (*si*) speakers use *hvis* (conditional "if") instead of *om*. All learners keep question inversion inside the indirect question and forget *der* after subject *hvem*/*hvad*. zh-Hans and hi speakers report as direct speech.
- **Teach and prove:** Transform direct to indirect questions; choose *om*/*hvis*; tile ordering. One productive use = a correct indirect question (with *om* or a *hv*-word and subordinate order).
- **Sources:** DCG, indirect speech and questions [I].

### `hypothetical-conditionals`
- **Form:** *hvis* + past tense in the condition, *ville* + infinitive (or a past tense) in the main clause; *hvis bare* and *gid* for wishes [I].
- **Use:** Unreal present conditions, advice and wishes.
- **Pitfalls:** en speakers put *ville* in the *hvis*-clause ("if I would"). es and pt-BR speakers look for a subjunctive; fr speakers have *si* + imperfect (positive structure). zh-Hans and hi speakers mark unreality with words only [I].
- **Teach and prove:** Real versus unreal pairs. Items: transform, typed fill-blank, Say-it advice. One productive use = an unreal condition with past tense after *hvis* and a correct main clause.
- **Sources:** DCG, conditional clauses [I].

### `temporal-conjunctions`
- **Form:** *før*/*inden* (before), *efter at* (after; *efter* alone is a preposition, though speech often drops *at*) [I], *mens* (while), *indtil* (until), *siden* (since), *så snart* (as soon as). *efter at* + pluperfect when the main clause is in the past [I]. Future anteriority: *når* or *efter at* + present perfect for an action completed before a future one; the written *vil have* + participle future perfect is rare [I].
- **Use:** Ordering events in narratives and instructions.
- **Pitfalls:** All learners use *efter* without *at* in writing. *siden* (since) is confused with *for … siden* (ago). zh-Hans and hi speakers put the time clause after the main clause less often (positive for fronting) but miss inversion.
- **Teach and prove:** Combine events items; choose the conjunction; transform. One productive use = a time clause with the correct conjunction and tense sequence. Future anteriority: a typed fill-blank of the present perfect in a *når* or *efter at* clause about the future.
- **Sources:** DCG, temporal conjunctions [I].

### `causal-concessive-result`
- **Form:** *fordi* (because), *da* (as, since; known reason, often fronted), *for* (coordinating, written), *selvom* (even though; also written *selv om*) [I], *så* (so, result), *så at* (so that). All subordinators take subordinate order.
- **Use:** Reasons, concessions and results in speech and writing.
- **Pitfalls:** All learners use main order after *fordi* in writing; in speech natives often use main-clause order after *fordi* [I], so written grading follows the standard and spoken items accept both *(judgement)*. en and fr speakers confuse *selvom* with *hvis*.
- **Teach and prove:** Combine two sentences with a given connector; choose-the-connector. One productive use = a reason, concession or result clause with correct order in writing.
- **Sources:** DCG, conjunctions [I]; spoken *fordi* order [I].

### `connector-adverbs-and-inversion`
- **Form:** *derfor*, *alligevel*, *ellers*, *desuden*, *så* (then), *bagefter*, *heldigvis*, *desværre*: in first position they are followed by the verb, then the subject [I].
- **Use:** Linking sentences in narratives and argument.
- **Pitfalls:** en, es, pt-BR, fr and zh-Hans speakers keep subject-verb order after the adverb. All confuse *derfor* (adverb, inversion) with *fordi* (subordinator).
- **Teach and prove:** Tile ordering; transform (front the connector). One productive use = a fronted connector adverb with correct inversion.
- **Sources:** DCG, word order: connective adverbials [I].

### `infinitive-clauses-and-purpose`
- **Form:** *at* + infinitive after verbs (*prøve at*, *begynde at*, *glemme at*), adjectives (*svært at*) and nouns (*lyst til at*, *tid til at*); *for at* (purpose); *uden at*, *i stedet for at*, *ved at* (by doing) [I]. After a preposition Danish uses *at* + infinitive where English uses *-ing*.
- **Use:** Complex statements of purpose, manner and intention.
- **Pitfalls:** en speakers use a participle in *-ende* after prepositions. es, pt-BR (*para*) and fr (*pour*) speakers have the purpose pattern (positive) but drop *at*. hi and zh-Hans speakers use bare verbs.
- **Teach and prove:** Transform, typed fill-blank, choose *for at*/*til at*. One productive use = a correct *at*-infinitive after a verb, adjective, noun or preposition.
- **Sources:** DCG, the infinitive [I].

### `cleft-sentences`
- **Form:** *det er* / *det var* + focused part + *der* (subject) or *som* (other); in questions *hvem er det, der* … and *hvad er det, (som)* … [I].
- **Use:** Highlighting one element; very frequent in conversation, including questions [I].
- **Pitfalls:** en speakers under-use clefts in questions. fr speakers have *c'est … qui/que* (positive). zh-Hans has *shì … de* (partial). All learners choose *der*/*som* wrongly.
- **Teach and prove:** Listening recognition first, then transform (focus a part). One productive use = a correct cleft with *der* or *som*.
- **Sources:** GDS, clefts [I]; frequency claim [I].

### `dummy-det`
- **Form:** *det* as a placeholder subject or object for a following *at*-clause or infinitive (extraposition: the frames *det er svært* + *at* + infinitive and *det er godt* + *at*-clause) [I]. Weather and time *det* are A1 chunks (`weather-vocab`, `numbers-time`) and are not re-taught here.
- **Use:** Evaluations and impersonal statements; contrasts with *der* (existence).
- **Pitfalls:** es and pt-BR (pro-drop), zh-Hans and hi speakers omit *det*. All confuse *det* and *der*.
- **Teach and prove:** Choose *det*/*der*; transform with extraposition. One productive use = a correct placeholder *det* construction.
- **Sources:** DCG, *det* and *der* [I].

### `lade-and-faa-constructions`
- **Form:** *lade* (*lod*, *ladet*) + bare infinitive (let, allow); *lad os* (let's), *lad være (med at)* (don't); *få* + participle (*få repareret*, *få gjort*: get something done, manage to do it); *få* + person + *til at* + infinitive (make or get someone to do) [I].
- **Use:** Causation, permission and getting things done.
- **Pitfalls:** fr (*faire* + infinitive), es (*hacer*) and pt-BR (*fazer*) speakers use *gøre*. en speakers map make, let and have one-to-one. hi speakers have causative verb morphology [I]; zh-Hans uses *ràng*.
- **Teach and prove:** Scene items (repairs, permissions). Items: choose *lade*/*få*, transform. One productive use = a correct *lade* or *få* construction.
- **Sources:** DCG, causative constructions [I].

### `pleje-at-habitual`
- **Form:** *plejer at* + infinitive (usually), *plejede at* + infinitive (used to) [I]. The plain past also expresses past habits and background.
- **Use:** Habits now and in the past.
- **Pitfalls:** en speakers calque "used to" with *brugte at* [I]. es (*soler*) and pt-BR (*costumar*) speakers have a positive transfer. fr speakers use an *avoir l'habitude* calque. zh-Hans and hi speakers mark habit with aspect particles or adverbs.
- **Teach and prove:** Then-and-now items; transform; typed fill-blank. One productive use = a correct *plejer at* or *plejede at* form.
- **Sources:** DCG [I].

### `negation-scope-and-heller`
- **Form:** *heller ikke* (not either; never *også ikke*), *slet ikke*, *ikke engang*, *ikke længere*/*ikke mere*, *aldrig*; with an auxiliary or infinitive, a negative object uses *ikke … nogen*/*noget*, not *ingen*/*intet* [I].
- **Use:** Negation beyond *ikke*.
- **Pitfalls:** en speakers produce *også ikke*. es (*tampoco*) and fr (*non plus*) have one form (partial positive). All use *ingen* after a participle.
- **Teach and prove:** Transform; choose-the-form. One productive use = correct *heller ikke* or *ikke … nogen*. Register item moved here from `negation-ikke`: choose *ikke nogen*/*ikke noget* or *ingen*/*intet* for speech or formal writing.
- **Sources:** DCG, negation [I].


### `verb-and-adjective-prepositions`
- **Form:** Frequent verbs and adjectives with a fixed preposition, learnt as one unit: *vente på* (wait for), *tænke på* (think of), *tro på* (believe in), *glæde sig til* (look forward to), *interessere sig for* (be interested in), *være glad for* (be fond of, pleased with), *være bange for* (be afraid of), *være træt af* (be tired of) [I]. In questions and relative clauses the preposition stays at the end (stranding): *hvad* … *på*, *som* … *på* [I].
- **Use:** Any statement or question about what someone waits for, thinks about, likes or fears; stranding is the normal spoken and written order [I].
- **Pitfalls:** es, pt-BR and fr speakers map their own preposition (*esperar*/*attendre* with no preposition; *pensar en*/*penser à*) [I]. en speakers say *vente for* from "wait for" and *bange af* [I]. All learners move the preposition to the front of a question or relative clause, which Danish does not allow with *som* and *der* [I]. zh-Hans and hi speakers, with postpositions or coverbs, leave the preposition out [I].
- **Teach and prove:** Verb and adjective cards always shown with their preposition. Items: choose-the-preposition, typed fill-blank, transform a statement into a question with a stranded preposition, translate. One productive use = a correct verb or adjective with its preposition, typed or said, including one stranded case.
- **Sources:** DCG, prepositions [I]; the Swedish map's parallel concept [V-doc: docs/curriculum/sv.md]; review finding B3 [V-doc: docs/curriculum/reviews/da.md].
### `work-and-study-vocab`
- **Form:** *et job*, *en arbejdsplads*, *en kollega*, *en chef*, *en ansøgning*, *et CV*, *en jobsamtale*, *en fagforening*, *en a-kasse*, *dagpenge*, *løn*; *folkeskole*, *et gymnasium* (upper-secondary school), *en erhvervsuddannelse*, *et universitet*, *SU* [I]; B1 band.
- **Use:** Applications, the workplace and education.
- **Pitfalls:** *gymnasium* is a school, not a gym (en, es, pt-BR, fr) [I].
- **Teach and prove:** Scene items (job interview, school forms). One productive use = a work or study word in context.
- **Sources:** CEFR; DU [I].

### `technology-internet-vocab`
- **Form:** *en computer*, *en mobil*, *en app*, *en adgangskode*, *en bruger*, *logge ind*, *downloade*, *en skærm*, *en oplader*, *et link* [I]; loans mostly common gender [I].
- **Use:** Devices and digital services.
- **Pitfalls:** Gender of loans; Danish pronunciation of English loans.
- **Teach and prove:** Picture and screen items. One productive use = a tech word with correct gender.
- **Sources:** CEFR [V-doc]; genders [I].

### `housing-vocab`
- **Form:** *leje*, *en lejlighed*, *husleje*, *et depositum*, *en udlejer*, *en lejer*, *en andelsbolig*, *en ejerlejlighed*, *en venteliste*, *en boligforening*, *varme*, *el*, *vand*, *en vicevært* [I].
- **Use:** Renting, cooperative housing, waiting lists.
- **Pitfalls:** *leje* (rent) versus *låne* (borrow); *udleje* (let out).
- **Teach and prove:** Housing-advert reading; choose-the-word. One productive use = a housing word in context.
- **Sources:** CEFR; DU [I].

### `everyday-admin-vocab`
- **Form:** *CPR-nummer*, *folkeregister*, *melde flytning*, *digital post*, *borgerservice*, *kommune*, *skat* (tax), *årsopgørelse*, *forskudsopgørelse*, *sundhedskort*, *NemKonto* [I].
- **Use:** Registering, tax, letters from authorities.
- **Pitfalls:** *skat* also means "darling". Official words are long compounds.
- **Teach and prove:** Letter and form reading items. One productive use = an admin word in a form scene.
- **Sources:** CEFR; DU [I].

### `false-friends`
- **Form:** For en: *eventuelt* (possibly), *aktuel* (current), *gift* (married, poison), *fart* (speed), *bad* (bath), *mad* (food), *glad* (happy), *rar* (nice), *slut* (end), *kind* (cheek), *billet* (ticket), *sø* (lake) [I]. For es, pt-BR, fr: *gymnasium* (upper secondary school) [I]. For hi: the en list, since many hi-speaking learners use English as a bridge (map §5 hi note [V-doc]). For zh-Hans: none by cognacy, n/a; the en list applies to learners who use English as a bridge [I]. Keyed by native language.
- **Use:** Avoiding misreadings.
- **Pitfalls:** en speakers most exposed; es, pt-BR and fr speakers find *eventuel*/*aktuel* positive. hi speakers who know English share the en list.
- **Teach and prove:** Per native language: translate-from-L1 items where the learner must produce the right Danish word, not the look-alike (for en "eventually": *til sidst*, not *eventuelt*), plus choose-the-meaning for recognition. One productive use = the right Danish word typed in a translate item that has a look-alike trap.
- **Sources:** Contrast notes [V-doc: docs/curriculum/da.md §5]; meanings [I].

### `particle-verb-meanings`
- **Form:** Recurring particles: *op* (up, completion), *ud* (out, completion), *ind* (in), *ned* (down, reduction), *af* (off), *over* (over, across), *til* (towards, increase) [I].
- **Use:** Guessing unknown particle verbs.
- **Pitfalls:** All learners translate the particle literally.
- **Teach and prove:** Meaning-sorting items and guess-the-meaning (recognition); productive items: produce the particle verb for a pictured or described meaning, choosing the particle. One productive use = a correct particle verb produced for a given meaning.
- **Sources:** DCG; GDS [I].

### `unit-accent-and-rhythm`
- **Form:** Unit accent (*enhedstryk*): in a close-knit group such as verb + object, verb + particle or first name + surname, only the last element keeps its main stress and the earlier ones are weakened [I]. Rhythm is stress-timed with heavily reduced unstressed syllables.
- **Use:** Natural rhythm; also signals that a verb and particle form one unit (`particle-verbs`).
- **Pitfalls:** All learners stress every content word. es, pt-BR, fr and hi speakers bring syllable-timed rhythm [I]; zh-Hans speakers give every syllable full weight. Stressing the verb instead of the particle can change or blur meaning [I].
- **Teach and prove:** Listening (where is the stress), shadowing with feedback. Feedback only, never scored (map §4). Practice only.
- **Sources:** PHON, unit accent [I]; scoring policy [V-doc: docs/curriculum/da.md §4].

### `connected-speech-reductions`
- **Form:** Whole syllables dropped, endings merged, assimilation across word boundaries in fast speech; the reduced forms of `high-frequency-spoken-forms` combine in phrases [I].
- **Use:** Recognition of natural-speed speech in feed clips.
- **Pitfalls:** All learners; those who read well cannot follow speech [V-doc: map summary].
- **Teach and prove:** Recognition only: listen-and-type with Danish subtitles fading out; nothing graded in production. Practice only.
- **Sources:** PHON [I]; recognition-only placement *(judgement)* [V-doc: docs/curriculum/da.md, B1 table].

### `intonation-patterns`
- **Form:** A generally falling sentence melody in standard Danish; continuation patterns at clause boundaries; regional melodies differ markedly (Copenhagen against Jutland and Bornholm) [I].
- **Use:** Recognising statement, continuation and regional origin.
- **Pitfalls:** es, pt-BR, fr and hi speakers transfer stronger rises; zh-Hans speakers may hear melody as tone. Regional melodies are mistaken for emotion [I].
- **Teach and prove:** Listening (finished or continuing; region); feedback only. Practice only.
- **Sources:** PHON, intonation (Grønnum) [I].

### `spoken-fillers`
- **Form:** *øh*, *altså*, *ikke?* (often *ik'*), *ikke også?*, *nå*, *jamen*, *ja ja*, *sådan*, *ligesom* [I].
- **Use:** Buying time, inviting agreement, reacting (*nå* for surprise, understanding or resignation, by intonation) [I].
- **Pitfalls:** en speakers over-use *ligesom* by analogy with "like" [I]. All learners miss the meaning range of *nå*. Fillers from the learner's language (*eh*, *euh*, *nā*) sound foreign.
- **Teach and prove:** Listening: choose the function of a filler in a clip; Say-it with a tag. One productive use = a tag or filler used appropriately in a spoken or chat turn.
- **Sources:** CEFR [V-doc: docs/curriculum/can-do.md]; spoken usage [I].

### `idioms`
- **Form:** High-frequency fixed expressions taught as units, each with its register, given as labels: *lige meget* (with *det er*: it does not matter), *komme an på* (depend on), *have det godt* (be well), *i orden* (OK, in order), *så vidt* (as far as, before a knowing verb) [I]. Selected by spoken frequency.
- **Use:** Natural conversation.
- **Pitfalls:** All learners translate idioms word for word. en speakers calque English idioms into Danish (a known LLM failure) [V-doc: docs/languages/da.md §5].
- **Teach and prove:** Meaning-match and gap-fill with the whole unit. One productive use = an idiom used in a fitting context.
- **Sources:** CEFR [V-doc]; idioms and glosses [I].

### `sequencing-a-story`
- **Form:** *først*, *derefter*, *så*, *bagefter*, *pludselig*, *imens*, *til sidst*, *en dag*, plus time clauses with *da*, *mens*, *efter at* [I].
- **Use:** Telling a story or a plot in order.
- **Pitfalls:** All learners forget inversion after fronted sequencing words; *da* versus *når* (`da-vs-naar`).
- **Teach and prove:** Picture-story narration (typed or spoken), graded per clause. One productive use = a fronted sequencing word with correct inversion in a past narrative.
- **Sources:** CEFR [V-doc]; DCG, word order [I].

### `expressing-opinion`
- **Form:** *synes* (personal view), *mener* (considered position), *tror* (belief about fact); *efter min mening*, *jeg er enig*/*uenig*, *hvad synes du om* … [I].
- **Use:** Giving and asking for opinions with reasons.
- **Pitfalls:** en, es, fr speakers use *tror* for opinions; pt-BR *achar* maps to *synes* (positive) [I]. *at*-clause order errors.
- **Teach and prove:** Opinion scene; choose the verb; typed opinion with reason. One productive use = an opinion with the right verb and a reason clause.
- **Sources:** CEFR [V-doc]; DCG, s-verbs [I].

### `cause-and-consequence`
- **Form:** *fordi*, *da*, *for*, *derfor*, *så*, *på grund af* + noun [I].
- **Use:** Explaining reasons and results.
- **Pitfalls:** *på grund af* followed by a clause (en "because of" vs "because"; es *por* vs *porque*) [I]; *derfor* without inversion.
- **Teach and prove:** Combine cause and result; choose-the-connector. One productive use = a cause or result linked with correct order.
- **Sources:** CEFR [V-doc]; DCG [I].

### `complaints-and-problems`
- **Form:** Frames with an open slot: *der er et problem med* + noun, *jeg vil gerne klage over* + noun, *kan I* + infinitive; *virke* + *ikke* (something does not work); *desværre*; product complaints are *reklamation* [I].
- **Use:** Explaining a problem calmly and asking for a solution.
- **Pitfalls:** *virke* (work, function) versus *arbejde* (work, labour) [I]. A very emotional or very formal tone is less effective than calm, factual Danish [I].
- **Teach and prove:** Scene target (shop, landlord). One productive use = a problem stated and a solution requested in a scene.
- **Sources:** CEFR [V-doc]; consumer terms [I].

### `hopes-plans-ambitions`
- **Form:** *håbe (at)*, *drømme om at*, *have lyst til at*, *have planer om at*, *glæde sig til*, *gid*, *hvis bare* [I].
- **Use:** Talking about the future personally.
- **Pitfalls:** *at*-clause order; *drømme om* (not *af*); en speakers use *vil* for every hope.
- **Teach and prove:** Personal-plan prompts; typed or spoken. One productive use = a hope or plan with a correct infinitive or *at*-clause.
- **Sources:** CEFR [V-doc]; forms [I].

### `online-comments-and-replies`
- **Form:** Reaction chunks *enig*, *helt enig*, *godt skrevet*, *tak for* + noun; clarification *hvad mener du med* …, *kan du uddybe*; experience replies in the past or perfect; *haha*, emoji and English loans are common [I].
- **Use:** Commenting on posts, replying about experiences and impressions, asking for clarification.
- **Pitfalls:** Learners from more formal written cultures (hi, zh-Hans, fr) write long, formal replies; en speakers may calque English reactions. All-capitals reads as shouting [I]. Opinion verbs (`expressing-opinion`) are often wrong.
- **Teach and prove:** Simulated comment threads. Items: choose the fitting reply, typed reply to a post. One productive use = a reply with a fitting reaction or clarification chunk and correct grammar.
- **Sources:** CEFR online interaction scales via the can-do layer [V-doc: docs/curriculum/can-do.md]; conventions [I].

### `summarising-a-short-text`
- **Form:** Frames *teksten handler om*, *artiklen handler om*, *hovedpointen er, at*, *kort sagt*, *ifølge* + source; reporting verbs *skriver*, *forklarer*, *fortæller* with *at*-clauses [I].
- **Use:** Passing on the information of a clear, short text on a familiar subject, in Danish or the learner's language.
- **Pitfalls:** en speakers calque "is about" with *er om*; Danish uses *handler om* [I]. All learners copy whole sentences instead of reformulating, and keep main-clause order after *at*.
- **Teach and prove:** Mediation items: read a short text, write a two-sentence summary or choose the best summary. One productive use = a summary sentence with a correct frame and *at*-clause.
- **Sources:** CEFR mediation scales [V-doc: docs/curriculum/can-do.md]; frames [I].

### `checking-understanding`
- **Form:** Frames and labels: *hvad betyder* + word, *mener du, at* + clause, indirect *ved du, om* + clause; asking for repetition with *undskyld* + a *hvad* question in the past (*sagde*); asking someone to say it again with *sige* + *igen*; asking for a spelling with *stave*; asking what someone means with *hvad* + *mene* + *du* [I].
- **Use:** Repeating back, asking for repetition and confirming details in calls and conversations.
- **Pitfalls:** A bare *hvad?* is normal informally, and learners think it rude [I]. Learners use *hvis* for *om* in indirect questions (`indirect-questions-and-speech`). Asking to switch to English is common but loses practice [I].
- **Teach and prove:** Listening scenes with unclear input; Say-it. One productive use = a fitting clarification request with correct order.
- **Sources:** CEFR [V-doc: docs/curriculum/can-do.md]; chunks [I].

### `informal-go-between`
- **Form:** Relay frames *han siger, at*, *hun spørger, om*, *hun vil gerne vide, hvornår* …, *hun mener, at*, with the person shift (*jeg* becomes *han*/*hun*) and optional tense backshift [I].
- **Use:** Relaying the main sense of what one person says to another in everyday situations, across languages.
- **Pitfalls:** All learners use *hvis* for *om* and keep direct-question order. zh-Hans and hi speakers relay as direct speech without person shift [I].
- **Teach and prove:** Mediation scene with two speakers. Items: relay a statement or question (typed or spoken). One productive use = a correctly relayed statement or question.
- **Sources:** CEFR mediation scales [V-doc: docs/curriculum/can-do.md]; DCG, reported speech [I].

### `modal-particles`
- **Form:** Unstressed attitude particles: *jo* (as we both know), *da* (surely, after all; insistence or mild protest), *nu* (qualifying, softening), *vel* (I suppose; seeking confirmation), *nok* (probably), *skam* (indeed; reassuring, rarer) and *altså* (emphasis, also a filler) [I]. They sit in the sentence-adverbial slot, after the finite verb and after unstressed pronouns, and are unstressed; stressed *jo* is the answer word (`ja-nej-jo`).
- **Use:** Adding the speaker's attitude to a statement; very frequent in speech.
- **Pitfalls:** en, es, pt-BR and fr speakers have no equivalents and either omit the particles or over-use one. zh-Hans final particles (*ba*, *ma*) and hi *to* are partial positives in function [I]. Stressing the particle changes the meaning.
- **Teach and prove:** Recognition first: choose the attitude a particle adds in a short clip. Productive for *jo*, *nok* and *vel*: typed fill-blank and Say-it. One productive use = *jo*, *nok* or *vel* placed correctly with a fitting attitude.
- **Sources:** GDS, modal adverbials [I]; DCG [I].

### `formal-register`
- **Form:** Openings *Kære* + name or *Hej* + name; closings *Med venlig hilsen* and *Venlig hilsen*; *Til rette vedkommende* where no name is known [I]. Official correspondence mostly uses *du* and plain language [I]; past modals for polite requests (`modal-past-and-polite-forms`).
- **Use:** Formal emails and letters to institutions, landlords and employers.
- **Pitfalls:** fr, es, pt-BR, hi and zh-Hans speakers use *De*, titles and long formal phrases, which read as distant or odd [I]. en speakers open with "Dear Sir or Madam" calques.
- **Teach and prove:** Email-writing items with a given recipient. Items: choose opening and closing, typed short formal email. One productive use = a formal email with a fitting opening, request and closing.
- **Sources:** CEFR [V-doc: docs/curriculum/can-do.md]; DSN guidance [I].

### `spoken-vs-written-danish`
- **Form:** Written-only forms (*denne*, *dette*, *ingen* in object position, the past s-passive), spoken-only or spoken-first forms (*den her*, *ikke nogen*, reduced forms), and chat spellings such as *ik*, *ka*, *sku* [I]. Spelling confusions natives also make: *at*/*og*, *nogle*/*nogen*, *ad*/*af* [I].
- **Use:** Choosing the form for the channel; recognising chat spellings without producing them in formal writing.
- **Pitfalls:** Learners write as they speak, or speak like a text. All learners copy native spelling slips from chats.
- **Teach and prove:** Register sorting (spoken, written, chat); rewrite a chat message as a formal sentence (labels only). One productive use = a correct form choice for a given channel.
- **Sources:** PHON [I]; spoken-forms policy *(judgement)* [V-doc: docs/curriculum/da.md, header].

### `informality-and-flat-hierarchy`
- **Form:** First names and *du* with managers, teachers and doctors; no titles in address; a direct, informal tone in most workplaces and institutions [I].
- **Use:** Interacting at work and school; knowing the limits (punctuality, meeting agreements, calm tone, more formality in writing to authorities) [I].
- **Pitfalls:** fr, es, pt-BR, hi and zh-Hans speakers use titles, surnames or *De*; en speakers may take informality as permission for casual criticism [I]. The informal tone does not mean no hierarchy.
- **Teach and prove:** Workplace scenes. Items: choose the fitting address and tone; Say-it to a manager. One productive use = fitting address and tone in a workplace scene.
- **Sources:** Cultural note [I]; map [V-doc: docs/curriculum/da.md, B1 placement].

## B2

### `passive-choice`
- **Form:** Two passives. The s-passive adds -s to the infinitive or present (*bygges*, *sælges*, after a modal *kan bygges*); its past in -edes/-tes (*byggedes*) is mainly written. The blive-passive is *blive* plus the past participle (*bliver bygget*, *blev bygget*), with the perfect *er blevet bygget* (auxiliary *være*, not *have*). *være* plus participle (*er bygget*) is a state, not an event. A modal takes either a passive infinitive (*skal bygges*) or *blive* plus participle (*skal blive bygget*) [I].
- **Use:** The s-passive is the default for rules, instructions, notices, ads and generic or repeated actions (*sælges*, *ønskes*); the blive-passive for single, concrete events, especially in the past, and in speech generally. After a modal both occur; the s-form is more neutral and more written [I]. The agent, when named, follows *af*.
- **Pitfalls:** English speakers use *være* plus participle for events, which reads as a state. Spanish, pt-BR and French speakers can map their reflexive passive (*se vende*, *vende-se*, *se vend*) onto the generic s-passive, a useful bridge, but then over-use the s-past in speech. Deponent verbs in -s (*synes*, *lykkes*, *findes*, *mindes*) are not passives and confuse every group. Hindi and zh-Hans speakers avoid the passive or treat it as adversative (Mandarin *bèi*) [I].
- **Teach and prove:** choose-the-form (s vs blive vs være) with the context given; transform active to passive; typed fill-blank on *er blevet* plus participle. One productive use = a correctly chosen and formed passive (right type for the context, correct auxiliary in the perfect) in a free typed answer or Say-it.
- **Sources:** DCG, chapter on the passive [I]; GDS, passive and deponent verbs [I]; the map's policy that the s-past is recognition-only, `docs/curriculum/da.md` header [V-doc].

### `participles-as-adjectives`
- **Form:** Present participle in -ende, invariable (*spændende*, *overraskende*, *gående*). Past participle before a noun: weak verbs -et/-t in the indefinite singular (*malet*, *købt*) and -ede/-te in the definite and plural (*malede*, *købte*). Strong verbs keep three forms in careful writing: common -en (*skreven*, *stjålen*), neuter -et (*skrevet*, *stjålet*), definite and plural -ne (*skrevne*, *stjålne*); in speech the -et form spreads to the common gender [I].
- **Use:** Compact description in news, reviews and instructions; the -ende form also makes adjectives and nouns (*de rejsende*). The -ende form is not a progressive: Danish does not form a continuous tense with it.
- **Pitfalls:** English speakers build a progressive with -ende (*er gående* for "is going"); Spanish and pt-BR speakers do the same with the gerund (-ndo), French speakers with -ant. All groups forget the -e of the definite/plural forms (*den malet* for *den malede*). zh-Hans and Hindi speakers find agreement on a verb form new [I].
- **Teach and prove:** choose-the-form (-et vs -ede; -en/-et/-ne for frequent strong verbs); typed fill-blank in a noun phrase; transform a relative clause into a participle before the noun. One productive use = a correctly inflected participle in attributive position in a free typed answer.
- **Sources:** DCG, participles and adjective inflection [I]; RO for the strong-participle forms (to look up per verb) [I].

### `past-conditional`
- **Form:** *hvis* plus the pluperfect (*havde* plus participle) in the condition; in the main clause either *ville have* plus participle or simply the pluperfect again (*havde* plus participle), the second being very common in speech [I]. *kunne have* and *skulle have* express "could have" and "should have". The main clause after a fronted *hvis*-clause has V2 order (verb first, then subject), often after *så*.
- **Use:** Regret, reproach and unreal past conditions; *skulle have* plus participle also expresses missed obligation (compare `modal-perfect-hearsay`, where it is hearsay).
- **Pitfalls:** English speakers put "would" in the condition (*hvis* plus *ville have*), which is wrong in the standard. Spanish, pt-BR and French speakers look for a subjunctive or a conditional mood: Danish has neither, only the pluperfect. All groups forget the inversion after the fronted clause. Hindi speakers, whose counterfactual uses the same participial form in both clauses, may accept the double pluperfect easily, a positive transfer [I].
- **Teach and prove:** transform a real past event into an unreal condition; choose-the-form (*havde* vs *ville have* in each clause); translate from the native language; Say-it on a regret prompt. One productive use = a correct two-clause unreal past with the pluperfect in the *hvis*-clause and correct main-clause order, typed or spoken.
- **Sources:** DCG, conditional clauses [I]; GDS, *hvis*-clauses and tense [I].

### `verb-first-conditionals`
- **Form:** The condition is marked by putting the finite verb first instead of *hvis*: typical verbs are *har*, *havde*, *er*, *var*, *skulle*, *kan*. The main clause usually follows with *så* or with inversion [I].
- **Use:** Formal writing, instructions, legal and official texts (frequent with *er*, "if you are"), and polished speech. Verb-first *skulle* gives "should it happen that". Without the following main clause, a verb-first clause is a yes/no question: context and punctuation decide [I].
- **Pitfalls:** All groups read the clause as a question. English speakers know "had I known" but only from formal English and do not expect it with present-tense verbs. Spanish, pt-BR, French and Hindi speakers have no verb-first condition [I]. zh-Hans speakers rely on a conditional word (*rúguǒ*) and miss the absent *hvis*.
- **Teach and prove:** recognition first (match the verb-first clause to its *hvis* paraphrase); then transform *hvis*-clause to verb-first in writing. One productive use = a correct verb-first conditional in a typed formal-writing item.
- **Sources:** GDS, conditional clauses without conjunction [I]; DCG [I].

### `nominalisation`
- **Form:** Nouns from verbs with -ing (*forbedring*, *forandring*), -else (*oplevelse*, *bevægelse*), -tion (*situation*), -en (verbal noun from the infinitive, *snakken*); from adjectives with -hed (*frihed*, *sundhed*). Gender follows the suffix: -ing, -hed, -tion and most -else nouns are common; -eri (*bageri*), -ment (*dokument*) and most -skab (*venskab*) are neuter; a few -else nouns are neuter (*værelse*) [I]. Also the nominal *det at* plus infinitive.
- **Use:** The nominal style of news headlines, reports and administrative texts. Danish plain-language guidance (*klarsprog*) recommends verbs over nouns, so learners need it for reading and should use it sparingly in writing [I].
- **Pitfalls:** Gender errors on derived nouns are avoidable because the suffix decides. Spanish, pt-BR and French speakers carry their own gender (*la situación* feminine), but Danish -tion is common, so the L1 gives no help. English speakers over-use -ing as a verb form. zh-Hans and Hindi speakers need the suffix-to-gender rule taught explicitly [I].
- **Teach and prove:** transform verb or adjective to noun; choose-the-gender for derived nouns; rewrite a nominal headline in plain Danish (mediation). One productive use = a correctly formed derived noun with the right gender in a typed answer.
- **Sources:** GDS, word formation [I]; DCG, noun gender by suffix [I]; genders of individual derived nouns to be confirmed in RO before content uses them [I].

### `modal-perfect-hearsay`
- **Form:** *skal have* plus participle: "is said to have" (report, rumour); *skal* plus infinitive also gives present hearsay (*skal være*: "is said to be"). *må have* plus participle: inference ("must have"). *kan have* plus participle: possibility ("may have"). The past *skulle have* plus participle is ambiguous between "was said to have" and "should have" (missed obligation) [I].
- **Use:** News reports on unconfirmed claims, often with *angiveligt* or *ifølge*; everyday inference about the past. It lets a speaker distance themselves from a claim.
- **Pitfalls:** English speakers read *skal have* as future perfect ("shall have") or obligation. French, Spanish and pt-BR speakers express hearsay with the conditional (*aurait dit*, *habría dicho*, *teria dito*) and need the mapping to *skal have*. Hindi and zh-Hans speakers mark hearsay with a separate word and may add *ifølge* while missing the modal's own meaning [I]. All groups confuse *må* (must, inference) with *må* (may, permission).
- **Teach and prove:** match the modal perfect to its meaning (report / inference / possibility / obligation); typed fill-blank in news-style contexts; listening items from news clips. One productive use = a correct *må have* or *skal have* with the intended meaning in a free typed or spoken answer.
- **Sources:** GDS, modal verbs and evidentiality [I]; DCG, modal verbs [I].

### `advanced-relatives`
- **Form:** *hvis* (whose, invariable, before the noun); *hvilket* referring back to a whole clause; formal *hvilken / hvilket / hvilke* after a preposition (preposition before the relative); *hvor* for place and, in speech, for time; *hvad* in *alt hvad*. In neutral style the preposition is left at the end with *som* or no relative word [I]. *der* is a subject relative, *som* both subject and object; the relative may be left out only when it is not the subject.
- **Use:** Formal writing and precise reference. The preposition-first type is written and formal; speech strands the preposition.
- **Pitfalls:** Spanish, pt-BR and French speakers put the preposition first everywhere (*en el que*, *no qual*, *dans lequel*), sounding stiff in speech. English speakers use *hvem* as a relative ("whom"), which is not standard, and use *hvilket* for a noun antecedent where *som* is needed. *hvis* is also "if", a homograph for every group. zh-Hans speakers need the post-nominal relative clause itself; Hindi speakers transfer the correlative *jo … vo* pattern [I].
- **Teach and prove:** choose-the-relative (*som / der / hvis / hvilket / hvor*); transform formal preposition-first to stranded form and back; typed fill-blank. One productive use = a correct *hvis* or clause-referring *hvilket* in a free typed answer.
- **Sources:** DCG, relative clauses [I]; GDS [I].

### `group-genitive`
- **Form:** The genitive -s attaches to the last word of the whole noun phrase, even when that word is not the possessor (*kongen af Danmarks*). No apostrophe, except that names ending in -s, -x or -z take an apostrophe alone (*Jens'*) [I]. Alternatives: a prepositional phrase with *af*, *til*, *på* or *i*, chosen by noun (*ejeren af*, *nøglen til*, *taget på*) [I].
- **Use:** The group -s is normal in writing and frequent in speech with titles and set names; very long phrases are recast with a preposition. Danish uses *til* for many part-whole relations where English uses "of".
- **Pitfalls:** English speakers add an apostrophe before -s. Spanish, pt-BR and French speakers translate *de* as *af* everywhere, where Danish prefers -s or *til*. Hindi (postposition *kā*) and zh-Hans (*de*) mark the possessor before the noun like Danish -s, a positive transfer [I].
- **Teach and prove:** choose-the-form (-s on the right word, or a preposition); typed fill-blank; choose the preposition (*af / til / på*). One productive use = a correctly placed group genitive or the correct prepositional alternative in a typed answer.
- **Sources:** GDS, genitive [I]; RO, apostrophe rules [I].

### `particle-vs-prefix-verbs`
- **Form:** Many verbs exist both as a particle verb with a stressed separate particle and as a prefixed verb: *stå op* (get up) / *opstå* (arise); *sige op* / *opsige* (terminate formally); *tage op* / *optage* (record, admit); *give op* / *opgive*; *sætte ned* / *nedsætte* (reduce, appoint); *skrive under* / *underskrive*; *gå over* / *overgå* (exceed) [I]. The past participle of a particle verb used as an adjective usually takes the prefixed form (*opsagt*, *nedlagt*) [I].
- **Use:** The particle verb is the spoken and literal choice; the prefixed verb is figurative, formal or administrative. Some pairs differ mainly in register (*skrive under* / *underskrive*); others differ in meaning (*stå op* / *opstå*).
- **Pitfalls:** All groups assume the two forms are interchangeable. English speakers transfer English meanings to look-alike prefixed verbs (*overse* is "overlook, miss", not "oversee") [I]. Spanish, pt-BR, French and Hindi speakers have no particle verbs and prefer the prefixed, Latin-like form, sounding formal. zh-Hans speakers have resultative complements, a partial bridge for the literal particle [I].
- **Teach and prove:** choose-the-form by context (literal vs figurative, speech vs letter); match pairs to meanings; typed fill-blank with the participle as adjective. One productive use = the contextually correct member of a pair in a typed or spoken answer.
- **Sources:** GDS, particle verbs and composition [I]; DCG [I].

### `topicalisation-and-fronting`
- **Form:** The first position (*forfelt*) of a main clause takes one constituent of any type; the finite verb follows (V2) and the subject moves after it. Common fronted elements: *det* and *den* as anaphoric objects, time and place adverbials, connector adverbs, whole subordinate clauses, and objects for contrast [I]. An unstressed pronoun object can front instead of shifting (`object-shift`).
- **Use:** Linking to the previous sentence (old information first), contrast, and rhythm. Danish fronts objects, especially anaphoric *det*, far more often than English [I]. A long fronted subordinate clause is often resumed by *så*.
- **Pitfalls:** English speakers keep the subject first and, when they front, forget the inversion; Spanish, pt-BR and French speakers forget it too. zh-Hans speakers front topics easily (a topic-prominent language), a positive transfer, but forget V2. Hindi speakers, verb-final, find the verb in second position hardest [I].
- **Teach and prove:** reorder-the-words with a given first element; transform subject-first into a version that links back; Say-it with a fronted element prompted. One productive use = a fronted non-subject with correct V2 in a free typed or spoken answer.
- **Sources:** GDS, the field model (*sætningsskema*) and the forefield [I]; DCG, word order [I].

### `comma-rules`
- **Form:** One system, the grammatical comma. The comma after a subordinate clause (end comma) and between main clauses is taught; the comma before a subordinate clause (*startkomma*) is optional. History: 1996 introduced *nyt komma*; 2004 abolished it, leaving one system in which a writer may place a startkomma; Dansk Sprognævn recommended omitting it, and that recommendation lapsed with RO 5th edition, November 2024 [V, https://lex.dk/komma, read 2026-12-09]. That page states no new preference [V, same source].
- **Use:** All formal writing. The end comma before the main clause after a fronted subordinate clause is the most visible rule. Okiri accepts texts with or without startkomma.
- **Pitfalls:** English speakers tend to omit the end comma after a mid-sentence subordinate clause. Spanish, pt-BR and French speakers use pause commas (around adverbials) that the grammatical system does not use. zh-Hans and Hindi speakers transfer their own comma habits (the Chinese enumeration comma) [I].
- **Teach and prove:** choose where commas go (end comma graded; startkomma never marked wrong); typed punctuation of a short text. One productive use = a correctly placed end comma in a typed sentence of the learner's own. Map judgement call 6 (confirm DSN's current wording before grading) still applies.
- **Sources:** lex.dk, *komma* [V, https://lex.dk/komma, read 2026-12-09]; RO 5th ed. 2024 and DSN comma rules (not read today) [I]; map `docs/curriculum/da.md` §6 item 6 [V-doc].

### `news-and-media-vocab`
- **Form:** About 150–250 lemmas, mostly in the 3k–8k frequency band: *nyhed*, *udsendelse*, *avis*, *artikel*, *overskrift*, *kilde*, *journalist*, *redaktør*, *interview*, *ifølge*, *oplyse*, *bekræfte*, *afvise*, *meddele*, *angiveligt*; the broadcasters DR and TV 2 and the news agency Ritzau as names [I].
- **Use:** Following broadcast and online news, saying where a claim comes from; pairs with `modal-perfect-hearsay`.
- **Pitfalls:** English speakers: *aktuel* means "current", not "actual"; *eventuelt* means "possibly". Spanish and pt-BR speakers: *aktuel* matches (*actual*, *atual*). French speakers: *journal* is not the Danish word for newspaper (*avis*). Gender traps: *en avis*, *et program*, *en udsendelse* [I].
- **Teach and prove:** definition matching; listening items from news clips; typed fill-blank in a summary. One productive use = the target word used correctly in a free summary item.
- **Sources:** CEFR Companion Volume B2 vocabulary range via `can-do.md` [V-doc]; band and list from `docs/curriculum/frequency/da.md` when written [I].

### `society-politics-vocab`
- **Form:** About 200 lemmas, 3k–8k band: *Folketinget*, *regering*, *statsminister*, *minister*, *parti*, *valg*, *folketingsvalg*, *kommunalvalg*, *kommune*, *region*, *borger*, *velfærdsstat*, *skat*, *lov*, *forlig* (broad political agreement), *opposition*, *flertal*. Denmark has 98 municipalities and 5 regions since the 2007 reform, and 179 seats in the Folketing [I].
- **Use:** News, civic life and the residence contexts learners meet; DU and Prøve i Dansk texts on society [I].
- **Pitfalls:** English speakers: *politik* covers both "politics" and "policy". *forlig* has no direct equivalent for any native group. Spanish, pt-BR and French speakers: *kommune* is a municipality, not a "commune" in the political sense. Gender traps: *et parti*, *et valg*, *en regering* [I].
- **Teach and prove:** matching, labelling a diagram of institutions, reading items. One productive use = correct use of the word in a typed explanation item.
- **Sources:** CEFR via `can-do.md` [V-doc]; institutional facts [I] (to check against borger.dk or ft.dk before content uses numbers).

### `business-and-economy-vocab`
- **Form:** About 200 lemmas, 3k–8k band: *virksomhed*, *firma*, *arbejdsgiver*, *arbejdstager*, *lønmodtager*, *fagforening*, *a-kasse*, *overenskomst* (collective agreement), *løn*, *moms*, *aktie*, *omsætning*, *overskud*, *underskud*, *eksport*, *import*, *den danske model* (a labour market regulated by agreements between the parties) [I].
- **Use:** Work life, the labour-market system residents deal with, business news.
- **Pitfalls:** English speakers: *aktie* is a share, not an action. *a-kasse* and *overenskomst* have no direct equivalent for any group and need an explanation card. Spanish, pt-BR and French speakers find few cognates beyond *firma* and *eksport*. Gender: *en virksomhed*, *et firma*, *en overenskomst* [I].
- **Teach and prove:** matching, reading a payslip or job ad, typed fill-blank. One productive use = correct use in a typed work-scenario item.
- **Sources:** CEFR via `can-do.md` [V-doc]; labour-market facts [I].

### `science-environment-vocab`
- **Form:** About 150–200 lemmas, 4k–10k band: *klima*, *klimaforandringer*, *udledning*, *vindmølle*, *vedvarende energi*, *genbrug*, *affaldssortering*, *landbrug*, *grundvand*, *forskning*, *forsker*, *undersøgelse*, *bæredygtig*, *grøn omstilling* [I].
- **Use:** News and debate on climate and energy, where wind power and farming emissions are frequent topics [I].
- **Pitfalls:** Long compounds are misread when the head is not found: the last element decides meaning and gender (`compound-nouns`); Spanish, pt-BR and French speakers look for the head first. English speakers: *undersøgelse* is both "study" and "examination". Romance and English speakers have positive transfer on *klima*, *energi* [I].
- **Teach and prove:** split-the-compound items, matching, listening. One productive use = correct use in a typed summary of a short text.
- **Sources:** CEFR via `can-do.md` [V-doc]; [I].

### `arts-culture-vocab`
- **Form:** About 150 lemmas, 3k–8k band: *forfatter*, *roman*, *digt*, *anmeldelse*, *anmelder*, *udstilling*, *forestilling*, *serie*, *afsnit*, *instruktør*, *skuespiller*, *koncert*, *design*, *arkitektur*.
- **Use:** Talking about films, series and books, reading and writing reviews.
- **Pitfalls:** English speakers: *roman* is a novel; *afsnit* is an episode (and a section). Spanish, pt-BR and French speakers: *novelle* is a short story or novella, not a novel; Spanish and pt-BR *novela* also means a TV soap [I]. Gender: *en roman*, *et digt*, *et afsnit* [I].
- **Teach and prove:** matching, rating-and-review writing task. One productive use = correct use in a typed review item.
- **Sources:** CEFR via `can-do.md` [V-doc]; [I].

### `word-building`
- **Form:** Prefixes: *u-* (negation: *uenig*, *ulovlig*), *mis-* (*misforstå*), *for-* (*forklare*), *be-* (*betale*), *gen-* (*genbrug*), *sam-* (*samarbejde*). Suffixes: -lig, -som (*morsom*, *langsom*), -bar (*brugbar*), -hed, -ing, -else, -er (agent), -eri. Compounds: the last element sets meaning and gender (*et hus* → *et sommerhus*); linking elements zero, -s- (*arbejdsplads*) or -e- (*julelys*); main stress on the first element [I].
- **Use:** Understanding unseen long words in reading, and forming transparent words in writing.
- **Pitfalls:** All groups take the gender from the first element. Spanish, pt-BR and French speakers read compounds by L1 habit (head first, as in *casa de verano*) and misplace the head. Linking -s- is unpredictable and over-generalised by all groups. zh-Hans speakers have head-final compounds, a positive transfer; English speakers write the parts as separate words [I].
- **Teach and prove:** split-and-gloss items; build-a-word from parts; choose the linking element. One productive use = a correctly formed derived or compound word (with gender) in a typed answer.
- **Sources:** GDS, word formation [I]; DCG, compounding [I].

### `contrastive-focus-accent`
- **Form:** Danish phrases often have unit accent: the verb loses its stress before a stressed object, particle or adverbial. Contrastive focus moves the main stress to the contrasted word, which can break the unit accent and give the verb or a function word full stress [I].
- **Use:** Correcting, contrasting and emphasising in conversation and debate.
- **Pitfalls:** English speakers stress every content word and do not de-stress the verb. Spanish, pt-BR and French speakers use word order or clefts rather than stress for focus (French phrase-final stress interferes). zh-Hans speakers may mark focus with tone-like pitch on every syllable. Hindi speakers use focus particles (*hī*) instead [I].
- **Teach and prove:** listen-and-choose which word carries focus; Say-it with a correction prompt (feedback on stress placement). Scored only where transcript matching can show it; otherwise feedback-only (owner decision D8). Productive use = a Say-it attempt with the stress on the prompted word, feedback-only.
- **Sources:** PHON (Grønnum; Basbøll), unit accent and focus [I].

### `stoed-in-production`
- **Form:** Stød is a creaky or compressed voice quality on a syllable with a long vowel, or a short vowel plus a sonorant; classic pairs: *hun* (no stød) / *hund* (stød); *anden* "the duck" (stød) / *anden* "the other" (no stød) [I].
- **Use:** Native-like production of frequent words. Parts of southern Denmark and Bornholm have little or no stød, so it is never required [I].
- **Pitfalls:** Every native group lacks stød. zh-Hans speakers may produce it as a falling tone; English speakers as a glottal stop that is too strong; Spanish, pt-BR, French and Hindi speakers ignore it [I].
- **Teach and prove:** Say-it with feedback only; never marked wrong; never counted for mastery (map policy). Proof: not applicable (feedback-only concept).
- **Sources:** PHON (Grønnum; Basbøll), stød [I]; the map's stød policy, `docs/curriculum/da.md` header and §6 item 3 [V-doc].

### `argument-connectors`
- **Form:** Three word-order classes. Coordinating conjunctions *og*, *men*, *for*, *så* (result) keep main-clause order with no inversion. Connector adverbs in first position cause inversion: *derfor*, *desuden*, *derudover*, *alligevel*, *derimod*, *til gengæld*, *dermed*, *altså*, *imidlertid*, *endvidere* (formal). Subordinators give subordinate order with *ikke* before the verb: *selvom*, *fordi*, *eftersom*, *mens*, *skønt* (formal) [I]. *dog* and *imidlertid* often stand in the middle field.
- **Use:** Adding, contrasting, conceding and concluding in essays and discussions (Prøve i Dansk 3 writing tasks) [I].
- **Pitfalls:** *så* as conjunction ("so", no inversion) vs *så* as adverb ("then", inversion) confuses all groups. English speakers forget inversion after *derfor* ("therefore" allows subject first). Spanish, pt-BR and French speakers read *for* as "for / para / pour". Hindi and zh-Hans speakers miss the subordinate *ikke* position [I].
- **Teach and prove:** choose-the-connector with word order shown; reorder-the-words after a given connector; typed paragraph writing. One productive use = a connector with the correct word order in a free typed or spoken answer.
- **Sources:** DCG, conjunctions and adverbs [I]; GDS [I]; CEFR via `can-do.md` [V-doc].

### `concession-and-opposition`
- **Form:** *ganske vist … men*, *godt nok … men*, *selvom*, *uanset*, *alligevel*, *trods* / *på trods af* / *til trods for* plus noun, *på den ene side … på den anden side*, *derimod*, *tværtimod* [I]. Word order as in `argument-connectors`.
- **Use:** Granting a point before countering it, in debate and essays.
- **Pitfalls:** *trods* takes a noun, *selvom* a clause: all groups mix them. Spanish, pt-BR and French speakers look for a subjunctive after *selvom* (*aunque*, *embora*, *bien que*). English speakers translate "even though" word for word. *tværtimod* (on the contrary) vs *derimod* (on the other hand) is confused by all [I].
- **Teach and prove:** choose-the-form (noun vs clause), transform *selvom* to *på trods af*, Say-it a concession. One productive use = a correct concession structure in a free answer.
- **Sources:** DCG, concessive clauses [I]; CEFR via `can-do.md` [V-doc].

### `facilitating-a-discussion`
- **Form:** Verbs and short frames: *tilføje*, *bygge videre på*, *enig*, *uenig*, *give ordet til*, *runde af*; address with *I* (plural you) and first names; question openers *hvad med*, *hvordan ser du på* [I].
- **Use:** Group work, meetings and study groups, where Danish practice is informal and turn-taking is open [I].
- **Pitfalls:** Hindi, zh-Hans, Spanish and pt-BR speakers may add titles or formal address that sounds distant (`du-as-default`). English speakers overuse *lad os* for every "let's" [I].
- **Teach and prove:** scene target (a discussion scene with set tasks: invite a view, build on one, close); choose-the-phrase. One productive use = a correctly formed invitation or build-on move in a scene or Say-it.
- **Sources:** CEFR Companion Volume mediation scales via `can-do.md` [V-doc]; [I].

### `hedging-and-nuance`
- **Form:** Unstressed *nok* (probably), *vel* (I suppose, seeking agreement), *vist* (apparently), *måske*, *sandsynligvis*, *formentlig*, *muligvis*, *angiveligt*; the past modals *kunne*, *ville* for softening; *lidt* as a softener. Stressed *nok* means "surely, it will be fine" or "enough": stress changes meaning [I].
- **Use:** Softening claims and opinions, the norm in Danish discussion and workplace talk [I].
- **Pitfalls:** All groups misplace the particles (they are sentence adverbials: after the finite verb in main clauses, before it in subordinate clauses). English speakers read *nok* as "enough". Spanish, pt-BR and French speakers over-use *måske*. zh-Hans speakers have final particles (*ba*) with a similar function in another position [I].
- **Teach and prove:** choose-the-hedge for a confidence level; reorder-the-words with the hedge; listening for stressed vs unstressed *nok*. One productive use = a correctly placed hedge in a free answer.
- **Sources:** GDS, modal particles and sentence adverbials [I]; CEFR via `can-do.md` [V-doc].

### `online-collaboration`
- **Form:** Workplace chat and shared-document conventions: *Hej* plus first name, *tak for input*, *mvh* / *vh*, @-mentions, *god weekend*; verbs *dele*, *kommentere*, *rette*, *opdatere*, *tilføje*; loans *mail*, *link*, *deadline* (`english-in-danish`) [I].
- **Use:** Group projects and team chats; disagreement handled briefly and in a friendly tone.
- **Pitfalls:** Hindi, Spanish, pt-BR, French and zh-Hans speakers often write long formal openings that read as distant. English speakers carry "Dear" (*Kære*) into quick chat [I].
- **Teach and prove:** scene target (reply in a shared task thread); choose-the-reply by tone. One productive use = an appropriate typed reply that links to another's contribution.
- **Sources:** CEFR Companion Volume online interaction scales via `can-do.md` [V-doc]; [I].

### `polite-disagreement`
- **Form:** *jamen* (opening an objection), *tja* (hesitation), *altså*, *nu*, *jo* as softeners, understatement with *ikke helt*, a question in place of a flat denial, *uenig* [I].
- **Use:** Disagreeing at work and with friends. Danish style is direct on content but light in tone, often with humour or understatement rather than formal politeness [I].
- **Pitfalls:** English speakers over-hedge with long apologies; Spanish, pt-BR and French speakers can sound confrontational when they import the intensity of L1 debate; Hindi and zh-Hans speakers may avoid disagreeing at all and be read as agreeing [I].
- **Teach and prove:** choose-the-reply by tone; Say-it a disagreement to a prompt; scene target. One productive use = a disagreement move rated appropriate in a scene or Say-it.
- **Sources:** CEFR via `can-do.md` [V-doc]; cultural note [I].

### `reformulating`
- **Form:** *altså*, *det vil sige* (abbreviated *dvs.*), *med andre ord*, *eller rettere*, *jeg mener*, *undskyld*, *sagt på en anden måde* [I].
- **Use:** Clarifying, correcting oneself, saying it another way when not understood.
- **Pitfalls:** All groups use *altså* only as "so" and miss its reformulating use. English speakers map "I mean" onto *jeg mener* correctly, a positive transfer; Spanish and pt-BR speakers calque *o sea* / *ou seja* as *eller* [I].
- **Teach and prove:** choose-the-phrase; Say-it a reformulation of a given idea. One productive use = a correct reformulation marker followed by a valid paraphrase.
- **Sources:** CEFR via `can-do.md` [V-doc]; [I].

### `relaying-detailed-arguments`
- **Form:** Reporting verbs *skrive*, *mene*, *påpege*, *fremhæve*, *argumentere for*, *hævde*, *påstå*; *ifølge* plus source; *at*-clauses. In *at*-clauses after assertive verbs, spoken Danish often keeps main-clause order (*ikke* after the verb); writing prefers subordinate order. Tense backshift after a past reporting verb is usual but not obligatory [I].
- **Use:** Passing on arguments from articles or reports in one's field; mediation.
- **Pitfalls:** *hævde* and *påstå* signal distance or doubt; learners of every group use them as a neutral "say". Spanish, pt-BR and French speakers backshift into a mood Danish lacks. Hindi and zh-Hans speakers, whose reported speech keeps the original tense, omit backshift entirely [I].
- **Teach and prove:** choose the reporting verb by stance; transform direct to reported; mediation task (read a text, relay it). One productive use = a correctly framed report with a reporting verb and *at*-clause in a typed or spoken relay.
- **Sources:** GDS, *at*-clauses and main-clause order in embedded clauses [I]; CEFR mediation via `can-do.md` [V-doc].

### `structuring-an-argument`
- **Form:** *for det første*, *for det andet*, *dernæst*, *endelig*, *til sidst*, *alt i alt*, *sammenfattende*, *på den ene side / på den anden side*, *fordele og ulemper*; inversion after each fronted marker [I].
- **Use:** Essays and spoken presentations; Prøve i Dansk 3 and Studieprøven writing tasks [I].
- **Pitfalls:** All groups forget inversion after *for det første*. English speakers say *først* where *for det første* is needed for enumeration. Spanish, pt-BR and French speakers translate *en primer lugar* / *em primeiro lugar* / *en premier lieu* literally [I].
- **Teach and prove:** order the paragraph; fill the structure markers; write a short argument. One productive use = an argument text with at least two structure markers used correctly.
- **Sources:** CEFR via `can-do.md` [V-doc]; Prøve i Dansk 3 task types [I].

### `verb-noun-collocations`
- **Form:** *træffe* / *tage en beslutning*, *stille et spørgsmål*, *holde en tale*, *holde møde*, *holde fest*, *føre en samtale*, *tage hensyn til*, *lægge vægt på*, *sætte pris på*, *gøre brug af*, *tage stilling til*, *gøre opmærksom på*, *begå en fejl* [I].
- **Use:** Natural everyday and written Danish; many collocations are frequent in formal writing.
- **Pitfalls:** English speakers calque "make a decision" (*lave en beslutning*) and "ask a question" (*spørge et spørgsmål*). French speakers have *poser une question* → *stille*, a positive transfer. Spanish and pt-BR speakers calque *hacer / fazer* (*gøre*) and *dar una fiesta* (*give*). Hindi and zh-Hans speakers use the general verb *lave* [I].
- **Teach and prove:** choose-the-verb for a noun; typed fill-blank; translate. One productive use = a correct collocation in a free typed or spoken answer.
- **Sources:** CEFR via `can-do.md` [V-doc]; collocations from DCG and dictionary checks (ordnet.dk, not read today) [I].

### `professional-writing-register`
- **Form:** Work emails open with *Hej* plus first name or *Kære* plus name; close with *Med venlig hilsen* / *Mvh*; *du* even to customers and authorities; short sentences and verbs rather than nouns (*klarsprog*). Job applications (*ansøgning*) are personal and direct; reports have short sections [I].
- **Use:** Applications, reports and work email; the norm is plain, friendly and brief [I].
- **Pitfalls:** Hindi, zh-Hans, Spanish, pt-BR and French speakers write too formally (titles, *De*, long openings and closings). English speakers transfer "Dear Sir/Madam" [I].
- **Teach and prove:** choose-the-opening and closing; rewrite a stiff text plainly; write a short work email. One productive use = a typed email judged register-appropriate with a correct opening and closing.
- **Sources:** CEFR via `can-do.md` [V-doc]; DSN and *klarsprog* guidance (not read today) [I].

### `everyday-colloquial-danish`
- **Form:** Chat spellings of reduced forms (*ik*, *osse*), the mild swear particle *sgu*, stronger *fandme*, the intensifiers *vildt*, *mega*, *sindssygt*, *pisse-* (prefix), loans *nice*, *fuck*; the evaluatives *fed*, *nederen* [I].
- **Use:** Understanding series, social media and young speakers; producing a few mild forms with friends.
- **Pitfalls:** All groups overuse swear words because Danish media use them freely; the same word can be strong in the L1 (English *fuck*, Spanish and pt-BR equivalents, Hindi and zh-Hans taboo norms differ) [I]. Learners copy chat spellings into formal writing.
- **Teach and prove:** recognition mostly (listen and identify the meaning and register); choose-the-register. Production limited to mild forms in a chat scene. One productive use = a colloquial form used in an informal chat item and not in a formal one.
- **Sources:** *(judgement)* and [I]; map `docs/curriculum/da.md` B2 [V-doc].

### `english-in-danish`
- **Form:** Loans such as *weekend*, *computer*, *mail* (verb *maile*, past *mailede*, participle *mailet*), *job*, *team*, *deadline*, *nice*. Most loans are common gender; some are neuter (*et job*, *et team*, *et interview*, *et show*). Plurals vary between English -s and Danish endings; RO lists the accepted forms [I]. Pronounced with Danish sounds.
- **Use:** Work, tech and youth speech. Danes often switch to English with learners; the learner may politely ask to continue in Danish [I].
- **Pitfalls:** English speakers use English pronunciation and English plurals and guess the gender; Spanish, pt-BR, French, Hindi and zh-Hans speakers may not recognise an English loan in Danish pronunciation [I].
- **Teach and prove:** choose-the-gender for loans; listening recognition of loans in Danish pronunciation; scene target (keeping a conversation in Danish). One productive use = a loan with correct gender and Danish inflection in a typed answer.
- **Sources:** RO for gender and plural of loans (not read today) [I]; [I].

## C1

### `participial-constructions`
- **Form:** Long attributive participle phrases between the article and the noun: article, then an agent phrase with *af* or other modifiers, then the participle in its definite form, then the noun; also fixed participial connectors *set i forhold til*, *taget i betragtning*, *forudsat at* [I].
- **Use:** Formal writing, official texts and quality journalism; compresses a relative clause.
- **Pitfalls:** All groups lose the head noun when the phrase is long. Spanish, pt-BR and French speakers expect the participle after the noun. English speakers know short pre-noun participles but not long ones. zh-Hans speakers have pre-nominal modifiers with *de*, a positive transfer; Hindi has pre-nominal participles too (positive) [I].
- **Teach and prove:** recognition first (find the noun; paraphrase as a relative clause); transform relative clause to participle phrase in writing. One productive use = a correct attributive participle phrase in a typed formal item.
- **Sources:** GDS, attributive participles [I]; DCG [I].

### `subject-and-verb-ellipsis`
- **Form:** Topic drop: the element in first position, often the subject *jeg* or the object *det*, is left out before the finite verb (with *ved*, *tror*, *kommer*, *har*). Only the first-position element can drop. Auxiliary drop in spoken questions (*har*) [I].
- **Use:** Casual speech, text messages, notes. Not in formal writing.
- **Pitfalls:** Spanish, pt-BR, Hindi and zh-Hans speakers (pro-drop languages) extend it to formal writing and to non-initial positions. English speakers know diary drop, a near match; French speakers rarely drop and under-use it [I].
- **Teach and prove:** recognition (restore the dropped word); choose-the-register; production only in chat scenes. One productive use = a correct topic drop in an informal chat item.
- **Sources:** GDS, topic drop and the forefield [I].

### `fixed-subjunctive-forms`
- **Form:** The old subjunctive survives as a bare -e form with a third-person subject in set phrases: *leve* (long live), *bevare*, *velsigne*, *ske* (in *Gud ske lov*), *være* (in *det være sig*) [I].
- **Use:** Toasts, songs, blessings, formal speech, and *det være sig* in formal writing ("be it").
- **Pitfalls:** Spanish, pt-BR and French speakers look for a productive subjunctive; there is none. English speakers know "long live" and "God save", a positive transfer. Hindi and zh-Hans speakers learn them as chunks without difficulty [I].
- **Teach and prove:** recognition only for most; chunk production for *Gud ske lov* and toasts. One productive use = correct use of a fixed form as a chunk.
- **Sources:** GDS, subjunctive remnants [I].

### `complex-sentence-architecture`
- **Form:** The field model: main clause forefield, finite verb, subject, sentence adverbials, non-finite verbs, objects, other adverbials; subordinate clause with conjunction, subject, adverbials (*ikke*), finite verb, then the rest. Heavy elements go to the end; extraposition with the formal subject *det* plus an *at*-clause; *der* as formal subject [I].
- **Use:** Long readable sentences in formal writing.
- **Pitfalls:** All groups put long clauses in the forefield, overloading it. Hindi speakers transfer verb-final order to main clauses; English speakers misplace *ikke* in nested clauses; Spanish, pt-BR and French speakers chain relative clauses without extraposition [I].
- **Teach and prove:** sort constituents into fields; restructure a heavy sentence; typed writing tasks. One productive use = a multi-clause typed sentence with correct order in every clause.
- **Sources:** GDS, *sætningsskema* [I]; DCG [I].

### `academic-lexicon`
- **Form:** About 300 lemmas, 5k–12k band: *analysere*, *undersøgelse*, *resultat*, *metode*, *hypotese*, *konklusion*, *påvise*, *belyse*, *redegøre for*, *diskutere*, *vurdere*, *i forhold til*. Exam task verbs: *redegør*, *analysér*, *diskutér*, *vurdér* [I].
- **Use:** Studieprøven, university and reports.
- **Pitfalls:** Spanish, pt-BR, French and English speakers have cognates (positive) but stress verbs in -ere on the wrong syllable (stress falls on the -e- of -ere) [I]. Hindi and zh-Hans speakers learn many through English.
- **Teach and prove:** matching; task-verb recognition; academic writing tasks. One productive use = correct use in a typed academic item.
- **Sources:** CEFR via `can-do.md` [V-doc]; Studieprøven [I].

### `proverbs-and-references`
- **Form:** A curated set of about 100 items: common proverbs and set quotations, Andersen tale titles used as allusions (*Kejserens nye klæder*, *Den grimme ælling*), *Janteloven* (from Aksel Sandemose's 1933 novel), and lines from the *Højskolesangbogen* song tradition. Full proverb and song texts are quoted only from a cited public-domain source (Kalliope, Andersen first editions), never invented [I; sources per `germanic-nordic.md` §6, V-doc].
- **Use:** Understanding allusions in headlines, ads, speeches and conversation, where natives often quote only the first half of a proverb or the title of a tale [I].
- **Pitfalls:** All groups translate L1 proverbs literally. English speakers know "the emperor's new clothes" and "the ugly duckling" (positive transfer, same tales); French, Spanish and pt-BR speakers know them under their own titles; Hindi and zh-Hans speakers may not know Janteloven-type references at all and need the cultural card [I].
- **Teach and prove:** match the allusion to its source; explanation cards with the cited text; listening items. Mostly recognition; one productive use = a reference used correctly and in context in a typed or spoken item.
- **Sources:** Kalliope and PD texts, `docs/content-sources/by-language/germanic-nordic.md` §6 [V-doc]; Sandemose and Janteloven [I]; CEFR via `can-do.md` [V-doc].

### `synonym-precision`
- **Form:** Near-synonym sets of the 1k–8k bands: *tro / synes / mene / tænke* (believe / opinion from experience / argued opinion / the act of thinking); *ændre / forandre*; *vigtig / væsentlig / afgørende*; *snakke / tale*; *kigge / se*; *forskellig / anderledes*; *bruge / anvende* (neutral / formal) [I].
- **Use:** Precise writing and speech; the right member of a set marks register as well as meaning.
- **Pitfalls:** English speakers use *tænke* for opinions ("I think that"). Spanish and pt-BR speakers map *creer / achar* onto *tro* only and miss *synes*. French speakers map *penser* onto *tænke*. Hindi and zh-Hans speakers have one general verb (*sochnā*, *juéde*) and need the split taught explicitly [I].
- **Teach and prove:** choose-the-word by context; explain-the-difference items; typed fill-blank. One productive use = the correct member of a set in a free typed or spoken answer.
- **Sources:** CEFR via `can-do.md` [V-doc]; DCG on *synes / tro / mene* [I].

### `colloquial-lexicon`
- **Form:** About 150 lemmas outside the core bands: *fed* (cool), *nederen* (lame), *kanon* (great), *vildt*, *sindssyg*, *gutterne*, *mand* as address; intensifier prefixes *skide-*, *pisse-*, *mega-*; youth loans *wallah*, *jalla* from the multiethnolect [I].
- **Use:** Films, series, social media and conversation with younger speakers; generational colouring matters (some words date a speaker).
- **Pitfalls:** Learners of every group use dated slang or youth forms in the wrong setting. English speakers judge *pisse-* by English "piss" and overrate its strength; Hindi and zh-Hans speakers may avoid all slang and miss meaning [I].
- **Teach and prove:** recognition-heavy (meaning and register of each item); choose-the-register. One productive use = a colloquial form used in an informal chat item and avoided in a formal one.
- **Sources:** CEFR via `can-do.md` [V-doc]; [I].

### `expressive-intonation`
- **Form:** Danish statements show a falling declination across the phrase; questions are marked less by a final rise than by a flatter declination in Grønnum's model [I]. Emphasis uses stress, length and pitch range; irony is often delivered flat (deadpan).
- **Use:** Surprise, irony, impatience and emphasis in conversation.
- **Pitfalls:** English, Spanish and pt-BR speakers use a wider pitch range that sounds exaggerated or excited. zh-Hans speakers apply lexical-tone contours to single syllables. French speakers use phrase-final rises. Flat irony is missed by all groups [I].
- **Teach and prove:** listen-and-choose the attitude from audio; Say-it with feedback only (owner decision D8: intonation is not scored from transcripts). Productive use: feedback-only, not counted.
- **Sources:** PHON (Grønnum, intonation model) [I].

### `regional-standard-pronunciation`
- **Form:** Regionally coloured standard speech: Jutland and Funen speakers with less reduction of consonants and vowels and different stød distribution; younger Copenhagen speech with its own vowel qualities; speakers from the south with little or no stød [I].
- **Use:** Following speakers from all of Denmark in media, at work and in everyday life.
- **Pitfalls:** All groups trained on one Copenhagen-based voice fail to recognise known words with regional vowels or without stød. zh-Hans and Hindi speakers who rely on English as a bridge get no help here [I].
- **Teach and prove:** listening recognition across varieties (same word, several speakers). Recognition only.
- **Sources:** PHON (Grønnum; Basbøll) [I].

### `modal-particle-combinations`
- **Form:** Unstressed *jo*, *da*, *nu*, *vel*, *nok*, *skam*, *sgu*, *bare*, *lige*, *altså*, *godt*, *også* in combinations (*jo nok*, *da også*, *vel nok*, *nu bare*), with a relatively fixed internal order in the middle field [I]. Stressed uses differ in meaning: stressed *da* "then", stressed *nu* "now", stressed *nok* "surely / enough" [I].
- **Use:** Signalling shared knowledge (*jo*), mild surprise or protest (*da*), reassurance (*nok*), seeking agreement (*vel*), softening a request (*lige*).
- **Pitfalls:** No native language in the list has a close equivalent; zh-Hans final particles (*ba*, *a*, *ne*) and Hindi *to*, *hī*, *bhī* are functional parallels in another position. English speakers translate *jo* as "yes". All groups stress particles meant to be unstressed [I].
- **Teach and prove:** recognition first (what attitude does the particle add); choose-the-particle; Say-it. One productive use = a correctly placed and unstressed combination in a free spoken or typed answer.
- **Sources:** GDS, modal particles and middle-field order [I]; DCG [I].

### `debate-and-persuasion`
- **Form:** *argument*, *modargument*, *indvending*, *tværtimod*, *netop*, *uenig*, *overbevise*, *på den ene side / på den anden side*; the structures of `structuring-an-argument` and `concession-and-opposition` [I].
- **Use:** Long argued turns that anticipate objections; oral exams and meetings.
- **Pitfalls:** Spanish, pt-BR and French speakers may import a debate intensity that Danish listeners read as aggressive. Hindi and zh-Hans speakers may avoid direct rebuttal and be read as agreeing. English speakers overuse rhetorical questions calqued from English [I].
- **Teach and prove:** scene target (debate with set objections); Say-it a rebuttal. One productive use = an argued turn that states a position, answers an objection and concludes.
- **Sources:** CEFR via `can-do.md` [V-doc]; [I].

### `explaining-cultural-references`
- **Form:** A reference set with explanation cards: *hygge*, *Janteloven*, *julefrokost*, *fredagsbar*, *Sankt Hans* (bonfire on 23 June), *folkehøjskole*, the TV series *Matador*, the *Olsen-banden* films [I].
- **Use:** Mediating Danish references to friends, colleagues or family who do not share them.
- **Pitfalls:** All groups over-romanticise *hygge*. English speakers explain by English near-equivalents ("cosy") that miss the social meaning. Hindi and zh-Hans speakers may lack the Lutheran and Nordic background some references assume [I].
- **Teach and prove:** mediation task (explain a reference to a named audience); explanation cards. One productive use = a clear typed or spoken explanation judged accurate.
- **Sources:** CEFR mediation scales via `can-do.md` [V-doc]; cultural facts [I].

### `idiomatic-fluency`
- **Form:** The idioms of `idioms`, the particles of `modal-particles` and fixed expressions, used fluently; includes idioms with fixed prepositions (*i gang*, *på plads*, *til rådighed*) [I].
- **Use:** Natural, unprompted speech without searching for words.
- **Pitfalls:** All groups mix two idioms or use the wrong preposition in a fixed expression. English speakers calque English idioms; Spanish, pt-BR and French speakers calque Romance idioms with *de* / *af* [I].
- **Teach and prove:** Say-it and scene targets with free turns; choose-the-preposition in fixed expressions. One productive use = an idiom or fixed expression used correctly without a prompt.
- **Sources:** CEFR via `can-do.md` [V-doc]; [I].

### `irony-and-understatement`
- **Form:** Understatement markers (*ikke så ringe*, *ikke helt dårligt*, *lidt*), flat delivery, *nå*, ironic *ja tak*, self-irony [I].
- **Use:** Danish humour and social bonding; praise often comes as understatement [I].
- **Pitfalls:** All groups read irony literally. Hindi and zh-Hans speakers may hear it as rude or as criticism. English (especially British) speakers have a close match, a positive transfer; Spanish and pt-BR speakers miss understatement used as praise [I].
- **Teach and prove:** recognition (literal vs ironic, praise vs criticism) from audio; production only in informal scenes. One productive use = an understatement used appropriately in an informal scene.
- **Sources:** CEFR via `can-do.md` [V-doc]; cultural note [I].

### `steering-a-discussion`
- **Form:** Frames and labels: *lad os* + infinitive; *for at opsummere* (to sum up); *resten af jer* (the rest of you) in an opinion question; *skal vi* + infinitive; *vende tilbage til* + topic; *videre til næste punkt* (on to the next item) [I].
- **Use:** Chairing meetings, study groups and associations (*foreninger*).
- **Pitfalls:** Hindi and zh-Hans speakers may over-defer to senior participants; Spanish, pt-BR and French speakers may hold the floor too long by Danish norms; English speakers use "guys" calques [I].
- **Teach and prove:** Scene target: chair a short meeting with three simulated speakers and a written agenda. Pass = at least one summarising move (*for at opsummere* + content), one move that invites a quiet participant, and one move that returns to the agenda, each with correct V2 order, in the *du*/*I* register. One productive use = one such steering move judged correct against that rubric.
- **Sources:** CEFR mediation scales via `can-do.md` [V-doc]; [I].

### `storytelling-and-anecdote`
- **Form:** Narrative past or historic present; sequencers *så*, *og så*, *pludselig*, *lige pludselig*, *til sidst*; youth quotatives *bare* and *sådan* introducing speech [I].
- **Use:** Anecdotes with timing and listener involvement.
- **Pitfalls:** All groups forget inversion after fronted *så* and *pludselig*. Spanish, pt-BR and French speakers carry the imperfect/perfective split into Danish, which has one past. zh-Hans speakers drop past marking [I].
- **Teach and prove:** Say-it storytelling from picture prompts. One productive use = an anecdote with correct past forms, sequencers and V2.
- **Sources:** CEFR via `can-do.md` [V-doc]; [I].

### `synthesis-of-sources`
- **Form:** *ifølge*, *påpeger*, *fremhæver*, *hævder* (claims, distance), *påstår* (claims, doubt), *i modsætning til*, *ligesom*, *begge*, *derimod* [I].
- **Use:** Combining several sources into one account with each claim attributed; Studieprøven writing [I].
- **Pitfalls:** All groups use *påstå* as neutral "state", adding doubt they did not intend. English speakers translate "claim" uniformly. Romance speakers backshift into a mood Danish lacks [I].
- **Teach and prove:** mediation writing task from two or three short texts. One productive use = a synthesis with correct attribution and stance verbs.
- **Sources:** CEFR via `can-do.md` [V-doc]; [I].

### `wordplay-and-humour`
- **Form:** Puns built on compounds (re-splitting a compound) and on homophones created by spoken reductions; the styles of Danish satire and sketch comedy [I].
- **Use:** Understanding comedy, ads and headlines.
- **Pitfalls:** All groups miss puns that rely on the spoken form rather than the spelling; zh-Hans and Hindi speakers may lack the cultural background of the satire [I].
- **Teach and prove:** recognition only (explain why it is funny, choose the two readings).
- **Sources:** CEFR via `can-do.md` [V-doc]; [I].

### `written-cohesion`
- **Form:** Reference words *denne*, *dette*, *disse* (written), *førstnævnte*, *sidstnævnte*; *her-/der-/hvor-* plus preposition compounds (*heraf*, *hermed*, *dermed*, *derfor*, *hvorved*, *hvorpå*); connectors; linking through the first position [I].
- **Use:** Long texts that read smoothly.
- **Pitfalls:** All groups repeat nouns instead of using reference words. *her-/der-/hvor-* compounds have no equivalent in Spanish, pt-BR, French, Hindi or zh-Hans; English has dated parallels (*hereby*, *thereby*) [I].
- **Teach and prove:** typed writing; replace repetitions with reference words. One productive use = a paragraph with correct reference words and first-position linking.
- **Sources:** CEFR via `can-do.md` [V-doc]; GDS [I].

### `register-switching`
- **Form:** Neutral / formal pairs: *få / modtage*, *købe / erhverve*, *hjælpe / bistå*, *spørge / forespørge*; closings *Kh* / *Mvh* / *Med venlig hilsen*; spoken vs written forms (`spoken-vs-written-danish`) [I].
- **Use:** Adapting smoothly as the situation changes, within one conversation or thread.
- **Pitfalls:** All groups mix registers in one text. Hindi, zh-Hans, Spanish and pt-BR speakers stay too formal throughout; English speakers drift to colloquial too soon [I].
- **Teach and prove:** rewrite in another register; choose-the-form. One productive use = a correct register rewrite of a short text.
- **Sources:** CEFR via `can-do.md` [V-doc]; [I].

### `online-tone-and-register`
- **Form:** Emoji and *haha*, *hehe*; lowercase chat; *du* even on professional networks; short replies [I].
- **Use:** Adapting tone to platform and audience.
- **Pitfalls:** Hindi and zh-Hans speakers write too formally on Danish professional platforms; English and pt-BR speakers may overuse emoji in work contexts [I].
- **Teach and prove:** choose-the-reply by platform. One productive use = an appropriate typed post or reply for a named platform.
- **Sources:** CEFR via `can-do.md` [V-doc]; [I].

### `strong-language-awareness`
- **Form:** Religious-origin swearing (*fanden*, *satan*, *helvede*), *pis*, *lort*, English *fuck*, the mild particle *sgu*; slurs exist and are strong (not listed here) [I].
- **Use:** Judging how strong a word is when heard in media or conversation.
- **Pitfalls:** Learners misjudge strength both ways: English speakers hear *fuck* in Danish as strong when it is often mild; Spanish, pt-BR, French, Hindi and zh-Hans speakers may treat the religious words as mild when some are not [I].
- **Teach and prove:** recognition only (rank items by strength; choose who could say it where).
- **Sources:** CEFR via `can-do.md` [V-doc]; [I].

### `literary-and-journalistic-register`
- **Form:** Journalistic genres *leder*, *kronik*, *debatindlæg*, *klumme*, *reportage*, *anmeldelse*; the news triangle (*nyhedstrekanten*); literary narration in the past with the written s-past and *denne*-forms [I].
- **Use:** Reading quality press and literature.
- **Pitfalls:** All groups misread a *kronik* or *klumme* as news. French speakers transfer *chronique* to *kronik* (partly right) [I].
- **Teach and prove:** reading items (identify genre and features). Mainly recognition; one productive use = a short typed text following a named genre's conventions.
- **Sources:** CEFR via `can-do.md` [V-doc]; [I].

### `dialect-and-multiethnolect-awareness`
- **Form:** Dialect areas: Jutlandic (with West Jutlandic's article *æ* before the noun), Insular (Zealand, Funen, the southern islands) and Bornholmian; the multiethnolect of younger urban speakers, with loans such as *wallah*, *jalla*. The label *perkerdansk* is offensive and is not used by Okiri [I].
- **Use:** Recognising these varieties in media and life, described as varieties, not errors.
- **Pitfalls:** All groups take dialect forms for mistakes; learners copying multiethnolect forms can be misread socially [I].
- **Teach and prove:** recognition only (identify the variety; understand the content).
- **Sources:** PHON [I]; sociolinguistic literature [I]; map judgement call 9 [V-doc].

### `scandinavian-neighbour-languages`
- **Form:** Norwegian Bokmål is close to Danish in writing; Swedish differs more. False friends: *rolig* (Danish calm, Swedish fun), *frokost* (Danish lunch, Norwegian breakfast) [I].
- **Use:** Following Nordic colleagues and media, each speaking their own language.
- **Pitfalls:** All groups trust look-alike words; English speakers transfer Danish spelling values to Norwegian speech [I].
- **Teach and prove:** recognition only (reading and listening items with Norwegian and Swedish).
- **Sources:** [I].

### `officialese`
- **Form:** *afgørelse*, *klagevejledning*, *partshøring*, *bekendtgørelse*, *CPR-nummer*, *Digital Post*, *borger.dk*; abbreviations *jf.*, *iht.*, *vedr.*, *ifm.*, *bl.a.*, *evt.*, *mht.*; nominal style and s-passive [I].
- **Use:** Reading letters from municipalities, the tax agency and other authorities, and explaining them in plain Danish.
- **Pitfalls:** All groups struggle with abbreviations and nominal style; English speakers read *evt.* as "eventually" [I].
- **Teach and prove:** reading items and mediation (explain a letter plainly). One productive use = a correct plain-Danish explanation of an official letter.
- **Sources:** DU [I]; CEFR mediation via `can-do.md` [V-doc].

## C2

### `older-orthography`
- **Form:** The 1948 reform (adopted 22 March, in force 1 April 1948): capital initials on nouns abolished; *aa* replaced by *å* in ordinary words; *kunde, skulde, vilde* changed to *kunne, skulle, ville*. *aa* is kept in personal names; municipalities may use *aa* in local place names since 1984, and *Aarhus* returned to *aa* in 2011 [V, https://lex.dk/retskrivningsreformen_i_1948, read 2026-12-09]. Older literature also has plural verb forms [I].
- **Use:** Reading texts from before 1948 (Andersen first editions, Kalliope poems) and names.
- **Pitfalls:** All groups read capitalised nouns as proper names. German is not a served native language, so no learner has a positive transfer from capitalised nouns. *aa* is alphabetised as *å* [I].
- **Teach and prove:** recognition only (map old to modern spelling).
- **Sources:** lex.dk, *retskrivningsreformen i 1948* [V, read 2026-12-09]; RO on *aa* in place names [I].

### `stylistic-word-order`
- **Form:** Fronting for rhythm and contrast; end weight; extraposition with *det*; left dislocation with a resumptive *den / det / han* (speech); right dislocation; the inverted reporting clause after a quotation [I].
- **Use:** Full stylistic control over information structure in long texts and speech.
- **Pitfalls:** All groups use marked orders without the context that licenses them; Hindi and zh-Hans speakers transfer topic-comment orders without V2 [I].
- **Teach and prove:** transform for a given emphasis; typed writing. One productive use = a marked order used appropriately in a typed text.
- **Sources:** GDS, information structure [I].

### `connotation-and-nuance`
- **Form:** Loaded near-synonyms of public debate: *indvandrer*, *efterkommer* (official statistical terms), *nydansker*, *udlænding*, *flygtning*; evaluative pairs such as *sparsommelig / nærig* [I].
- **Use:** Choosing words that carry the intended stance in public debate.
- **Pitfalls:** All groups pick a word with an unintended connotation; English, Spanish, pt-BR and French speakers map their own loaded terms onto Danish ones [I].
- **Teach and prove:** choose-the-word by connotation; explain the difference. One productive use = a stance-appropriate choice in a typed text.
- **Sources:** CEFR via `can-do.md` [V-doc]; [I].

### `rare-and-literary-lexicon`
- **Form:** Rare and dated words: *thi*, *ej*, *atter*, *hvorledes*, *ligeledes*, *skønt* [I].
- **Use:** Literature, essays and formal speeches.
- **Pitfalls:** All groups use dated words in speech, sounding archaic [I].
- **Teach and prove:** recognition mostly (gloss the word). One productive use = a literary word used appropriately in a written item.
- **Sources:** CEFR via `can-do.md` [V-doc]; [I].

### `prosody-for-precision`
- **Form:** Full control of stress, stød, unit accent, rhythm and melody [I].
- **Use:** Signalling fine distinctions of focus and attitude.
- **Pitfalls:** All served groups lack stød and unit accent; zh-Hans speakers confuse it with tone, English speakers over-stress verbs [I].
- **Teach and prove:** Say-it with feedback only (D8). Not counted.
- **Sources:** PHON [I].

### `regional-accents`
- **Form:** Southern Jutlandic, West Jutlandic, the Funen melody, Bornholmian, Copenhagen speech at natural speed [I].
- **Use:** Following any speaker at natural speed.
- **Pitfalls:** All groups lose words with unfamiliar vowels or missing stød [I].
- **Teach and prove:** recognition only (listening items).
- **Sources:** CEFR via `can-do.md` [V-doc]; PHON [I].

### `allusion-and-wordplay`
- **Form:** Allusions to tales, songs, films and ads; compound puns [I].
- **Use:** Understanding and making allusions and sophisticated wordplay.
- **Pitfalls:** All groups miss allusions to shared Danish texts; Hindi and zh-Hans speakers have the least shared background [I].
- **Teach and prove:** recognition first; one productive use = an allusion used appropriately in writing.
- **Sources:** CEFR via `can-do.md` [V-doc]; [I].

### `building-consensus`
- **Form:** *enighed*, *kompromis*, *forlig*, *fælles fodslag*, *bred aftale*; frames *kan vi blive enige om* + noun, *leve med* (live with) in a question to the whole group, *mødes på midten* (meet in the middle) [I].
- **Use:** Danish meeting culture values agreement across the table [I].
- **Pitfalls:** Spanish, pt-BR and French speakers can be read as over-assertive; Hindi and zh-Hans speakers as over-deferent [I].
- **Teach and prove:** Scene target: a simulated meeting with two opposed positions given in the prompt. Pass = the reply names both positions fairly, proposes a concrete middle option with a consensus frame, and asks for agreement with a question, without a bare imperative. One productive use = one consensus move meeting all three criteria.
- **Sources:** CEFR via `can-do.md` [V-doc]; cultural note [I].

### `explaining-how-a-text-works`
- **Form:** Analysis vocabulary: *afsender*, *modtager*, *budskab*, *vinkling*, *appelformer* (*logos*, *etos*, *patos*), *kilde*, *ironi*, *underdrivelse* [I].
- **Use:** Explaining how a text presents facts and arguments, including slant and irony.
- **Pitfalls:** All groups miss slant carried by understatement; Romance speakers know the appeal terms (positive) [I].
- **Teach and prove:** Mediation task: a provided Danish news or opinion text, then a typed analysis in Danish of about 80–120 words. Pass = names the sender and intended reader, identifies the angle (*vinkling*) with one quoted word from the text, names one appeal form correctly, and points out one understatement or irony if the text has one. One productive use = an analysis meeting those criteria.
- **Sources:** CEFR via `can-do.md` [V-doc]; [I].

### `fine-modification`
- **Form:** Degree words *ret*, *temmelig*, *ganske* (ambiguous: "fairly" or "completely"), *en anelse*, *forholdsvis*, *særdeles*, *yderst*, *ikke ligefrem* [I].
- **Use:** Conveying finer shades of meaning.
- **Pitfalls:** *ganske* misread by all groups; English speakers equate *ret* with "right" [I].
- **Teach and prove:** choose-the-degree word. One productive use = a correct degree word in a free answer.
- **Sources:** CEFR via `can-do.md` [V-doc]; [I].

### `genre-conventions`
- **Form:** *ansøgning*, *referat*, *rapport*, *anmeldelse*, *kronik*, formal letter; the date with a full stop after the day (*9. december*), months lower case; headed sections in reports and *referater*; past tense and third person in a *referat*; the subject line (*Vedr.*) in letters [I].
- **Use:** Writing complex texts in their expected structure.
- **Pitfalls:** English speakers capitalise month names; all groups carry L1 genre structure [I].
- **Teach and prove:** Writing tasks, one per genre. For a typed *referat* of a provided meeting transcript: pass = date in the *9. december* format, headed sections (attendees, items, decisions), past tense throughout, no first-person opinion. For an *ansøgning*: pass = subject line, a reason for applying in the first paragraph, a closing with availability, *du* or a neutral register as the ad uses. One productive use = a text meeting its genre's checklist.
- **Sources:** CEFR via `can-do.md` [V-doc]; [I].

### `managing-online-friction`
- **Form:** *tale forbi hinanden* (talk past each other), *undskyld*, *misforståelse*, *jeg mente ikke* + clause (I did not mean), emoji softeners, the softening particles *lige* and *altså* [I].
- **Use:** Defusing misunderstandings online.
- **Pitfalls:** Irony misread in text by all groups [I].
- **Teach and prove:** Typed reply to a provided hostile or misread comment. Pass = acknowledges the other view, restates the writer's own point without irony, uses at least one softener (*undskyld*, a *tale forbi hinanden* frame or a softening particle), keeps the *du* register and contains no counter-attack. One productive use = a reply meeting all criteria.
- **Sources:** CEFR via `can-do.md` [V-doc].

### `self-repair-and-restructuring`
- **Form:** Fillers and repair markers: *øh*, *altså*, *ikke*, the word-search filler built on *hedde* ("what's it called"), *eller rettere* (or rather), *jeg mener* (I mean) [I].
- **Use:** Repairing so smoothly that listeners hardly notice.
- **Pitfalls:** L1 fillers (English "um", Spanish *este*, pt-BR *tipo*, French *euh*, zh-Hans *nàge*, Hindi *matlab*) carried over [I].
- **Teach and prove:** Say-it with a built-in difficulty: the prompt withholds one needed word. Pass = the speaker keeps going with a Danish filler or repair marker (not an L1 filler), paraphrases the missing word, and finishes the sentence with correct V2 order, with no switch to another language. One productive use = one repair meeting those criteria.
- **Sources:** CEFR via `can-do.md` [V-doc]; [I].

### `social-meaning-of-variation`
- **Form:** Copenhagen speech's dominance, dialect levelling, attitudes to regional and multiethnolect speech [I].
- **Use:** Understanding what variation signals.
- **Pitfalls:** Stereotyping speakers by all groups [I].
- **Teach and prove:** Recognition only: identify what a heard accent or form signals (region, generation, Copenhagen standard) and choose the attitude a speaker in a clip expresses; typed explanation tasks are practice only, not counted.
- **Sources:** CEFR via `can-do.md` [V-doc]; [I].

### `institutional-and-diplomatic-register`
- **Form:** Courts *byret*, *landsret*, *Højesteret*; *dom*, *tiltalte*, *anklager*, *forsvarer*; legal *nærværende*, *ovennævnte*, *påhviler*; *Hans Majestæt* [I].
- **Use:** Institutions, courts and formal public speech.
- **Pitfalls:** Hindi, zh-Hans and Romance speakers over-formalise; English speakers under-formalise [I].
- **Teach and prove:** Reading items for recognition; productive item: rewrite a provided neutral message as a short typed institutional text (60–100 words). Pass = formal salutation and closing, at least two items of institutional vocabulary used correctly, nominal style where natural, no colloquial forms or particles. One productive use = a text meeting those criteria.
- **Sources:** CEFR via `can-do.md` [V-doc]; [I].

### `cross-cultural-mediation`
- **Form:** Norms: *du*-culture, directness, humour and irony, punctuality, *hygge*, *Janteloven*; mediation frames *i Danmark* + clause, *det betyder ikke, at* + clause (it does not mean that) [I].
- **Use:** Mediating between Danish and other communities.
- **Pitfalls:** Stereotypes on both sides; all groups [I].
- **Teach and prove:** Mediation task: a provided cross-cultural misunderstanding (for example a direct refusal read as rude). Typed or spoken explanation in Danish. Pass = names the Danish norm involved, gives the other side's likely reading, avoids a stereotype or a value judgement, and suggests what each side could do. One productive use = an explanation meeting all four criteria.
- **Sources:** CEFR via `can-do.md` [V-doc]; [I].
