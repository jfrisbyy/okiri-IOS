# Swedish (sv): grammar and usage notes

```gate
language: sv
concepts: 232
written_by: workflow notes agents, 2026-12-09; review resolution 2026-12-09 (docs/curriculum/reviews/sv.md)
```

This file holds one grammar and usage note per concept of the Swedish curriculum map (`docs/curriculum/sv.md`), in map order and grouped by CEFR level, for lesson writers to teach and check each concept without inventing facts. Each entry gives the Form, Use, Pitfalls (with the native languages served: en, es, zh-Hans, hi, pt-BR, fr), Teach and prove, and Sources. Every factual claim in every field carries an evidence tag; a tag at the end of a field (or sentence) covers the claims of that field (or sentence) that carry no tag of their own. Tags: [V] verified on the date given with the source named, [V-doc] taken from an Okiri doc, [V-att] attested in a named corpus, [I] model knowledge, unverified. The notes were written by AI agents only; no native speaker of Swedish has checked them, so [I] claims are to be verified before they are relied on. A V tag on a rule sentence verifies the rule as the named source states it; example words inside that sentence stay unverified unless the source itself gives them. The evidence pass of 2026-12-09 is recorded in `docs/curriculum/reviews/sv.md`.

## A1

### `noun-gender-en-ett`
- **Form:** Two genders: common (*utrum*, article *en*) and neuter (*neutrum*, article *ett*) [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12-09]. About three quarters of nouns are common gender [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12-09]. Gender shows on the indefinite article (*en*/*ett*), the definite ending (`definite-suffix`), adjectives (`predicative-adjective-agreement`), possessives (*min*/*mitt*) and pronouns (*den*/*det*) [I]. Weak cues only: nouns for people are mostly *en*-words; most nouns ending in unstressed *-e* that are not people, and many in *-um*, are *ett*-words; *-ing*, *-het*, *-else* (mostly), *-tion*, *-are* are *en*-words [I].
- **Use:** Every noun is stored with its article from the first lesson; the gender decides every later agreement form [I]. There is no male/female split for nouns: *en* covers what masculine and feminine are in other languages (masculine and feminine merged into common gender in the standard language) [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12-09].
- **Pitfalls:** es, pt-BR, fr and hi speakers try to map masculine/feminine onto *en*/*ett* (Spanish *la casa* gives no clue to *ett hus*) [I]. en and zh-Hans speakers have no gender at all and drop or default everything to *en*; this is the most frequent agreement source error [I]. All learners over-use *en* for unknown nouns, which is statistically safe but wrong on frequent *ett*-words (*ett hus*, *ett barn*, *ett år*) [I].
- **Teach and prove:** Present nouns only with their article; choose-the-form (*en*/*ett*), typed fill-blank of the article, and later agreement items that depend on gender. One productive use = a correct *en*/*ett* on a noun in a typed or spoken answer where the article is required, not given in the prompt. Gender errors on rare nouns get a note, not a fail (`docs/curriculum/sv.md`, grading notes).
- **Sources:** en.wikipedia.org/wiki/Swedish_grammar, "Nouns" (common/neuter, roughly three quarters common, largely arbitrary), read 2026-12-09 [V]; Holmes & Hinchliffe, *Swedish: A Comprehensive Grammar*, nouns: gender [I] for the suffix cues; `docs/curriculum/sv.md`, contrast notes [V-doc].

### `definite-suffix`
- **Form:** Singular: *-en* or *-n* for *en*-words (*bil* → *bilen*, *flicka* → *flickan*), *-et* or *-t* for *ett*-words (*hus* → *huset*, *äpple* → *äpplet*) [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12-09]. Plural: *-na* after a plural in *-or*, *-ar*, *-er* (*bilarna*), *-a* after a plural in *-n* (*äpplena*), *-en* on *ett*-words with no plural ending (*husen*); *en*-words in *-are* drop the *e*: *lärarna* [I]. Nouns in unstressed *-el*, *-er*, *-en* lose that *e* in some forms (*fågel* → *fågeln*, *fåglar*) [I].
- **Use:** "The" is an ending, not a word, when no adjective comes before the noun [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12-09]. The definite form is also used where English uses a possessive with body parts and many generic and time phrases (`article-use-bare-nouns`) [I]. With an adjective in front, a front article is added as well (`double-definiteness`, A2) [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12-09].
- **Pitfalls:** en, fr, es, pt-BR and hi speakers (and English-dominant hi speakers) put a separate word before the noun (*den bil*) or use both indefinite and definite; zh-Hans speakers drop definiteness altogether [I]. Learners mix up *-en* as the singular common ending and *-en* as the neuter plural ending (*husen*) [I].
- **Teach and prove:** Transform indefinite → definite (singular, then plural), choose-the-form between *-en*/*-et*/*-na*, picture items "the one already mentioned". One productive use = a correctly formed definite noun (right ending for gender and number) produced in a typed or spoken answer.
- **Sources:** en.wikipedia.org/wiki/Swedish_grammar, "Articles and definite forms" (-en/-n, -et/-t, plural -na, -a, -en), read 2026-12-09 [V]; Holmes & Hinchliffe, nouns: definite declension [I].

### `noun-plurals`
- **Form:** Five plural types, named by ending: *-or* (most *en*-words in *-a*: *flicka* → *flickor*), *-ar* (many monosyllabic *en*-words and those in unstressed *-e*: *bil* → *bilar*, *pojke* → *pojkar*), *-er* (many *en*-words and loans with stressed final syllable: *bok*, *stad* → *städer*, *station* → *stationer*), *-n* (*ett*-words ending in a vowel: *äpple* → *äpplen*), no ending (*ett*-words ending in a consonant: *hus*; *en*-words in *-are* and *-er* for people: *lärare*) [I]. Frequent vowel changes: *man* → *män*, *fot* → *fötter*, *hand* → *händer*, *bok* → *böcker*, *tand* → *tänder*, *mus* → *möss* [I].
- **Use:** Each noun is learnt with its plural; prediction rules are only tendencies [I]. Plurals combine with definite *-na*/*-a*/*-en* [I].
- **Pitfalls:** en, es, pt-BR and fr speakers add a single universal plural (often *-er* or *-ar*) to every noun, and add an ending to zero-plural *ett*-words (*husar*) [I]. zh-Hans speakers omit plurals after numbers because Mandarin does not mark them [I]. hi speakers may expect gender-based plural endings [I].
- **Teach and prove:** Present each new noun as a triple (*en bil*, *bilar*); transform singular → plural; typed fill-blank after a numeral. One productive use = a correct plural form of a taught noun produced without the form shown.
- **Sources:** en.wikipedia.org/wiki/Swedish_grammar, "Plural forms" (declensions named after -or, -ar, -(e)r, -n, no ending), read 2026-12-09 [V]; Holmes & Hinchliffe, nouns: plural declensions [I] for the vowel-change plurals.

### `personal-pronouns`
- **Form:** *jag* (said *ja*), *du*, *han*, *hon*, *hen*, *den*, *det* (said *de*), *vi*, *ni*, *de* (said *dom*) [I]. *den* and *det* refer to things by the noun's gender; *det* is also the dummy subject [I].
- **Use:** A subject is obligatory in every main clause, including weather and existential sentences (*det*) [I]. *han*/*hon* are for people (and pets), *den*/*det* for things [I]. *hen* is the gender-neutral pronoun listed in SAOL (`gender-neutral-hen` later) [V Wikipedia Hen (pronomen), sv.wikipedia.org, read 2026-12-09]. *dom* is taught for speech from A1; *de* is the written subject form (`written-de-dem`, B1) [I].
- **Pitfalls:** es and pt-BR speakers drop the subject (pro-drop); zh-Hans speakers sometimes drop it in context [I]. en, fr and es speakers use *han*/*hon* for things with grammatical gender, or *det* for every thing (en "it") [I]. Learners write *dom* in formal writing (flagged from B1, not wrong at A1) [I].
- **Teach and prove:** Choose-the-form (*den*/*det*/*han* for a given noun), Say-it with the spoken forms, typed fill-blank of the subject. At A1–A2 typed items accept *dom*, *de* and *dem* for the third person plural in both functions; the *de*/*dem* choice is not tested before `written-de-dem` (B1). *hen* is a form met for recognition here; producing it is optional (register task at `gender-neutral-hen`, B2). One productive use = a correct subject pronoun, including *den*/*det* matched to a noun's gender.
- **Sources:** Holmes & Hinchliffe, pronouns: personal pronouns [I]; `docs/curriculum/sv.md`, spoken-forms decision (*dom*, *ja*, *de*) [V-doc].

### `present-tense-r`
- **Form:** One form for all persons ending in *-r*: group 1 *-ar* (*talar*), group 2 *-er* (*köper*, *stänger*), group 3 *-r* on short vowel-final stems (*bor*, *tror*), strong verbs mostly *-er* (*skriver*) [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12-09]. Irregular short forms: *är* (*vara*), *har* (*ha*), *gör* (*göra*), *vet* (*veta*), *ser* (*se*); *kan*, *vill*, *ska* and *måste* add no *-r* ending; *bör* ends in *r* as part of its stem (*böra*), and *får* has the normal present *-r* (*få*) [I].
- **Use:** The present covers present, habitual, ongoing and (with a time word) future action; there is no progressive form (`habit-and-progress-periphrases`) [I].
- **Pitfalls:** es, pt-BR, fr and hi speakers look for person endings that do not exist (positive once noticed) [I]. en speakers drop the *-r* on the model of "I talk", or add *-s* thinking of "he talks" [I]. Learners add *-r* to modals (*kanr*, *viller*) or drop it on group 3 verbs (*bo* for *bor*) [I].
- **Teach and prove:** Transform infinitive → present, choose-the-form, Say-it. One productive use = a correctly formed present-tense verb (including the irregular *är*, *har*, *gör*) in a produced answer.
- **Sources:** en.wikipedia.org/wiki/Swedish_grammar, "Conjugating verbs" (four groups, group 1 -ar), read 2026-12-09 [V]; Holmes & Hinchliffe, verbs: present tense [I].

### `vara-and-ha`
- **Form:** *vara* (present *är*, past *var*, supine *varit*), *ha* (present *har*, past *hade*, supine *haft*) [I].
- **Use:** *vara* for identity, origin, profession (no article: `jobs-vocab`), age (with *år* and *gammal*), states and location; *ha* for possession, family, illness labels (*ha ont*, *ha feber*) and time (*ha tid*) [I]. Hunger and thirst are adjectives with *vara*: *hungrig*, *törstig*; cold and warm are *frysa*/*vara kall*, *vara varm* [I].
- **Pitfalls:** es, pt-BR and fr speakers say "have hunger", "have years" (*tener hambre*, *avoir faim*, *ter 20 anos*) and transfer it to *ha* [I]. hi speakers may omit the copula in short answers [I]. en speakers add *en*/*ett* before a job after *är* [I].
- **Teach and prove:** Choose *är*/*har*; typed fill-blank in introductions; Say-it age and origin. One productive use = a correct choice of *är* or *har* in a produced answer about age, origin, job or possession.
- **Sources:** Holmes & Hinchliffe, verbs: *vara* and *ha*; nouns: omission of the article [I].

### `verb-second-word-order`
- **Form:** In a main clause the finite verb is the second element [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12-09]. If anything other than the subject comes first (a time word like *i dag*, a place, an object, a subordinate clause), the subject follows the verb (inversion) [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12-09].
- **Use:** Swedish often starts a sentence with time or place to link it to context, so inversion is constant in speech and writing [I]. The first slot can hold only one element [I].
- **Pitfalls:** en, es, pt-BR, fr and zh-Hans speakers keep subject before verb after a fronted adverbial (adverb, subject, verb): the most persistent error of all learners [I]. hi speakers, whose language is verb-final, put the verb late [I]. Learners also fill the first slot with two elements (time word plus subject before the verb) [I].
- **Teach and prove:** Word-order ordering items (tap to build), transform by fronting a time word, typed fill-blank of the verb in second position. One productive use = a produced main clause with a fronted non-subject and correct inversion. Graded by morpheme-level matchers on the finite verb's position (map grading notes).
- **Sources:** en.wikipedia.org/wiki/Swedish_grammar, "Syntax" (V2; fronted element followed by the finite verb), read 2026-12-09 [V]; Teleman et al., *Svenska Akademiens grammatik*, word order (positional scheme) [I].

### `questions-and-inversion`
- **Form:** Yes/no questions put the finite verb first [I]. Question words take the first slot with the verb second: *vad*, *vem*, *var* (where), *vart* (where to), *när*, *hur*, *varför*, *vilken*/*vilket*/*vilka* (agreeing with the noun), *hur mycket*, *hur många* [I].
- **Use:** Word order, not intonation, marks the question (`question-intonation`) [I]. *var* vs *vart* follows the place/direction split (`place-vs-direction-adverbs`) [I].
- **Pitfalls:** zh-Hans speakers leave the question word in place; hi speakers too (in-situ *kyā*/*kahāṁ* patterns) [I]. en speakers add a dummy "do" or keep subject before verb [I]. Most learners use *var* for direction; Swedes themselves blur *var*/*vart* in casual speech [I], but the standard distinction is taught.
- **Teach and prove:** Build-the-question ordering items, transform statement → question. A1 items test *var* only (*vart* recognised as a chunk); choose *var*/*vart* items belong to `place-vs-direction-adverbs` (A2). One productive use = a correctly ordered question (yes/no or with a question word) in a produced answer.
- **Sources:** Holmes & Hinchliffe, word order: questions; interrogative pronouns and adverbs [I].

### `inte-placement`
- **Form:** In a main clause *inte* follows the finite verb (and the subject, if inverted) [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12-09]. An unstressed object pronoun may come before *inte* with a simple verb (object shift: *ser honom inte*); with a full noun object, *inte* comes before it [I]. Short negative answers: *nej*, *inte jag*, *inte nu* [I].
- **Use:** The basic negation; position changes in subordinate clauses (`subordinate-clause-order`, A2), and *inte* + *någon* is the common negative pattern (`indefinite-pronouns`) [I].
- **Pitfalls:** en speakers put *inte* before the verb ("not" with "do"-support logic, *jag inte talar*); es, pt-BR and fr speakers do the same (*no hablo*, *não falo*) or copy French *ne... pas* bracketing [I]. hi speakers place the negator just before the verb (*nahīṁ*) [I]. zh-Hans speakers put *bù* before the verb and transfer it [I].
- **Teach and prove:** Transform affirmative → negative; ordering items; choose the slot for *inte*. One productive use = *inte* correctly placed after the finite verb in a produced main clause.
- **Sources:** Holmes & Hinchliffe, word order: position of sentence adverbs [I]; Teleman et al., *Svenska Akademiens grammatik*, negation and object shift [I].

### `ja-nej-jo`
- **Form:** *ja*, *nej*, *jo*; spoken variants *nä*, *japp*, *mm* [I]. Short answers repeat the subject as *det* and the finite verb or auxiliary (*det är det*-pattern, recognised as a chunk) [I].
- **Use:** *jo* answers "yes" to a negative question or contradicts a negative statement; *ja* to a negative question is ambiguous or wrong [I]. Short answers often repeat the auxiliary with *det* [I].
- **Pitfalls:** en, es, pt-BR, zh-Hans and hi speakers answer *ja* to a negative question; fr speakers know *si* and transfer well (positive: *jo* = *si*) [I]. zh-Hans and hi speakers may answer by agreeing with the proposition ("yes, I don't"), the reverse of the expected logic [I].
- **Teach and prove:** Listening items with a negative question and choose *ja*/*nej*/*jo*; Say-it answers. One productive use = *jo* produced correctly in answer to a negative question.
- **Sources:** Holmes & Hinchliffe, interjections and answers (*jo*) [I].

### `modal-verbs-bare-infinitive`
- **Form:** *kan* (*kunna*), *vill* (*vilja*), *ska* (*skola*; written *skall* recognition only), *måste*, *får* (*få*), *bör* (*böra*) + bare infinitive [I]. *behöver* may take *att* or not [I]. *kan*, *vill*, *ska* and *måste* take no *-r* ending; *bör* ends in *r* as part of its stem (*böra*), and *får* is *få* + *-r* [I].
- **Use:** Ability and possibility (*kan*), wish (*vill*), plan, intention or instruction (*ska*), obligation (*måste*), permission (*får*), advice (*bör*) [I]. *får* + infinitive can also mean have to or get to, and context decides [I]. *får inte* = must not; *måste inte* = need not, so *behöver inte* is the usual "don't have to" [I].
- **Pitfalls:** en speakers say *måste inte* for "must not" (should be *får inte*); fr, es and pt-BR speakers may insert *att* after *måste* on the model of periphrases that take a linker (*avoir à*, *tener que*, *ter que*) [I]. All learners conjugate the infinitive after the modal (*kan talar*) [I]. *vill* + noun is impossible: wanting a thing needs *vill ha* (`gilla-and-tycka-om`) [I]. en, es, pt-BR and fr speakers read *får* as permission only and miss the have-to reading [I].
- **Teach and prove:** Choose the modal for a situation, typed fill-blank of the bare infinitive, transform with negation, choose-the-meaning for *får* (permission or have to). One productive use = a modal + bare infinitive correctly formed in a produced answer.
- **Sources:** Holmes & Hinchliffe, verbs: modal auxiliaries [I].

### `infinitive-with-att`
- **Form:** *att* (said *å*) + infinitive after most non-modal verbs (*lova att*, *glömma att*, *vägra att*) [I], adjectives (*lätt att*, *roligt att*) and nouns (*tid att*). *att* is optional or usually dropped after some verbs: *börja*, *sluta*, *försöka*, *tänka* (intend), *behöva*, *slippa*, *hinna* [I].
- **Use:** The general infinitive marker; it is distinct from the conjunction *att* "that" though both are spelt and often said the same [I].
- **Pitfalls:** en speakers equate *att* with "to" and use it after modals (*kan att*); fr, es and pt-BR speakers use *för att* where only *att* belongs (calques of *pour*, *para*) [I]. All learners spell *å* in writing from speech (accepted only in informal tasks), and write *och* for *att* and vice versa, since both are said *å* [I].
- **Teach and prove:** Choose *att* or nothing after a given verb; typed fill-blank; a choose *och*/*att* dictation item (*att* before an infinitive, *och* between clauses or after a posture verb, `habit-and-progress-periphrases`). One productive use = *att* + infinitive used correctly after a verb or adjective that requires it.
- **Sources:** Holmes & Hinchliffe, verbs: the infinitive and the infinitive marker [I]; `docs/curriculum/sv.md`, spoken-forms decision (*å*) [V-doc].

### `imperative-forms`
- **Form:** The verb stem: group 1 and 3 = the infinitive (*tala*, *bo*), group 2 and strong verbs = infinitive minus *-a* (*stäng*, *köp*, *skriv*, *spring*) [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12-09]. Negative: *inte* after the imperative (*glöm inte*) [I].
- **Use:** Instructions, signs and recipes [I]. Social requests are softened with *kan du...*, *får jag...*, *tack* (`polite-requests`); a bare imperative to a person is normal between friends and in instructions, not rude in itself in short phrases [I].
- **Pitfalls:** en and zh-Hans speakers use the infinitive with *-a* for group 2 verbs (*stänga!*) [I]. fr, es and pt-BR speakers look for a polite plural imperative (there is none; *ni* is not used for politeness) [I]. hi speakers expect a politeness-graded imperative (*karo*/*kījie*) and may feel the bare stem is rude [I].
- **Teach and prove:** Transform infinitive → imperative; read signs (recognition); Say-it an instruction. One productive use = a correctly formed imperative (group 2 or strong verb) in a produced instruction.
- **Sources:** Holmes & Hinchliffe, verbs: the imperative [I].

### `object-pronouns`
- **Form:** *mig* (said *mej*), *dig* (*dej*), *honom*, *henne*, *hen*, *den*, *det*, *oss*, *er*, *dem* (*dom*); reflexive *sig* (*sej*) [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12-09].
- **Use:** After verbs and prepositions [I]. *sig* appears first as part of reflexive verbs (`reflexive-verbs`, A2) [I]. Written *mig*/*dig*/*sig* are pronounced with *-ej*; *dem* is said *dom* [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12-09].
- **Pitfalls:** en speakers write *mej* in formal writing or pronounce *mig* with a final *g*; es, pt-BR and fr speakers put object pronouns before the verb (clitic order: *me ve*) [I]. zh-Hans speakers reuse the subject form (Mandarin uses one form) [I]. hi speakers may use the subject form as the object [I].
- **Teach and prove:** Choose subject vs object form; Say-it with *mej*/*dej*/*dom*; typed fill-blank accepting written or spoken forms (*dom*, *de* or *dem*; *mej* or *mig*; *dej* or *dig*; *sej* or *sig*). The *de*/*dem* distinction is tested in choose-the-form items only from B1 (`written-de-dem`); *hen* is met for recognition, production optional. One productive use = a correct object pronoun after a verb or preposition.
- **Sources:** Holmes & Hinchliffe, pronouns: object forms [I]; `docs/curriculum/sv.md`, spoken-forms decision [V-doc].

### `possessive-determiners`
- **Form:** *min*/*mitt*/*mina*, *din*/*ditt*/*dina*, *vår*/*vårt*/*våra*, *er*/*ert*/*era*, reflexive *sin*/*sitt*/*sina* (A2), agreeing with the thing owned; *hans*, *hennes*, *hens*, *dess*, *deras* do not change [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12-09]. The noun stays indefinite: *min bil*, not *min bilen* [I].
- **Use:** Ownership and relationships [I]. An adjective between possessive and noun takes the *-a* form (`weak-adjective-after-possessive`) [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12-09]. In speech possessives can also follow a definite noun (*bilen min*), mostly informal and family words [I].
- **Pitfalls:** fr, es and pt-BR speakers make the possessive agree with the owner's gender, or (pt-BR) use the definite noun after it on the model of *o meu carro*, though pt-BR usage of the article varies [I]. en speakers forget *mitt* with *ett*-words (*min hus*) [I]. zh-Hans speakers add the definite ending (*min bilen*) [I]. hi speakers expect agreement with the possessed noun's gender (close in principle, different categories) [I].
- **Teach and prove:** Choose *min*/*mitt*/*mina*; transform with a new noun; typed fill-blank. One productive use = a possessive agreeing with an *ett*-noun or a plural, with the noun left indefinite.
- **Sources:** en.wikipedia.org/wiki/Swedish_grammar, "Personal pronouns" (min/mitt/mina inflect like adjectives; hans invariable), read 2026-12-09 [V]; Holmes & Hinchliffe, pronouns: possessives [I].

### `genitive-s`
- **Form:** *-s* added with no apostrophe: *Annas*, *pappas*, *Sveriges* [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12-09]. Names already ending in *-s*, *-x* or *-z* take no extra *s* and may take an apostrophe in writing (*Lars'*) [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12-09]. The owned noun stays indefinite: *Annas bil* [I].
- **Use:** Possession with names and nouns, and many fixed time and place phrases [I]. Longer phrases with *av* or *till* exist but *-s* is the default [I].
- **Pitfalls:** en speakers write the apostrophe (*Anna's*), a frequent spelling error; fr, es and pt-BR speakers use *av* or *till* phrases like *de*/*of* everywhere; all learners make the owned noun definite (*Annas bilen*) [I]. hi speakers transfer *kā*/*kī* agreement [I].
- **Teach and prove:** Transform "X of Y" into the *-s* genitive; typed spelling item (no apostrophe). One productive use = a correctly written *-s* genitive with an indefinite noun.
- **Sources:** Holmes & Hinchliffe, nouns: the genitive [I]; en.wikipedia.org/wiki/Swedish_grammar, "Genitive" section exists, read 2026-12-09 [V]; Språkrådet, *Svenska skrivregler*, apostrophe [I].

### `predicative-adjective-agreement`
- **Form:** After *är*/*blir*: base form for an *en*-word subject (*stor*), *-t* for an *ett*-word subject (*stort*), *-a* in the plural (*stora*) [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12-09; the article states it for *är*, not for *blir*]. Spelling adjustments: *-d* after a long vowel becomes *-tt* (*röd* → *rött*), long vowel + *-t* doubles (*vit* → *vitt*), *-d* after a consonant becomes *-t* (*hård* → *hårt*); *ny* → *nytt* [I]. Invariable: *bra*, *kul*, *slut*, and most adjectives in *-a* and many colour loans (*rosa*, *lila*) [I]; *liten* → *litet*, plural *små*.
- **Use:** Describing a subject; *det är* + *-t* form for general statements (*det är roligt*) [I].
- **Pitfalls:** en and zh-Hans speakers never inflect (*huset är stor*); fr, es and pt-BR speakers inflect for masculine/feminine and miss the neuter *-t*; hi speakers transfer the *-ā*/*-ī* gender pattern [I]. All learners over-generalise *-t* to plurals [I].
- **Teach and prove:** Choose the form for a given subject; typed fill-blank. One productive use = a correctly agreeing predicative adjective with an *ett*-word or plural subject.
- **Sources:** en.wikipedia.org/wiki/Swedish_grammar, "Strong inflection" (neuter -t, plural -a), read 2026-12-09 [V]; Holmes & Hinchliffe, adjectives: indefinite declension and spelling rules [I].

### `det-finns-existential`
- **Form:** *det finns* (present), *det fanns* (past), *det har funnits* + indefinite noun; contrasted with *det är* + noun or adjective [I]. *finnas* is a deponent verb (`deponent-verbs`, B1) met here as a chunk [I].
- **Use:** "There is/are" for existence and availability (*det finns kaffe*); *det är* identifies or describes [I]. A specific located thing uses a position verb (`position-and-placement-verbs`) or *vara* [I].
- **Pitfalls:** en speakers translate "there is" as *där är*; fr speakers render *il y a* as *det har*, es and pt-BR speakers *hay*/*tem* as *det har* or a subjectless *har*; zh-Hans speakers use *ha* (*yǒu*) for existence; hi speakers use *vara* with a locative [I]. Learners also use *det finns* with definite nouns [I].
- **Teach and prove:** Choose *det finns* vs *det är*; translate "there is"; scene target in a shop or town. One productive use = *det finns* + indefinite noun used correctly.
- **Sources:** Holmes & Hinchliffe, existential sentences [I].

### `basic-prepositions-time-place`
- **Form:** *i* (in, in towns and countries, in rooms), *på* (on; and "at/in" for many institutions, events and workplaces: *på jobbet*, *på bio*, *på restaurang*, *på posten*; islands: *på Gotland*), *till* (to), *från* (from), *med* (with, by a vehicle), *hos* (at someone's place) [I]. Time: *på måndag* (coming Monday), *i januari*, *klockan tre* [I].
- **Use:** *i* vs *på* for places is largely lexical and learnt with each place noun; *hos* has no single-word English or Romance equivalent (fr *chez* is close, positive transfer for fr) [I].
- **Pitfalls:** en speakers use *på* only for surfaces and *i* for "at"; es and pt-BR speakers map *en*/*em* to *i* everywhere; zh-Hans speakers drop prepositions or use *i* for all locations; hi speakers rely on postpositions and may put the word after the noun [I]. All learners say *till hemma* or *på hemma* (should be *hemma*, `place-vs-direction-adverbs`) [I].
- **Teach and prove:** Choose *i*/*på*/*hos* for a place noun; typed fill-blank for days, months, clock times. One productive use = a correct place or time preposition with a taught noun in a produced answer.
- **Sources:** en.wikipedia.org/wiki/Swedish_grammar, "Prepositions of location", "Prepositions of time" sections exist, read 2026-12-09 [V]; Holmes & Hinchliffe, prepositions *i* and *på* [I].

### `conjunctions-och-men-eller-for`
- **Form:** Coordinating *och* (said *å*), *men*, *eller*, *för* (because), *så* (so) [I]. They do not count as the first element: the clause after them keeps its own word order (no inversion by the conjunction itself) [I].
- **Use:** Joining main clauses [I]. *för* is a coordinator "for, because" and is informal-neutral; *eftersom* is the subordinating "because" (`subordinating-conjunctions`) [I].
- **Pitfalls:** en, es, pt-BR and fr speakers invert after *och* or *men* when no adverbial is fronted, or fail to invert after *så* when it is followed by a fronted element [I]. All learners treat *för* like *eftersom* and move *inte* [I]. zh-Hans and hi speakers often omit *och* between clauses [I].
- **Teach and prove:** Join-two-clauses items; choose the conjunction. One productive use = two main clauses joined with a coordinator and correct word order in each.
- **Sources:** Holmes & Hinchliffe, conjunctions: coordinating [I].

### `compound-nouns`
- **Form:** Compounds are written as one word; the last part decides gender and plural (*ett kök* + *en stol*: *en köksstol*) [I]. Linking elements: *-s-* (*köksbord*), sometimes *-e-*, *-u-* or *-o-*, or a dropped final *-a* (*kyrka* → *kyrk-*) [I]. Stress and accent 2 (`compound-word-accent`) [I].
- **Use:** The main way Swedish makes new words; very frequent in signs, menus and admin texts [I].
- **Pitfalls:** en speakers write compounds as two words (*särskrivning*), which can change the meaning; fr, es and pt-BR speakers reverse the order (*de*-phrase logic: head first) [I]. zh-Hans speakers handle head-final compounds well (positive) but must learn the gender of the last part [I]. hi speakers also have head-final compounds (positive) [I].
- **Teach and prove:** Build-the-compound items from two parts; choose the gender from the last part; spelling items. One productive use = a correctly written one-word compound with the gender of its last part.
- **Sources:** Holmes & Hinchliffe, word formation: compounds and linking elements [I]; Språkrådet, *Svenska skrivregler*, *särskrivning* [I]; `docs/curriculum/sv.md`, vocabulary targets (compound rule) [V-doc].

### `past-tense-frequent-verbs`
- **Form:** Chunks before the system: *var*, *hade*, *gick*, *gjorde*, *åkte*, *köpte*, *sa* (written also *sade*, recognised), *såg*, *kom*, *fick*, *tog* [I].
- **Use:** Late A1, to talk about yesterday and the weekend; the full groups arrive at A2 (`past-tense-verb-groups`) [I]. *sa* is the normal spoken and written form [I].
- **Pitfalls:** en speakers regularise strong verbs (*gådde*); es, pt-BR and fr speakers use the perfect (*har gått*) with a past time word, on the model of *passé composé* (fr especially) [I]. zh-Hans speakers use the present plus a time word (Mandarin marks time lexically) [I].
- **Teach and prove:** Choose the past form from a set; Say-it about yesterday. One productive use = a correct past form of one of the listed verbs with a past time context.
- **Sources:** Holmes & Hinchliffe, verbs: strong and irregular verbs [I]; `docs/curriculum/sv.md`, spoken-forms decision (*sa*) [V-doc].

### `gilla-and-tycka-om`
- **Form:** *gillar* (+ noun or *att* + infinitive), *tycker om* (particle verb, stress on *om*), *vill ha* (+ noun), *tycker* (+ *att*-clause or adjective: *tycker att*, *tycker det är*) [I].
- **Use:** *gillar* is informal-neutral; *tycker om* neutral and also "be fond of" people [I]. *tycker* without *om* gives an opinion; *tror* means believe or guess (`confusable-everyday-verbs`) [I]. *vill* + noun is impossible [I].
- **Pitfalls:** en speakers say *jag vill en kaffe* (want + noun); es, pt-BR and fr speakers transfer *gustar*/*plaire* structures (thing as subject) [I]. All learners drop *om* or stress *tycker* instead of *om*, which turns it into "think about" (`particle-verb-stress`) [I]. hi speakers transfer the dative-experiencer construction (*mujhe pasand hai*) [I].
- **Teach and prove:** Choose *gillar*/*tycker om*/*vill ha*/*tycker*; Say-it with particle stress. One productive use = *tycker om* or *vill ha* used correctly with a noun or infinitive.
- **Sources:** Holmes & Hinchliffe, particle verbs; verbs of liking and thinking [I].

### `demonstratives-den-har`
- **Form:** *den här*, *det här*, *de här* (*dom här*), *den där*, *det där*, *de där* + the definite noun (*den här bilen*) [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12-09]. Written *denna*, *detta*, *dessa* + usually indefinite noun (*denna bil*) recognised at A1, produced in writing from B1 [I].
- **Use:** Pointing near and far in speech [I]. *det här* and *det där* also stand alone as pronouns for situations [I].
- **Pitfalls:** en, fr, es and pt-BR speakers leave the noun indefinite after *den här* (*den här bil*) or add *där*/*här* inconsistently; zh-Hans speakers omit the definite ending [I]. Learners use *denna* in speech, which sounds bookish [I].
- **Teach and prove:** Choose *den här*/*det här*/*de här* for a noun; transform indefinite → demonstrative phrase. One productive use = *den här*/*det här* with the correct gender and a definite noun.
- **Sources:** Holmes & Hinchliffe, pronouns: demonstratives [I]; `docs/curriculum/sv.md`, spoken-forms decision (*denna* recognition) [V-doc].

### `everyday-vocab`
- **Form:** Core nouns, verbs and function words for people, things and daily life, roughly the A1 band of the Swedish Kelly list and SVALex A1 entries; each noun with *en*/*ett* and plural [I].
- **Use:** The base for all A1 scenes; selected by frequency, not by topic alone [I].
- **Pitfalls:** Gender learnt without the article; English-looking words assumed to match (*barn* "child", *gift* "married/poison" for en speakers) [I]. Compounds treated as unknown words instead of decomposed [I].
- **Teach and prove:** Picture choose, typed translation, listen-and-pick. One productive use = the word produced with its correct article in a typed or spoken answer.
- **Sources:** Språkbanken Text, *Swedish Kelly list* and *SVALex* (CEFR tags, per `docs/curriculum/sv.md`, vocabulary targets) [V-doc]; individual word choices [I].

### `numbers-time`
- **Form:** *noll* to *tusen*; *en*/*ett* agree as "one"; spoken forms: *sju* with the sj-sound, *tjugo* (often *tjugi*/*tjugo*), *fyrtio* said *förti*, *femtio* *femti*, *sextio* *sexti*, *sjuttio* *sjutti* [I]. Prices in *kronor* (*kr*) and *öre*; phone numbers in pairs or groups [I]; 24-hour clock in timetables; *halv tre* = 2:30 (half before three), *kvart i*, *kvart över*, *fem i*, *tio över*.
- **Use:** Prices, times, dates (ordinals: *första*, *andra*, *tredje*), phone numbers, ages [I].
- **Pitfalls:** en, es, pt-BR and fr speakers read *halv tre* as 3:30 (es *tres y media*, en "half three" in British English means 3:30) [I]. Learners say the written *-tio* forms [I]. hi and zh-Hans speakers use their own grouping for long numbers [I].
- **Teach and prove:** Listen-and-type numbers, clock-reading items, price dictation. One productive use = a time with *halv* or *kvart* or a price said or typed correctly.
- **Sources:** en.wikipedia.org/wiki/Swedish_grammar, "Numerals" section exists, read 2026-12-09 [V]; spoken forms and clock expressions [I].

### `family-vocab`
- **Form:** *mamma*, *pappa*, *förälder*, *barn*, *son*, *dotter* (pl. *döttrar*), *bror* (pl. *bröder*), *syster*, *syskon*, the transparent grandparent, aunt and uncle compounds (*mormor*, *farmor*, *morfar*, *farfar*, *moster*, *faster*, *morbror*, *farbror*), *kusin*, *sambo*, *partner*, *man*, *fru* [I]. A1 band [I].
- **Use:** Introductions and talking about family; *sambo* (cohabiting partner) is a normal, neutral status in Sweden [I].
- **Pitfalls:** en, es, pt-BR and fr speakers must learn that grandparents, aunts and uncles are specified by side (mother's or father's); hi and zh-Hans speakers have side-specific kin terms (positive) [I]. Irregular plurals (*bröder*, *döttrar*) are missed [I].
- **Teach and prove:** Family-tree build items, typed compounds. One productive use = a side-specific kin term used correctly.
- **Sources:** Holmes & Hinchliffe, nouns: irregular plurals [I]; word list [I].

### `food-drink-vocab`
- **Form:** Foods, drinks and meals (*frukost*, *lunch*, *middag*, *kvällsmat*), menu and shopping-list words; *fika* as noun and verb [I]. Mostly A1–A2 band [I]. Mass nouns (*mjölk*, *kaffe*, *bröd*) without plural [I].
- **Use:** Ordering (`everyday-transactions`), shopping, recipes [I]. *middag* is the evening main meal in most usage [I].
- **Pitfalls:** en speakers: *glass* means ice cream (false friend); *kaka* vs *tårta* vs *bulle* [I]. fr, es and pt-BR speakers add plurals to mass nouns [I]. Gender traps: *ett bröd*, *ett vin*, *ett ägg* [I].
- **Teach and prove:** Menu reading, picture choose, scene target in a café. One productive use = ordering an item with the correct article or quantity.
- **Sources:** Word list [I]; Kelly/SVALex bands per `docs/curriculum/sv.md` [V-doc].

### `home-vocab`
- **Form:** Rooms (*kök*, *vardagsrum*, *sovrum*, *badrum*, *hall*), furniture and household objects; many *ett*-words (*ett kök*, *ett rum*, *ett bord*, *ett fönster*) [I]. A1 band [I].
- **Use:** Describing a home, renting (`housing-vocab`, B1), placement verbs (`position-and-placement-verbs`) [I].
- **Pitfalls:** Gender traps on frequent *ett*-words; *rum* means room, not "rum"; *lägenhet* (flat) vs *hus* [I]. es and pt-BR speakers confuse *i* and *på* for rooms and floors (*på andra våningen*) [I].
- **Teach and prove:** Picture choose, typed label, describe-a-room scene. One productive use = a room or furniture noun with its correct article.
- **Sources:** Word list [I].

### `colors-vocab`
- **Form:** *röd*, *blå*, *grön*, *gul*, *svart*, *vit*, *grå*, *brun*, *orange*, *rosa*, *lila* with *-t*/*-a* forms (*rött*, *blått*, *svarta*); *rosa*, *lila* and usually *orange* invariable [I].
- **Use:** Describing things; agreement practice in a small closed set [I].
- **Pitfalls:** en and zh-Hans speakers skip agreement; spelling of *rött*, *vitt*, *blått*; fr, es and pt-BR speakers place the colour after the noun [I].
- **Teach and prove:** Choose the form for *en*/*ett*/plural; typed fill-blank. One productive use = a colour with the correct agreement form.
- **Sources:** en.wikipedia.org/wiki/Swedish_grammar, "Adjectives" (neuter -t, plural -a), read 2026-12-09 [V]; individual colour forms [I].

### `body-vocab`
- **Form:** *huvud*, *arm*, *hand* (*händer*), *fot* (*fötter*), *ben*, *öga* (*ögon*), *öra* (*öron*), *tand* (*tänder*), *mage*, *rygg*, *hals*, *näsa*, *mun*, *hår* [I].
- **Use:** Health (`health-vocab`), describing people; body parts with the definite form, not a possessive (*ont i magen*) [I].
- **Pitfalls:** Irregular plurals (*ögon*, *öron*, *fötter*); en speakers use *min* with body parts; *ben* covers both leg and bone [I]. *hår* is a mass noun [I].
- **Teach and prove:** Picture label, plural transform. One productive use = a body part with a correct irregular plural or definite form.
- **Sources:** Holmes & Hinchliffe, nouns: irregular plurals [I].

### `clothing-vocab`
- **Form:** *tröja*, *byxor* (plural only), *jacka*, *skor*, *klänning*, *kjol*, *skjorta*, *mössa*, *strumpor*, sizes (*storlek*, S/M/L); *prova*; *ha på sig* and *ta på sig* as fixed chunks, not tested for pronoun or particle placement before `reflexive-verbs` and `particle-verbs` (A2) [I].
- **Use:** Shopping and weather [I]. *byxor* is plural (like en "trousers") [I].
- **Pitfalls:** es, pt-BR and fr speakers use singular *byxa*; *kostym* (suit) false friend for en speakers (costume) [I]. Sj-sound in *skjorta*, tj-sound in *kjol* [I].
- **Teach and prove:** Picture choose, scene target in a shop. One productive use = a clothing noun with its correct number and article.
- **Sources:** Word list [I].

### `weather-vocab`
- **Form:** *sol*, *regn*, *snö*, *vind*, *moln*, *grader*, *varmt*, *kallt*; verbs *regnar*, *snöar*, *blåser*; *det* as subject [I].
- **Use:** Small talk, forecasts; temperatures in Celsius with *plus*/*minus* [I].
- **Pitfalls:** es and pt-BR speakers drop *det* (*regnar*); fr speakers use *göra* (*il fait*) as *det gör kallt*; en speakers say *det är regnar* [I]. Adjective in *-t* after *det är* [I].
- **Teach and prove:** Forecast reading, Say-it the weather. One productive use = a weather statement with *det* + verb or *det är* + *-t* adjective.
- **Sources:** Word list [I]; dummy *det* per Holmes & Hinchliffe, pronouns [I].

### `places-town-vocab`
- **Form:** *affär*/*butik*, *apotek*, *bank*, *station*, *sjukhus*, *vårdcentral*, *bibliotek*, *skola*, *torg*, *systembolaget*, with *i* or *på* (*på apoteket*, *på stationen*, *i affären*) [I].
- **Use:** Signs, directions and errands; the preposition is learnt with each place [I].
- **Pitfalls:** *i* vs *på* choice (all learners); *bio* means cinema; gender of *ett apotek*, *ett sjukhus*, *ett bibliotek* [I].
- **Teach and prove:** Sign reading, choose *i*/*på*. One productive use = a place noun with its correct preposition.
- **Sources:** Word list and preposition pairings [I].

### `directions-vocab`
- **Form:** *vänster*, *höger*, *rakt fram*, *till vänster*, *till höger*, *bredvid*, *mitt emot*, *bakom*, *framför*, *mellan*, *hörn*, *korsning*; *svänga*, *gå* [I].
- **Use:** Asking and giving directions; instructions with the imperative [I].
- **Pitfalls:** *till vänster* (to the left) vs *på vänster sida*; en speakers stress the verb in particle-like phrases; *mitt emot* written as two words [I].
- **Teach and prove:** Map task listening, Say-it directions. One productive use = a direction phrase used correctly in a route instruction.
- **Sources:** Word list [I].

### `jobs-vocab`
- **Form:** Job titles, mostly with one form for all genders (*lärare*, *läkare*, *sjuksköterska*, *ingenjör*, *kock*, *chef*, *säljare*, *studerande*/*student*) [I]. No article after *är* with a job [I].
- **Use:** Introductions; *-are* agent nouns are zero-plural *en*-words [I].
- **Pitfalls:** en, fr, es and pt-BR speakers add *en* (*jag är en lärare*); es, pt-BR, fr and hi speakers look for a female form (*-inna* is mostly dated [I]). *chef* = boss (false friend for en speakers; *kock* = cook) [I].
- **Teach and prove:** Introduce-yourself scene; choose with/without article. One productive use = *är* + job with no article.
- **Sources:** Holmes & Hinchliffe, nouns: omission of the article [I].

### `days-months-seasons`
- **Form:** *måndag*... *söndag*, *januari*... *december*, *vår*, *sommar*, *höst*, *vinter*, all lower case [I]. *på måndag* (coming), *i måndags* (last), *på måndagar* (habitually), *i januari*, *i sommar* (this summer), *på sommaren* (in summers generally) [I].
- **Use:** Dates and plans; date format day-month (*den 3 maj*) [I].
- **Pitfalls:** en speakers capitalise days and months (es, pt-BR and fr write them lower case too: positive transfer) [I]. zh-Hans and hi speakers number months and may avoid the names [I]. All learners miss *i måndags* for last Monday and read *på måndag* as habitual [I].
- **Teach and prove:** Choose *på måndag*/*i måndags*; calendar items. One productive use = a day or month with the correct preposition and lower case.
- **Sources:** Holmes & Hinchliffe, prepositions of time [I]; Språkrådet, *Svenska skrivregler*, lower case [I].

### `common-adjectives`
- **Form:** Frequent adjectives after *är*: *stor*, *liten*, *ny*, *gammal*, *bra*, *dålig*, *fin*, *rolig*, *tråkig*, *dyr*, *billig*, *varm*, *kall*, with *-t* and *-a* forms; irregular *liten* (*litet*, *små*), *gammal* (*gamla*), *ny* (*nytt*) [I].
- **Use:** Predicative description at A1; attributive use at A2 [I].
- **Pitfalls:** en speakers: *rolig* = fun (not "rolling"); fr, es, pt-BR: *fin* = nice (es *fin* = end); *bra* invariable but learners add *-t* [I].
- **Teach and prove:** Choose the agreement form; opposites pairs. One productive use = an adjective with the right agreement after *är*.
- **Sources:** Holmes & Hinchliffe, adjectives [I].

### `common-verbs`
- **Form:** The 100 or so most frequent verbs (*vara*, *ha*, *göra*, *gå*, *komma*, *ta*, *få*, *se*, *säga*, *veta*, *tycka*, *tro*, *åka*, *bo*, *jobba*, *äta*, *dricka*), with group, present and irregular past marked, and particle verbs flagged (*tycka om*, *komma ihåg*) [I].
- **Use:** All A1 production; group 1 *-ar* verbs are the productive majority [I].
- **Pitfalls:** *gå* (walk/go on foot) vs *åka* (go by vehicle) for en, es, pt-BR, fr speakers (`confusable-everyday-verbs`); *få* has several meanings (get, may, have to) [I].
- **Teach and prove:** Present-tense transform, picture choose. One productive use = a frequent verb correctly conjugated in a produced answer.
- **Sources:** en.wikipedia.org/wiki/Swedish_grammar, "Conjugating verbs" (group 1 about 80% of verbs, only productive group), read 2026-12-09 [V]; word selection by Kelly/SVALex [V-doc, `docs/curriculum/sv.md`].

### `vowel-length-and-quantity`
- **Form:** In a stressed syllable either the vowel is long and the following consonant short, or the vowel is short and the consonant long [I]. Spelling: a double consonant (or *ck*) marks a short vowel (*tak* vs *tack*, *glas* vs *glass*, *vit* vs *vitt*) [I].
- **Use:** Quantity distinguishes many word pairs and is the main intelligibility feature of Swedish for learners [I].
- **Pitfalls:** es, pt-BR, fr and zh-Hans speakers have no phonemic vowel length and make all vowels medium; en speakers lengthen by vowel quality not duration and diphthongise long vowels [I]. hi speakers have vowel length (positive) but may not lengthen the consonant [I].
- **Teach and prove:** Minimal-pair listening (choose which word), forced-choice or constrained-vocabulary Say-it pairs (*tak* / *tack*), spelling choose single vs double consonant; Say-it gives feedback only until phoneme scoring exists (phonology Scoring field). Practice evidence; not counted for level-up (D8).
- **Sources:** `docs/curriculum/sv.md`, pronunciation inventory notes [V-doc]; Riad, *The Phonology of Swedish* (2014), quantity [I].

### `nine-vowels`
- **Form:** Vowel letters *a, e, i, o, u, y, å, ä, ö*, each long and short: 17 vowel phonemes in EUR's count, 18 in Wikipedia's for most dialects, where short *e* and *ä* stay apart [V-doc: `docs/curriculum/phonology/sv.md` § Inventory]. *o* is often /uː/ (*sol*, *bo*) and sometimes /oː/; long *u* is a close central rounded vowel; *y* is a close front rounded vowel; short *e* and *ä* merge in central Swedish; *ä* and *ö* open before *r* [V Wikipedia Swedish phonology, en.wikipedia.org, read 2026-12-09].
- **Use:** Vowel quality separates words (*ful* vs *fyl*-type pairs, *sju* vs *sjö*) [I].
- **Pitfalls:** es, pt-BR and hi speakers lack front rounded vowels and say *y* as *i* or *u*; en speakers diphthongise; zh-Hans speakers can use pinyin *ü* for *y* (positive); fr speakers have *y*/*u*/*eu* (positive for *y* and *ö*) but map Swedish *u* to French *u* [y], merging *u* and *y* (the prediction of `docs/curriculum/phonology/sv.md`) [I].
- **Teach and prove:** Listen-and-pick, forced-choice or constrained-vocabulary minimal-pair items (*lys* / *lus*), Say-it with feedback only until phoneme scoring exists (phonology Scoring field). Practice evidence; not counted for level-up (D8).
- **Sources:** `docs/curriculum/sv.md`, pronunciation inventory notes [V-doc]; Riad 2014, vowels [I].

### `pitch-accent-1-and-2`
- **Form:** Accent 1 (single peak) and accent 2 (two-peaked in central Swedish) on words of two or more syllables [I]. Accent 2 in most native disyllables (*flicka*, *gata*) and in compounds; accent 1 in monosyllables + definite ending and many loans [I]. Classic pairs: *anden* (the duck, accent 1; the spirit, accent 2), *tanken* (the tank / the thought) [I].
- **Use:** Mostly redundant for meaning in context but the most audible "Swedish melody"; Finland Swedish has no word accents (accepted) [I].
- **Pitfalls:** zh-Hans speakers hear pitch well but put a tone on every syllable; en, es, pt-BR, fr and hi speakers flatten accent 2 to stress only [I]. Learners over-exaggerate the "sing-song" [I].
- **Teach and prove:** Listening only for discrimination; Say-it with feedback card, never scored (map: feedback only at launch). Recognition only for mastery purposes until the scorer can detect accent 2.
- **Sources:** `docs/curriculum/sv.md`, pronunciation inventory notes and judgement call 5 [V-doc]; Riad 2014, word accents [I].

### `sj-and-tj-sounds`
- **Form:** sj-sound [ɧ] spelt *sj*, *skj*, *stj*, *sk* before *e i y ä ö* in stressed syllables, *-tion*, *ch*/*sh* in loans (*sju*, *skjorta*, *stjärna*, *sked*, *station*) [I]. tj-sound [ɕ] spelt *tj*, *kj*, *k* before front vowels (*tjugo*, *kjol*, *kind*, *köpa*) [I].
- **Use:** Keeping *sju* (7), *tjugo* (20) and *kjol* apart; any clear standard variant of the sj-sound is accepted, including Finland Swedish [ʃ]-like realisations [I].
- **Pitfalls:** en speakers say both as "sh"; es and pt-BR speakers use *ch*/*x*; zh-Hans speakers use pinyin *x* for tj (close, positive) and confuse *sj* with *h*; hi speakers use *ś* [I]. fr speakers say *ch* [I]. Spelling pronunciations (*s-k*) of *sk* before front vowels [I].
- **Teach and prove:** Minimal-triplet listening (*sju*/*tjugo*/*ju*-type), forced-choice items on real-word pairs (*skära* / *kära*); Say-it with feedback only, since [ʃ] for either sound usually passes transcript matching (phonology Scoring field). Practice evidence; not counted for level-up (D8).
- **Sources:** `docs/curriculum/sv.md`, pronunciation inventory notes [V-doc]; Riad 2014, the sj- and tj-sounds [I].

### `soft-k-g-sk`
- **Form:** Before *e, i, y, ä, ö* in stressed syllables: *k* → tj-sound (*köpa*), *g* → *j* (*göra*, *ge*), *sk* → sj-sound (*sked*, *sköta*) [I]. Before *a, o, u, å* and in unstressed syllables they stay hard [I]. Exceptions in loans and some words: *kille*, *keps*, *kex*, *gitarr* [I]. Unstressed syllables keep the hard sound (*rike*), and inflected forms keep the hard stem consonant before a front-vowel ending (*bänken*, *säcken*) [I].
- **Use:** Reading aloud; the rule makes spelling predictable [I].
- **Pitfalls:** All learners read *köpa* and *göra* with hard *k*/*g* (en, es, pt-BR, fr, hi especially); zh-Hans speakers may know the effect from pinyin *j*/*q* (partial positive) [I].
- **Teach and prove:** Read-aloud choose (hard or soft), Say-it. One productive use = a frequent word with soft *k* or *g* said correctly.
- **Sources:** Riad 2014, palatalisation [I]; Holmes & Hinchliffe, pronunciation introduction [I].

### `retroflex-clusters`
- **Form:** *r* + *t*, *d*, *n*, *s*, *l* fuse into retroflex [ʈ ɖ ɳ ʂ ɭ] in central Swedish (*kort*, *bord*, *barn*, *kors*), also across word boundaries (*har du*) [I]. *r* + *l* does not fuse reliably (it may stay [rl]), so no *rl* example is taught at A1 [V, read 2026-12-09: https://en.wikipedia.org/wiki/Swedish_phonology, retroflexion].
- **Use:** Expected in central Swedish; southern and Finland Swedish speakers do not fuse, and both are accepted [I].
- **Pitfalls:** All learners pronounce *r* separately (acceptable); hi speakers have retroflex stops (positive transfer) [I]. Over-application in careful speech is harmless [I].
- **Teach and prove:** Listening recognition; Say-it with feedback, never required. Recognition only for mastery.
- **Sources:** `docs/curriculum/sv.md`, pronunciation inventory notes and Hindi contrast notes [V-doc]; Riad 2014, retroflexion [I].

### `word-stress`
- **Form:** Stress on the first syllable of native words; loans often stress the last or a suffix syllable: *-tion* (*station*), *-era* (*studera*), *-ist* (*turist*), *-ant* (*elegant*), *-ur*, *-är* [I]. Unstressed prefixes *be-*, *för-* (*betala*, *förstå*) [I].
- **Use:** Stress placement shapes vowel length and the word accent [I].
- **Pitfalls:** fr speakers stress the last syllable of every word; es and pt-BR speakers follow penultimate-stress patterns; en speakers stress *be-*/*för-* words wrongly [I]. zh-Hans speakers give equal weight to all syllables [I].
- **Teach and prove:** Choose the stressed syllable (listening); Say-it with feedback only, since transcript matching rarely catches stress (phonology Scoring field). Practice evidence; not counted for level-up (D8).
- **Sources:** Riad 2014, stress [I]; `docs/curriculum/sv.md`, pronunciation inventory notes [V-doc].

### `spoken-reduced-forms`
- **Form:** *jag* → *ja*, *och*/*att* → *å*, *det* → *de*, *mig*/*dig*/*sig* → *mej*/*dej*/*sej*, *de*/*dem* → *dom*, *något* → *nåt*, *någon* → *nån*, *några* → *nåra*, *sådan* → *sån*, *sedan* → *sen* [V-doc: `docs/curriculum/sv.md`, spoken-forms decision]. For recognition: in most dialects the final *-t* of the definite neuter suffix is silent [V, read 2026-12-09: https://en.wikipedia.org/wiki/Swedish_grammar, Articles and definite forms]; *dag*, *-ig* adjectives and *mycket* are often said without their final consonant [I].
- **Use:** What everyone says; taught for speaking from A1 and accepted in chat-style writing [I]. The written standard is taught alongside and required in formal tasks from B1 [I].
- **Pitfalls:** All learners say the written spelling (*jag* with *g*, *och* with *k*), which sounds stilted; others write *dom* in formal texts later [I]. en speakers expect *mig* to rhyme with "big" [I]. All learners write *och* for *att* and vice versa, since both are said *å* [I].
- **Teach and prove:** Listen-and-match spoken ↔ written; typed chat items accepting the spoken spellings; Say-it with feedback only, since ASR normalises spoken forms to written ones (phonology Scoring field). Also listen-and-match items, recognition only, for the silent *-t* of the definite neuter (*huset*) and frequent final-consonant drops (*dag*, *-ig* adjectives, *mycket*). Practice evidence; not counted for level-up (D8).
- **Sources:** `docs/curriculum/sv.md`, spoken-forms decision [V-doc]; reduced forms themselves [I].

### `alphabet-and-spelling-aloud`
- **Form:** 29 letters: *a*–*z* plus *å*, *ä*, *ö* at the end, in that order; letter names (*a*, *be*, *se*, *de*... *å*, *ä*, *ö*) [I]. Email spelling: *snabel-a* (@), *punkt* (.), *bindestreck* (-), *understreck* (_) [I].
- **Use:** Spelling names and addresses on the phone; alphabetical order in lists and dictionaries puts *å*, *ä*, *ö* after *z* [I].
- **Pitfalls:** en, es, pt-BR and fr speakers treat *å*, *ä*, *ö* as accented *a*/*o* and sort them with *a*/*o*; letter names of vowels (*e*, *i*, *u*, *y*) are confused (*i* vs *e* for en speakers) [I].
- **Teach and prove:** Listen-and-type a spelled name or address; Say-it a spelling. One productive use = a short name or email spelled aloud correctly.
- **Sources:** SAOL (svenska.se) letter order [I]; snabel-a and symbol names [I].

### `question-intonation`
- **Form:** Questions are marked by word order (verb first or question word first); final intonation is often falling [I]. A rise is used on statement-form questions and echo questions [I].
- **Use:** Recognising a question that keeps statement order (for surprise or checking) [I].
- **Pitfalls:** en, es, pt-BR and fr speakers rely on a final rise and keep statement order; zh-Hans speakers use a final particle or tone; hi speakers mark yes/no questions with *kyā* and a rise [I].
- **Teach and prove:** Listening: statement or question; Say-it with feedback only (intonation is not scored). Recognition only for mastery.
- **Sources:** `docs/curriculum/sv.md`, pronunciation inventory notes (intonation feedback only) [V-doc]; Riad 2014, intonation [I].

### `j-sound-spellings`
- **Form:** /j/ spelt *j* (*ja*), *g* before front vowels (*ge*), *gj* (*gjorde*), *dj* (*djur*), *hj* (*hjälp*), *lj* (*ljus*) with the first letter silent in the last four; *g* after *l* and *r* at the end of a syllable said *j* (*berg*, *älg*) [I].
- **Use:** Reading aloud and spelling from dictation [I].
- **Pitfalls:** All learners pronounce *d*, *h*, *l* in *dj*, *hj*, *lj*; en speakers say *j* as English "j" [dʒ]; es speakers as *jota* [x]; fr and pt-BR speakers as [ʒ]; zh-Hans speakers as pinyin *j* [tɕ] [I].
- **Teach and prove:** Spelling choose (which spelling for the j-sound), Say-it. One productive use = *hjälp*, *djur* or *ljus* said with silent first letter.
- **Sources:** Riad 2014, sound-spelling [I].

### `consonant-clusters-and-r`
- **Form:** Initial clusters *sp*, *st*, *sk*, *str*, *skr*, *spr* (*spela*, *stor*, *skola*, *stad*), final clusters (*-st*, *-nkt*, *-rn*), said without an added vowel before or inside them [I]. The front *r*: a tap, trill or approximant in central Swedish, uvular in the south; both accepted [V-doc: `docs/curriculum/sv.md`, variety section]. /v/ is a labiodental [v], kept apart from [w] and from [b] (*vin*, *bin*) [I].
- **Use:** Intelligibility from the first words: an added vowel or a *b* for *v* can make a word hard to recognise [I].
- **Pitfalls:** es speakers add *e* before *sp*, *st*, *sk* (*estor*-type) and merge *b* and *v*; pt-BR speakers add a vowel after final consonants and palatalise *t*/*d* before *i*; zh-Hans speakers insert vowels inside clusters and after final consonants; hi speakers say *v* and *w* as one sound and may add a vowel before *s* + consonant; en speakers use an English [ɹ] and fr speakers a uvular *r*, both accepted [V-doc: `docs/curriculum/sv.md`, contrast notes; I].
- **Teach and prove:** Listening (which word: *vin* or *bin*), forced-choice minimal-pair items on real words, Say-it with feedback only; transcript matching catches an added vowel or a *b* for *v* only when it yields another real word (phonology Scoring field). Practice evidence; not counted for level-up (D8).
- **Sources:** `docs/curriculum/sv.md`, contrast notes (es, zh-Hans, hi, pt-BR) [V-doc]; Riad 2014, phonotactics [I]; minimal pairs [I].


### `introducing-yourself`
- **Form:** Chunks: *jag heter*, *jag kommer från*, *jag bor i*, *jag är* + age/job, *jag pratar*; questions *vad heter du*, *var kommer du från*, *var bor du*; languages lower case (*svenska*, *engelska*) [I].
- **Use:** First meetings, forms, classes; *du* to everyone (`du-as-default`) [I].
- **Pitfalls:** en, es, pt-BR and fr speakers use *har* for age; add article before job; capitalise language names (en) [I]. hi speakers may use *ni* to be respectful [I].
- **Teach and prove:** Scene target (meeting someone); Say-it; typed self-introduction. One productive use = a correct self-introduction chunk with name, origin or age.
- **Sources:** Chunk list [I]; `docs/curriculum/can-do.md` §2 shared id [V-doc].

### `likes-and-dislikes`
- **Form:** *gillar*, *tycker om*, *gillar inte*, *tycker inte om*, *älskar*, *hatar* (strong), + noun or *att* + infinitive [I].
- **Use:** Small talk, preferences; *älska* is used more lightly about things than in some languages [I].
- **Pitfalls:** *inte* after the verb in *tycker inte om* (en speakers put it before); dropping *om* (all learners) [I]. hi speakers transfer the experiencer construction [I].
- **Teach and prove:** Scene target; choose; Say-it. One productive use = a negative or positive preference with correct verb and *inte* placement.
- **Sources:** `docs/curriculum/can-do.md` §2 shared id [V-doc]; forms [I].

### `everyday-transactions`
- **Form:** *kan jag få*, *jag tar*, item + *tack* for ordering, *hur mycket kostar*, *kan jag betala med kort*, *kvitto*, *påse*, *Swish* (mobile payment) [I].
- **Use:** Cafés, shops and kiosks; cash rarely used, card or app standard [I].
- **Pitfalls:** en speakers say *jag vill ha* (acceptable but blunt in some contexts); es, pt-BR and fr speakers use *ni* or conditional *skulle* everywhere (overly formal, not wrong) [I]. zh-Hans speakers omit *tack* [I].
- **Teach and prove:** Café scene target; Say-it ordering. One productive use = an order with *kan jag få* or *jag tar* + item.
- **Sources:** `docs/curriculum/sv.md` description (card, app) [V-doc]; chunks and payment habits [I].

### `simple-online-posts`
- **Form:** Short past-tense posts and reactions; form field labels *förnamn*, *efternamn*, *personnummer*, *adress*, *postnummer*, *ort*, *e-post*/*mejl*, *telefonnummer*, *underskrift* [I].
- **Use:** Social posts and filling in Swedish forms; *personnummer* format YYMMDD-XXXX [I].
- **Pitfalls:** zh-Hans speakers put the family name first in *förnamn*/*efternamn* fields; en speakers write the apostrophe genitive and capitalise days and languages; es and pt-BR speakers enter two family names where the form has one field [I]. All learners use the present instead of the past in posts about what they did [I].
- **Teach and prove:** Fill-the-form item; short typed post. One productive use = a form correctly completed or a short post with a correct past form.
- **Sources:** `docs/curriculum/sv.md` description [V-doc]; personnummer format [I].

### `relaying-simple-information`
- **Form:** Numbers, times, prices, place names from a notice; chunks *det står*, *hon sa*, *klockan*, *kostar* [I].
- **Use:** Passing on simple facts from a sign or speaker [I].
- **Pitfalls:** *halv* time misread (en, es, pt-BR, fr); V2 after a fronted time word [I].
- **Teach and prove:** Read-and-relay item (listen to a notice, type the time or price). One productive use = a relayed fact with correct number or time.
- **Sources:** `docs/curriculum/can-do.md` §2 shared id [V-doc]; forms [I].

### `greetings-politeness`
- **Form:** *hej*, *hej hej*, *hejsan*, *tjena* (informal), *hallå*, *god morgon*; *hej då*, *vi ses*, *ha det bra*; *tack*, *tack så mycket*, *tusen tack*; *varsågod*, *ingen orsak*; *ursäkta* (excuse me, to get attention), *förlåt* (sorry, an apology) [I].
- **Use:** *hej* is used to everyone, including officials and in emails; *tack* has many uses (thanks, yes please, please when receiving); *varsågod* when giving something [I].
- **Pitfalls:** All learners look for a separate "please" (Swedish has none: *tack*, *snälla* when pleading) [I]. es, pt-BR and fr speakers use *god dag* as a default (dated) [I]. *ursäkta* vs *förlåt* confusion (all) [I]. hi speakers find *hej* to an elder too casual [I].
- **Teach and prove:** Scene targets (arrive, thank, leave); choose the greeting by situation. One productive use = a contextually correct greeting or thanking routine.
- **Sources:** Forms and usage [I]; `docs/curriculum/sv.md` description [V-doc].

### `du-as-default`
- **Form:** *du* (singular you) to everyone; *ni* = plural you [I]. *ni* to one person is dated or, to some, over-polite; titles (*herr*, *fru*) are rare in speech [I].
- **Use:** Strangers, officials, doctors, teachers and customers are addressed with *du*; Swedish authorities write *du* [I]. Politeness is carried by *tack*, questions and modals, not by pronouns [I].
- **Pitfalls:** fr, es, pt-BR speakers use *ni* as *vous*/*usted*/*o senhor* (sounds odd); hi speakers feel *du* to elders is disrespectful; zh-Hans speakers transfer *nín* [I]. pt-BR *você* is close (positive) [I].
- **Teach and prove:** Choose *du*/*ni* in scenes (one person vs a group); recognition of *ni* as plural. One productive use = *du* used to a stranger or official in a scene.
- **Sources:** `docs/curriculum/sv.md`, contrast notes (hi, pt-BR, fr) [V-doc]; the *du*-reform and current norms [I].

## A2

### `past-tense-verb-groups`
- **Form:** Group 1 *-ade* (*talade*); group 2 *-de* after a voiced stem (*stängde*) and *-te* after a voiceless one (*köpte*); group 3 *-dde* (*bodde*); group 4 strong verbs with a vowel change (*skriva* → *skrev*, *dricka* → *drack*, *springa* → *sprang*) [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12-09]. Irregular: *var*, *hade*, *gjorde*, *gick*, *fick*, *kom*, *såg*, *tog*, *gav*, *visste*, *sa* (*sade*), *la* (*lade*) [I].
- **Use:** The simple past for completed events at a stated or understood past time (`perfect-vs-past`) [I].
- **Pitfalls:** en speakers regularise strong verbs; fr, es and pt-BR speakers prefer a compound form; zh-Hans speakers omit tense marking (Mandarin uses aspect and time words); hi speakers transfer gender agreement of the past participle [I]. All confuse *-de*/*-te* by spelling [I].
- **Teach and prove:** Transform present → past; choose group; strong-verb drill with spaced review. One productive use = a correct past form of a group 2 or strong verb in a produced narrative.
- **Sources:** en.wikipedia.org/wiki/Swedish_grammar, "Conjugating verbs" (four groups), read 2026-12-09 [V]; Holmes & Hinchliffe, verbs: past tense and strong verb list [I].

### `supine-and-perfect`
- **Form:** *har* + supine: group 1 *-at* (*talat*), group 2 *-t* (*stängt*, *köpt*), group 3 *-tt* (*bott*), group 4 *-it* (*skrivit*, *druckit*) [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12-09]. The supine (*skrivit*) differs from the past participle (*skriven*, *skrivet*, `past-participle-forms`) for strong verbs; groups 1–3 supine = neuter participle [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12-09].
- **Use:** Perfect tense with *ha*; *ha* is the only perfect auxiliary [I].
- **Pitfalls:** fr, es and pt-BR speakers look for *vara* as an auxiliary with motion verbs (*être*/*ser*-type) and write *har skriven*; en speakers use the past form (*har skrev*); zh-Hans speakers drop *har* [I]. hi speakers use agreement [I].
- **Teach and prove:** Transform past → perfect; choose supine vs participle. One productive use = *har* + a correct supine of a strong verb.
- **Sources:** en.wikipedia.org/wiki/Swedish_grammar, "Supine form" (group 4 supine -it vs participle -et; used after *ha*), read 2026-12-09 [V]; Holmes & Hinchliffe, verbs: supine [I].

### `perfect-vs-past`
- **Form:** Past (*gick*) vs perfect (*har gått*) [I]. Past with a stated past time (*i går*, *förra veckan*); perfect for experience (*någonsin*, *aldrig*), present relevance and a duration up to now (*har* + supine + *i* + duration, where English uses the present perfect continuous) [I].
- **Use:** Close to English usage; time adverbial chooses the tense [I].
- **Pitfalls:** fr speakers overuse the perfect with time words (*passé composé* covers both); pt-BR speakers read the perfect as repeated/continuing (*tenho feito*); es speakers vary by region; zh-Hans speakers over-use *har* for any completed action (*le* mapping) [I]. en speakers are mostly right (positive transfer) [I].
- **Teach and prove:** Choose past/perfect given a time word; narrative fill-blank. One productive use = correct tense choice with a past time adverbial and with *aldrig*/duration.
- **Sources:** Holmes & Hinchliffe, verbs: use of tenses [I]; `docs/curriculum/sv.md`, contrast notes (en, pt-BR, fr) [V-doc].

### `future-ska-and-kommer-att`
- **Form:** Present + a future time word (with V2 inversion after the fronted time word); *ska* + infinitive for plans and intentions; *kommer att* (said *kommer å*, often *kommer* alone in speech) + infinitive for predictions; *tänker* for intention [I].
- **Use:** *ska* = decided plan or arrangement; *kommer att* = what will happen regardless of will (weather, consequences) [I].
- **Pitfalls:** en speakers use *vill* for "will" (false friend: *vill* = want); fr, es and pt-BR speakers use *gå* + infinitive (*aller*/*ir*) calques; all learners drop *att* in writing or use *kommer* + *att* + conjugated verb [I].
- **Teach and prove:** Choose *ska*/*kommer att*/present; translate "will". One productive use = *ska* for a plan or *kommer att* for a prediction used appropriately.
- **Sources:** Holmes & Hinchliffe, verbs: expressing the future [I].

### `attributive-adjective-indefinite`
- **Form:** Before an indefinite noun: *en stor bil*, *ett stort hus*, *stora bilar* [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12-09]. Irregular *liten* (*en liten*, *ett litet*, *små*; definite *lilla*), *annan* (*en annan*, *ett annat*, *andra*), *gammal* (*gamla*), *bra* invariable [I].
- **Use:** Describing within the noun phrase; same endings as predicative (`predicative-adjective-agreement`) [I].
- **Pitfalls:** fr, es and pt-BR speakers put the adjective after the noun; en and zh-Hans speakers skip agreement; all forget *små* and *annat* [I].
- **Teach and prove:** Transform adding an adjective; choose form. One productive use = an attributive adjective agreeing with an *ett*-noun or plural.
- **Sources:** en.wikipedia.org/wiki/Swedish_grammar, "Strong inflection", read 2026-12-09 [V]; Holmes & Hinchliffe, adjectives: *liten*, *annan* [I].

### `double-definiteness`
- **Form:** Front article *den*/*det*/*de* + adjective in *-a* + definite noun: *den stora bilen*, *det stora huset*, *de stora bilarna* [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12-09]. Masculine *-e* for a male person (*den gamle mannen*) in writing, recognised [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12-09]. Front article often omitted in set phrases (*Vita huset*, *förra veckan*) [I].
- **Use:** Any definite noun with an adjective before it [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12-09].
- **Pitfalls:** en, fr, es and pt-BR speakers use only one marker (*den stora bil* or *stora bilen*); zh-Hans speakers drop all definiteness (heaviest load); hi speakers have no articles at all [I]. Danish/Norwegian-type single marking is sometimes heard but is not standard Swedish [I].
- **Teach and prove:** Transform definite noun + adjective; build-the-phrase. One productive use = a full double-definite phrase with all three markers correct.
- **Sources:** en.wikipedia.org/wiki/Swedish_grammar, "Articles and definite forms" (extra article *den/det/de* before an adjective with a definite noun), read 2026-12-09 [V]; Holmes & Hinchliffe, adjectives: weak declension and *-e* [I].

### `comparative-superlative`
- **Form:** *-are*, *-ast* (*billig*, *billigare*, *billigast*; definite attributive *billigaste*) [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12-09]. Irregular: *bra* → *bättre*, *bäst*; *dålig* → *sämre*, *sämst* (or *värre*, *värst*); *stor* → *större*, *störst*; *gammal* → *äldre*, *äldst*; *ung* → *yngre*, *yngst*; *liten* → *mindre*, *minst*; *lång* → *längre*, *längst*; *mycket* → *mer*, *mest*; *många* → *fler*, *flest* [I]. *mer*/*mest* with long adjectives and participles (*mer intressant*) [I]. *än* "than"; *lika* ... *som* "as ... as" [I]. Preference: *gärna*, *hellre*, *helst* (the irregular comparison of *gärna*: like to, rather, most of all) [I].
- **Use:** Comparing prices, people, places [I].
- **Pitfalls:** en speakers use *mer* with short adjectives (*mer stor*); fr, es and pt-BR speakers use *mer* everywhere and *som* for "than"; zh-Hans speakers use a *bǐ*-like word order [I]. All learners: *än* vs *som*, superlative definite *-aste*/*-a* [I]. en, es, pt-BR and fr speakers have no direct equivalent of *gärna* and use *tycker om* or *vill* instead, or *mer gärna* for *hellre* [I].
- **Teach and prove:** Transform to comparative; choose irregular form; compare-two-items task; choose-the-form *gärna*/*hellre*/*helst* in a preference item. One productive use = a correct comparative with *än* or an irregular form.
- **Sources:** en.wikipedia.org/wiki/Swedish_grammar, "Comparatives and superlatives" section exists, read 2026-12-09 [V]; individual forms per Holmes & Hinchliffe, adjectives: comparison [I].

### `reflexive-verbs`
- **Form:** Verb + *mig*, *dig*, *sig*, *oss*, *er*, *sig*: *tvätta sig*, *raka sig*, *klä på sig*, *sätta sig*, *lägga sig*, *känna sig*, *gifta sig*, *skynda sig*, *bestämma sig*, *lära sig*, *ångra sig* [I]. *sig* is used for 3rd person singular and plural [I].
- **Use:** Routine and feelings; several are reflexive only in Swedish (*skynda sig*, *bestämma sig*, *gifta sig*) [I].
- **Pitfalls:** en speakers drop the reflexive (*jag skyndar*); fr, es and pt-BR speakers have reflexives (positive) but place the pronoun before the verb and use *sig* for 1st/2nd person; zh-Hans and hi speakers lack this structure [I]. Pronunciation *mej*/*dej*/*sej* [I].
- **Teach and prove:** Choose the reflexive pronoun by person; transform. One productive use = a reflexive verb with the correct pronoun for the subject.
- **Sources:** Holmes & Hinchliffe, verbs: reflexive verbs [I].

### `sin-vs-hans`
- **Form:** *sin*/*sitt*/*sina* (agreeing with the owned noun) when the owner is the subject of the same clause; *hans*, *hennes*, *hens*, *deras* otherwise [I]. *sin* is never part of the subject itself [I].
- **Use:** Disambiguates "his own" from "another man's"; a meaning contrast, not just style [I].
- **Pitfalls:** en, fr, es, pt-BR and zh-Hans speakers use *hans* everywhere (no such split in their language); hi speakers have *apnā* (positive transfer: same principle) [I]. Learners put *sin* inside a coordinated subject (*han och* + *sin*) or use *sin* across a clause boundary [I].
- **Teach and prove:** Choose *sin*/*hans* in context with picture disambiguation; transform. One productive use = *sin* used correctly with a 3rd person subject (and *hans* where the owner differs).
- **Sources:** en.wikipedia.org/wiki/Swedish_grammar, "Personal pronouns" (*sin* reflexive possessive inflects; *hans* invariable), read 2026-12-09 [V]; Holmes & Hinchliffe, reflexive possessive [I]; `docs/curriculum/sv.md`, Hindi contrast [V-doc] for hi.

### `subordinate-clause-order`
- **Form:** In subordinate clauses: subject, then sentence adverbs (*inte*, *alltid*, *aldrig*, *också*), then the finite verb (label order: subordinator, subject, *inte*, finite verb) [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12-09]. No inversion [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12-09]. In casual speech after *att* main-clause order (with *inte* after the verb) is heard (recognition) [I].
- **Use:** All *att*, *om*, *när*, *eftersom* and relative clauses [I].
- **Pitfalls:** en speakers have no model for *inte* before the verb in subordinates (they apply the main-clause rule); fr, es and pt-BR speakers likewise; hi speakers place the verb last [I]. Learners invert after subordinators [I].
- **Teach and prove:** Ordering items with *inte* in a subordinate clause; transform main → subordinate. One productive use = a subordinate clause with *inte* before the finite verb. Graded by morpheme-level matchers.
- **Sources:** en.wikipedia.org/wiki/Swedish_grammar, "Syntax" (subordinate clause template, clausal adverb before the finite verb), read 2026-12-09 [V]; Teleman et al., *Svenska Akademiens grammatik*, subordinate clause scheme [I].

### `subordinating-conjunctions`
- **Form:** *att*, *när*, *om* (if, whether), *eftersom*, *därför att*, *medan*, *innan*, *efter att*, *tills*, *fast*/*fastän*, *även om*, *så att*, *om* [I]. A fronted subordinate clause counts as the first element: the main clause verb follows immediately (inversion) [I].
- **Use:** Combining ideas; subordinate order inside, V2 outside [I].
- **Pitfalls:** en, fr, es and pt-BR speakers don't invert after a fronted *när*-clause; all learners confuse *när* (when, each time and once in the past) with *då* (past single occasion, more formal) and *om* "if" with *ifall* [I]. hi speakers place subordinate clauses with correlatives (*jab ... tab*) [I].
- **Teach and prove:** Join-clauses items; ordering with fronted clause. One productive use = a fronted subordinate clause followed by an inverted main clause.
- **Sources:** Holmes & Hinchliffe, conjunctions: subordinating [I].

### `relative-som`
- **Form:** *som* for people and things, all genders and numbers; dropped when it is the object (never when subject); *där* for places, *när* for times [I].
- **Use:** Describing a noun with a clause; subordinate order inside [I].
- **Pitfalls:** en speakers use *vem*/*vad* as relatives (who/which); fr, es and pt-BR speakers use *vad*/*vem* for *que*/*qui*; hi speakers build correlatives (*jo ... vah*); zh-Hans speakers put the clause before the noun [I]. Learners drop *som* when it is the subject [I].
- **Teach and prove:** Join-two-sentences with *som*; choose *som*/*där*. One productive use = a relative clause with *som* (subject function).
- **Sources:** Holmes & Hinchliffe, relative pronouns [I]; `docs/curriculum/sv.md`, Hindi contrast [V-doc].

### `time-prepositions`
- **Form:** *i* + duration (*i två år*; past or ongoing), *för* ... *sedan* (ago), *om* + period (in, future: *om en vecka*), *på* + period (within; and negative "for": *på länge*), *i morse* (this morning, past), *i kväll*, *i natt*, *i går*, *i morgon*, *i helgen*, *i somras* (last summer) [I].
- **Use:** Each phrase constrains the tense: *för ... sedan* with past, *om* with future/present, *i* + duration with perfect or past [I].
- **Pitfalls:** en speakers use *i* for "in a week" (should be *om*); es, pt-BR and fr speakers use *för* for "for" duration (*por*/*pendant*); all confuse *på* and *i* with durations [I].
- **Teach and prove:** Choose the preposition by meaning; tense-match items. One productive use = *för ... sedan* or *om* + period used with the right tense.
- **Sources:** Holmes & Hinchliffe, prepositions of time [I]; en.wikipedia.org/wiki/Swedish_grammar, "Prepositions of time" section exists, read 2026-12-09 [V].

### `particle-verbs`
- **Form:** Verb + stressed particle: *tycka om*, *hålla på*, *komma ihåg*, *ge upp*, *ta på sig*, *gå ut*, *stänga av*, *sätta på*, *hälsa på* [I]. The particle normally stands directly after the verb and before the object in standard Swedish, including before an unstressed pronoun object (verb, particle, pronoun) [I]; separated from the verb by the subject in inversion and by *inte*. Many also have a prefixed form with a different, often formal or abstract meaning (*gå under* vs *undergå*) [I].
- **Use:** Very frequent in speech; meaning often not compositional [I].
- **Pitfalls:** en speakers have phrasal verbs (strong positive bridge) but put a pronoun before the particle (English "pick it up"), which is Danish/Norwegian order, not standard Swedish [I]; fr, es, pt-BR, zh-Hans and hi speakers drop the particle or stress the verb (`particle-verb-stress`).
- **Teach and prove:** Match verb + particle to meaning; ordering with *inte* and objects; Say-it with stress. One productive use = a particle verb with the particle correctly placed and its idiomatic meaning.
- **Sources:** Holmes & Hinchliffe, particle verbs and word order [I]; `docs/curriculum/sv.md`, English contrast note [V-doc].

### `modal-forms-past`
- **Form:** *kunde*, *ville*, *skulle*, *måste* (same form), *fick*, *borde*, *behövde*; supines *kunnat*, *velat*, *fått*, *behövt* [I].
- **Use:** Past ability, wish, obligation; *fick* = was allowed or had to, also "got"; *skulle* = was going to, should, would (conditional and politeness) [I].
- **Pitfalls:** en speakers read *skulle* only as "should"; fr, es and pt-BR speakers want a conditional ending; all learners use *måstede* [I].
- **Teach and prove:** Transform present modal → past; choose meaning of *fick*. One productive use = a past modal + infinitive in a narrative.
- **Sources:** Holmes & Hinchliffe, modal auxiliaries [I].

### `man-generic`
- **Form:** *man* (subject), *en* (object), *ens* (possessive) [I].
- **Use:** People in general, instructions and signs; neutral register [I].
- **Pitfalls:** en speakers use *du* generically (also common in Swedish speech, accepted) or the passive; fr speakers know *on* (positive) but use it as "we" (French colloquial *on* = *nous*); es and pt-BR speakers use *se*-constructions; all learners use *man* as object [I].
- **Teach and prove:** Transform generic *du* → *man*; choose *man*/*en*/*ens*. One productive use = *man* with correct V2 in a general statement.
- **Sources:** Holmes & Hinchliffe, indefinite pronoun *man* [I].

### `indefinite-pronouns`
- **Form:** *någon*/*något*/*några* (said *nån*, *nåt*, *nåra*), *ingen*/*inget*/*inga* [I]. When *ingen* would have to stand after a non-finite verb or a preposition (compound tenses, *med*-phrases), *inte* + *någon* is used instead, *inte* in the sentence-adverb slot and *någon* in the object slot [I].
- **Use:** "Some/any" and "no/nobody/nothing", agreeing with gender and number [I].
- **Pitfalls:** en speakers map "any" to *någon* in negatives without *inte*, or use *ingen* in the wrong position; fr speakers bracket *ne ... personne*; es and pt-BR speakers double negatives (*inte ingen*); zh-Hans speakers use question words as indefinites [I].
- **Teach and prove:** Choose *ingen*/*inte någon*; agreement items. One productive use = *inte någon* or *ingen* in the correct position with agreement.
- **Sources:** Holmes & Hinchliffe, indefinite pronouns and negation [I].

### `skulle-vilja-politeness`
- **Form:** Fixed chunks: *jag skulle vilja*, *skulle du kunna*, *kan jag få*, *skulle det gå att* [I].
- **Use:** Polite requests and wishes in shops, services and work; more polite than *jag vill* [I].
- **Pitfalls:** fr, es and pt-BR speakers look for a conditional ending (*voudrais*, *quisiera*); en speakers say *jag vill* (blunt) [I]. hi speakers add many politeness markers (over-polite, not wrong) [I].
- **Teach and prove:** Transform *vill* → *skulle vilja*; scene target. One productive use = a polite request with *skulle vilja* or *skulle du kunna*.
- **Sources:** Holmes & Hinchliffe, modal auxiliaries: *skulle* [I].

### `tag-questions-va-eller-hur`
- **Form:** *eller hur* (isn't it?), *va* (right? also "what?"), *visst* fronted (*visst ...?*), *eller* at the end of a question as a softener [I].
- **Use:** Seeking agreement in conversation; informal-neutral [I].
- **Pitfalls:** en speakers build tags with auxiliaries (*är det inte*); fr speakers overuse *va* as *quoi*; es and pt-BR speakers use *nej?* (*¿no?*/*né?*) [I]. zh-Hans speakers use a final particle (close in function, positive) [I].
- **Teach and prove:** Listening for function; choose the tag. One productive use = *eller hur* or *va* used as a tag in a chat or Say-it.
- **Sources:** Discourse usage [I].

### `article-use-bare-nouns`
- **Form:** Bare noun after *har*, *spelar*, *är* with typical possessions, sports and jobs (*har bil*, *spelar fotboll*, *är lärare*) [I]. Definite form where English or French has none: abstract and generic nouns (*livet*, *naturen*), many time phrases (*på morgonen*), body parts (*ont i magen*) [I].
- **Use:** A frequent source of foreign-sounding output [I].
- **Pitfalls:** en, fr, es and pt-BR speakers add *en* (*har en bil* is possible but marks one specific car [I]); en speakers use possessives with body parts; fr, es and pt-BR speakers use the definite with sports and generic plurals; zh-Hans and hi speakers omit articles everywhere.
- **Teach and prove:** Choose bare/indefinite/definite; translate items. One productive use = a bare noun after *har*/*spelar*/*är* or a definite body part used correctly.
- **Sources:** Holmes & Hinchliffe, nouns: use of the articles [I].

### `place-vs-direction-adverbs`
- **Form:** Location vs direction: *hemma*/*hem*, *inne*/*in*, *ute*/*ut*, *uppe*/*upp*, *nere*/*ner*, *borta*/*bort*, *framme*/*fram*; *var*/*vart*, *här*/*hit*, *där*/*dit* [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12-09].
- **Use:** Location with *vara*, *bo* and position verbs; direction with *gå*, *åka*, *komma* [I].
- **Pitfalls:** All learners use the location form for direction; en speakers map "home" to *hemma* always; es, pt-BR and fr speakers have *aquí*/*aqui*/*ici* without the split (*ici* vs *par ici* partial) [I]. zh-Hans and hi speakers mark direction with a verb [I].
- **Teach and prove:** Choose the pair member by verb; typed fill-blank. One productive use = *hem* vs *hemma* (or *hit*/*här*) chosen correctly.
- **Sources:** en.wikipedia.org/wiki/Swedish_grammar, "Directional adverbs" section exists, read 2026-12-09 [V]; Holmes & Hinchliffe, adverbs of place [I].

### `position-and-placement-verbs`
- **Form:** Position: *stå* (*stod*, *stått*), *ligga* (*låg*, *legat*), *sitta* (*satt*, *suttit*), *hänga* (*hängde*) [I]. Placement: *ställa* (*ställde*), *lägga* (*la*/*lade*, *lagt*), *sätta* (*satte*, *satt*), *hänga* [I]. Vertical/upright → *stå*/*ställa*; horizontal → *ligga*/*lägga*; inside or attached → *sitta*/*sätta* [I].
- **Use:** Where things are located is said with *ligger*, *står*, *sitter* by shape and position more often than with *är*; putting them there uses the placement verb [I]. Books lying flat *ligga*, bottles upright *stå*, things inside or attached *sitta* [I].
- **Pitfalls:** en, fr, es, pt-BR, zh-Hans and hi speakers use *vara* and *lägga* for everything; all learners confuse *låg* (lay) with *la* (laid) and the two *satt* (sat / put) [I].
- **Teach and prove:** Picture choose position verb; transform position → placement. One productive use = a correct position verb for an object's orientation.
- **Sources:** Holmes & Hinchliffe, verbs of position [I].

### `habit-and-progress-periphrases`
- **Form:** *brukar* + infinitive (habit); *håller på att* + infinitive or *håller på med* + noun (in progress); posture verb + *och* + same tense (*sitter och*, *står och*, *ligger och*) [I].
- **Use:** Expressing habit and ongoing action, since the present tense covers both [I].
- **Pitfalls:** en speakers look for an "-ing" form and over-use *håller på*; es, pt-BR and fr speakers translate *estar* + gerund; hi speakers transfer *rahā hai* [I]. All learners mismatch tense across *och* (*satt och läser*) [I].
- **Teach and prove:** Choose *brukar*/*håller på*; transform. One productive use = *brukar* + infinitive for a habit, or a posture verb + *och* with matching tense.
- **Sources:** Holmes & Hinchliffe, verbs: aspect periphrases [I].

### `adverbs-from-adjectives`
- **Form:** Manner adverb = the *-t* form (*snabbt*, *tyst*, *bra*); adverbs in *-vis* (*lyckligtvis*, *vanligtvis*) and *-ligen* (*verkligen*, *egentligen*) [I].
- **Use:** Manner adverbs go at the end (after the object), unlike sentence adverbs (`sentence-adverb-placement`) [I].
- **Pitfalls:** en speakers look for "-ly" and use the base form; fr, es and pt-BR speakers want *-ment*/*-mente* and put adverbs between verb and object; all place manner adverbs in the *inte* slot [I].
- **Teach and prove:** Transform adjective → adverb; ordering items. One productive use = a *-t* adverb correctly formed and placed.
- **Sources:** Holmes & Hinchliffe, adverbs: formation [I].

### `quantifiers-mycket-manga`
- **Form:** *mycket*/*lite* + mass noun; *många*/*få* + plural; *mer* (mass) vs *fler* (count); *alla* (+ plural), *allt* (mass/everything), *hela* (+ definite: *hela dagen*), *varje* (+ indefinite singular), *båda* (+ definite plural), *flera* (several) [I].
- **Use:** Quantity; *mycket* also = very [I].
- **Pitfalls:** en speakers use *mycket* with plurals (*much/many* merged in casual English "a lot"); fr, es and pt-BR speakers use one word (*beaucoup*, *mucho*) for both; zh-Hans speakers use *hen duo* for both [I]. All confuse *mer*/*fler* [I].
- **Teach and prove:** Choose the quantifier for mass/count; agreement after *hela*/*varje*. One productive use = *många* or *fler* with a plural noun, or *hela* + definite.
- **Sources:** Holmes & Hinchliffe, quantifiers [I].

### `weak-adjective-after-possessive`
- **Form:** Possessive or genitive + *-a* adjective + indefinite noun: *min nya bil*, *Annas nya bil* [I]. Same after *denna* (*denna nya bil*), *samma*, *nästa* [I]. Note: *förra* is usually followed by the definite noun (*förra veckan*), and *samma* is often heard with a definite noun in speech [I].
- **Use:** Any possessed noun with an adjective [I].
- **Pitfalls:** en and zh-Hans speakers use the strong form (*min ny bil*); all learners make the noun definite (*min nya bilen*), transferring double definiteness [I]. fr, es and pt-BR speakers place the adjective after [I].
- **Teach and prove:** Transform possessive + adjective + noun. One productive use = possessive + *-a* adjective + indefinite noun.
- **Sources:** en.wikipedia.org/wiki/Swedish_grammar, "Weak inflection" and possessives (possessives trigger -a), read 2026-12-09 [V]; *förra*, *samma* usage [I].

### `shopping-money-vocab`
- **Form:** Shops and paying: *affär*, *butik*, *kassa*, *kvitto*, *pris*, *rea* (sale), *erbjudande*, *extrapris*, *kronor*, *öre*, *kort*, *Swish*, *kontanter*, *pant* (bottle deposit) [I]; quantities *kilo*, *hekto* (100 g), *liter*, *paket*, *burk*, *flaska*, *styck* (*st*). A2 band of Kelly/SVALex expected [I].
- **Use:** Supermarket, market and online shopping; paying by card or Swish, cash rarely used [I].
- **Pitfalls:** en speakers take *kassa* for "cash" rather than the till; all learners miss *hekto* and *st* on price labels; es, pt-BR and fr speakers read *rea* as unrelated and say *kronas* with a Romance plural [I]. Gender traps: *ett kvitto*, *ett pris*, *ett paket* [I].
- **Teach and prove:** Price-label reading, shop scene target, listening to a total. One productive use = a request with a quantity word and the price understood or said correctly.
- **Sources:** `docs/curriculum/sv.md` description (card, Swish, cash rare) [V-doc]; word list and *pant* [I].

### `travel-transport-vocab`
- **Form:** *biljett*, *app*, *avgång*, *ankomst*, *spår*, *läge* (bus stop bay), *perrong*, *försenad*, *inställd*, *byte*, *buss*, *tåg*, *tunnelbana*, *spårvagn*, *pendeltåg*, *färja*; *med* + vehicle (*med tåg*, *med buss*); *åka* for travelling by vehicle [I]. A2 band [I].
- **Use:** Timetables, apps, station announcements, asking about departures [I].
- **Pitfalls:** es, pt-BR and fr speakers say *i tåg*/*på tåg* for means (*en tren*, *de train*) instead of *med*; en speakers use *gå* for going by bus; all learners confuse *inställd* (cancelled) with *försenad* (delayed) in announcements [I].
- **Teach and prove:** Announcement listening, timetable/app reading, Say-it a ticket question. One productive use = a travel question or statement with *åka med* + vehicle.
- **Sources:** Word list [I]; `docs/curriculum/sv.md` description [V-doc].

### `health-vocab`
- **Form:** *sjuk*, *frisk*, *ha ont i* + definite body part, *feber*, *förkyld*, *hosta*, *huvudvärk*, *vårdcentral*, *akuten*, *apotek*, *recept*, *boka tid*, *1177* as the health-care phone line and site [I], *må bra*/*må dåligt*, *känna sig* + adjective.
- **Use:** Describing symptoms, calling or booking care, buying medicine [I].
- **Pitfalls:** en speakers use a possessive with body parts (*ont i min mage*) and read *frisk* as "fresh"; es, pt-BR and fr speakers say *har ont av*; *recept* = prescription (and recipe) for en speakers; *må* vs *vara* [I].
- **Teach and prove:** Doctor scene target, symptom choose, phone-call listening. One productive use = *ont i* + definite body part or a symptom with *känner mig*.
- **Sources:** Word list and 1177 [I]; `docs/curriculum/sv.md` description [V-doc].

### `daily-routine-vocab`
- **Form:** *vakna*, *gå upp*, *duscha*, *borsta tänderna*, *klä på sig*, *äta frukost*, *åka till jobbet*, *jobba*, *plugga*, *komma hem*, *laga mat*, *diska*, *tvätta*, *lägga sig*, *somna* [I]. A1–A2 band [I].
- **Use:** Describing a day; *brukar* for habits (`habit-and-progress-periphrases`) [I].
- **Pitfalls:** All learners confuse *lägga sig* (go to bed) and *somna* (fall asleep), *vakna* and *gå upp*; en and zh-Hans speakers drop the reflexive in *klä på sig*; es, pt-BR and fr speakers use the possessive in *borsta tänderna* [I].
- **Teach and prove:** Order-the-day items, Say-it a routine. One productive use = a routine verb with its correct particle or reflexive pronoun.
- **Sources:** Word list [I].

### `leisure-sports-vocab`
- **Form:** *träna*, *spela* + sport (bare noun), *simma*, *åka skidor*, *åka skridskor*, *gå på bio*, *gå på konsert*, *förening*, *friluftsliv*, *vandra*, *fiska*, *läsa*, *spela gitarr* [I]. A2 band [I].
- **Use:** Free time, clubs, weekend plans [I].
- **Pitfalls:** en, es, pt-BR and fr speakers use *leka* (children's play) and *spela* interchangeably; all add an article to sports; *åka* (not *gå*) for skiing and skating [I].
- **Teach and prove:** Talk-about-hobbies scene, picture choose. One productive use = *spela* + bare sport noun or *åka skidor* used correctly.
- **Sources:** Word list [I].

### `describing-people`
- **Form:** *lång*, *kort*, *smal*, *tjock* (sensitive), *ljus*/*mörk*, *blond*, *glad*, *snäll*, *trevlig*, *blyg*, *rolig*, *lat*, *duktig*; *ha* + hair and eye phrases (*har långt hår*-pattern) [I].
- **Use:** Appearance and character, with adjective agreement before nouns (`attributive-adjective-indefinite`) [I].
- **Pitfalls:** en speakers read *rolig* as only "fun" (also "funny"), *snäll* vs *trevlig*; es, pt-BR and fr speakers use *vara* for hair and eyes; *hår* is a mass *ett*-noun (*långt hår*) [I]. *duktig* (capable, good at) has no direct match in most native languages [I].
- **Teach and prove:** Describe a picture; choose the adjective form. One productive use = a person description with correctly agreeing adjectives.
- **Sources:** Word list [I].

### `feelings-vocab`
- **Form:** *glad*, *ledsen*, *arg*, *trött*, *rädd*, *nervös*, *orolig*, *stolt*, *besviken*, *kär*, *uttråkad*; *känna sig*, *vara*, *bli* + adjective [I].
- **Use:** Expressing and asking about moods [I].
- **Pitfalls:** en speakers read *glad* as "glad" (it means happy) and *ledsen* only as "sad" (also "sorry"); plural agreement (*glada*) missed by en and zh-Hans speakers; es, pt-BR and fr speakers use *ha* (*tener miedo*, *avoir peur*) instead of *vara rädd* [I].
- **Teach and prove:** Choose the feeling for a scene; Say-it. One productive use = *känner mig* or *blev* + an agreeing feeling adjective.
- **Sources:** Word list [I].

### `nature-and-animals-vocab`
- **Form:** *skog*, *sjö* (lake), *hav* (sea), *fjäll*, *berg*, *ö*, *skärgård*, *äng*, *strand*; animals *älg*, *räv*, *björn*, *fågel* (*fåglar*), *mus* (*möss*), *ko* (*kor*); plants *träd*, *blomma*, *svamp*, *bär*; *allemansrätten* (the right of public access) as a word field [I].
- **Use:** The outdoors, weather in nature, foraging and hiking [I].
- **Pitfalls:** en speakers read *sjö* as "sea"; irregular plurals (*möss*, *fåglar*); gender traps *ett träd*, *ett bär*, *ett berg* [I].
- **Teach and prove:** Picture choose, short reading on the outdoors. One productive use = a nature noun with correct article and plural.
- **Sources:** Word list and *allemansrätten* [I].

### `confusable-everyday-verbs`
- **Form:** *veta* (know a fact), *känna* (know a person; feel), *kunna* (know how, know a language); *tycka* (opinion), *tro* (believe, guess), *tänka* (think a thought, intend); *gå* (on foot), *åka* (by vehicle), *köra* (drive); *lära* (teach), *lära sig* (learn), *plugga* (study, informal); *låna* (borrow, and lend in casual use), *låna ut* (lend) [I].
- **Use:** Picking the right verb by meaning; each pair is high-frequency [I].
- **Pitfalls:** en speakers use *tänka* for opinions and *gå* for vehicles; fr speakers map *savoir*/*connaître* well (positive) but merge *tycka*/*tro* as *penser*; es and pt-BR speakers merge *veta*/*kunna* (*saber*); zh-Hans speakers merge *veta*/*känna* (*zhīdào*/*rènshi* positive partly); hi speakers merge *gå*/*åka* (*jānā*) [I].
- **Teach and prove:** Choose the verb for a context; translate. One productive use = the correct member of a set chosen in a produced answer.
- **Sources:** Holmes & Hinchliffe, lexical notes on verbs [I].

### `particle-verb-stress`
- **Form:** In a particle verb the particle carries the stress and the verb is unstressed (*tycka OM*); a verb + unstressed preposition has stress on the verb [I].
- **Use:** Stress separates particle verb from verb + preposition, sometimes changing the meaning (*hälsa PÅ* = visit vs *HÄLSA på* = greet) [I].
- **Pitfalls:** All learners stress the verb; en speakers have similar phrasal-verb stress (positive); fr speakers move stress to the phrase end regardless; zh-Hans speakers give equal weight [I].
- **Teach and prove:** Listening: which meaning (particle verb or verb + preposition); Say-it with feedback only, since both readings transcribe identically (phonology Scoring field). Practice evidence; not counted for level-up (D8).
- **Sources:** Riad, *The Phonology of Swedish* (2014), stress [I]; `docs/curriculum/sv.md`, pronunciation inventory notes (particle stress scorable) [V-doc].

### `compound-word-accent`
- **Form:** Compounds take accent 2, with the main stress on the first part and a secondary stress on the last part [I].
- **Use:** The compound melody signals one word, even when the parts are monosyllabic with accent 1 alone [I].
- **Pitfalls:** en speakers stress the first part (positive) but flatten accent 2; fr speakers stress the last part; es and pt-BR speakers shift the main stress towards the last part, as in their own compounds; zh-Hans speakers put a tone on each syllable; hi speakers give both parts equal stress (one prediction per language, shared with `docs/curriculum/phonology/sv.md`) [I].
- **Teach and prove:** Listening discrimination; Say-it with feedback only (word accents are not scored at launch). Recognition only.
- **Sources:** Riad 2014, compound accent [I]; `docs/curriculum/sv.md`, pronunciation inventory notes [V-doc].

### `double-consonant-spelling`
- **Form:** A doubled consonant or *ck* after a short stressed vowel (*tack*, *glass*); final *m* and *n* are written single after a short vowel but doubled before an ending (*dum* → *dumma*, *man* → *mannen*, *rum* → *rummet*) [I]. Short vowel before two different consonants: no doubling [I].
- **Use:** Spelling from speech, reading vowel length [I].
- **Pitfalls:** es, pt-BR and fr speakers ignore doubling (no length contrast); en speakers write *k* for *ck* and double letters as in English; zh-Hans speakers drop final consonants in dictation [I].
- **Teach and prove:** Dictation; choose the spelling. One productive use = a correctly spelled double consonant, including *-mm-*/*-nn-* before an ending.
- **Sources:** Språkrådet, *Svenska skrivregler*, double consonants [I]; `docs/curriculum/sv.md`, description [V-doc].

### `everyday-connectors`
- **Form:** Coordinators *och*, *men*, *eller*, *för*, *så*; subordinators *att*, *när*, *om*, *eftersom*; adverb *sen* (then), which takes inversion [I].
- **Use:** Joining simple sentences in speech and writing, choosing the word order each connector demands [I].
- **Pitfalls:** All learners treat *sen* like *och* and skip inversion; en, es, pt-BR and fr speakers treat *för* like *eftersom* and move *inte*; zh-Hans and hi speakers omit connectors between clauses [I].
- **Teach and prove:** Join-sentence items; ordering. One productive use = two clauses joined with a connector and correct word order.
- **Sources:** Holmes & Hinchliffe, conjunctions and conjunctional adverbs [I]; `docs/curriculum/can-do.md` §2 shared id [V-doc].

### `invitations-and-arrangements`
- **Form:** *ska vi* (suggestion), *vill du*, *har du lust att*, *gärna*, *tyvärr*, *jag kan inte*, *passar det*, *funkar det*, *vi hörs*, *vi ses* [I].
- **Use:** Inviting, accepting, declining with a reason, suggesting a time and place, rearranging [I].
- **Pitfalls:** en speakers read *ska vi* as obligation ("shall we" is close, positive for British English); all learners lack *gärna* (gladly, willingly); hi and zh-Hans speakers decline indirectly where Swedes expect a short reason [I].
- **Teach and prove:** Making-plans scene target; Say-it. One productive use = an invitation with *ska vi* or a decline with *tyvärr* + reason.
- **Sources:** Chunks [I]; `docs/curriculum/can-do.md` §2 [V-doc].

### `online-transactions`
- **Form:** *logga in*/*ut*, *BankID*, *beställa*, *boka*, *bekräftelse*, *kundvagn*, *varukorg*, *betala*, *registrera sig*, *leverans*, *spåra* [I].
- **Use:** Booking, ordering and registering online, reading confirmation messages and BankID log-in screens as text [I].
- **Pitfalls:** All learners miss the particle in *logga in*/*ut*; en speakers expect English UI words; zh-Hans and hi speakers may not know BankID as a concept (Swedish digital ID) [I].
- **Teach and prove:** Screen-reading items (choose the right button); a typed booking form. One productive use = completing a mock booking step with the right field values.
- **Sources:** `docs/curriculum/sv.md` description (BankID screens) [V-doc]; terms [I].

### `relaying-the-main-point`
- **Form:** *att*-clauses after *det står*, *hon sa*, *de skriver*; subordinate clause order inside [I].
- **Use:** Passing on the main point of a short notice, message or announcement [I].
- **Pitfalls:** All learners keep main-clause order after *att* in writing (accepted in speech); en speakers omit *att* (English "that"-drop); es, pt-BR and fr speakers add *som* for *que* [I].
- **Teach and prove:** Relay task (read or listen, then type or say the point). One productive use = an *att*-clause relaying a point with correct order. For word order to count, the clause must contain *inte* or another sentence adverb (*alltid*, *också*, *kanske*); items are built with negated content.
- **Sources:** `docs/curriculum/can-do.md` §2 [V-doc]; forms [I].

### `group-task-language`
- **Form:** *vad tycker du*, *ska vi*, *jag håller med*, *jag håller inte med*, *jag tar*, *du kan*, *bra idé* [I].
- **Use:** Simple group work: asking opinions, suggesting, agreeing, dividing tasks [I].
- **Pitfalls:** All learners miss that *hålla med* is a particle verb (stress *med*); en speakers use *tänka* for opinions; zh-Hans and hi speakers avoid open disagreement, which Swedish group work expects in mild form [I].
- **Teach and prove:** Group scene target. One productive use = a suggestion with *ska vi* or agreement with *håller med*.
- **Sources:** Chunks [I]; `docs/curriculum/can-do.md` §2 [V-doc].

### `telling-what-you-did`
- **Form:** Past-tense chain with sequencers *först*, *sen*, *efter det*, *till slut*, and time phrases *i helgen*, *i går*, *på kvällen* [I].
- **Use:** A short series of past events about a weekend, trip or work day [I].
- **Pitfalls:** All learners skip inversion after a fronted sequencer; fr speakers use the perfect with time words; zh-Hans speakers drop past marking [I].
- **Teach and prove:** Short narrative (typed or Say-it). One productive use = two past events in sequence with correct V2 and past forms.
- **Sources:** `docs/curriculum/sv.md` description [V-doc]; forms [I].

### `polite-requests`
- **Form:** *kan du*, *skulle du kunna*, *kan jag få*, *får jag*, *tack*, *snälla* (pleading, informal) [I].
- **Use:** Softening requests with questions and modals; politeness without *ni* [I].
- **Pitfalls:** fr, es, pt-BR and hi speakers use *ni* to one person for politeness; en speakers search for "please" and overuse *snälla*; hi speakers stack politeness markers (over-polite, not wrong) [I].
- **Teach and prove:** Transform command → request; scene target. One productive use = a softened request with *kan du* or *skulle du kunna*.
- **Sources:** `docs/curriculum/sv.md`, description and `du-as-default` [V-doc]; forms [I].

### `informal-messages`
- **Form:** Spoken spellings (*mej*, *dej*, *dom*, *nåt*, *sen*), abbreviations (*mvh*, *ok*, *pga*), emoji conventions [I].
- **Use:** Chats and short notes between friends and colleagues; never in formal tasks from B1 [I].
- **Pitfalls:** zh-Hans and hi speakers use formal letter openings in chats; en speakers transfer English abbreviations; all later carry spoken spellings into formal writing [I].
- **Teach and prove:** Chat-writing items graded with informal acceptance rules. One productive use = an informal message using register-appropriate forms.
- **Sources:** `docs/curriculum/sv.md`, spoken-forms decision and grading notes [V-doc]; abbreviations [I].

### `thanking-routines`
- **Form:** *tack för senast* (thanks for last time), *tack för maten*, *tack för i dag*, *tack för hjälpen*, *tack för att du* [I].
- **Use:** Thanks after the event as expected social routines; *tack för senast* when next meeting someone after their hospitality [I].
- **Pitfalls:** All learners omit these routines, which can seem ungrateful; en speakers use only immediate thanks; hi speakers find repeated thanks among friends formal [I].
- **Teach and prove:** Scene targets (after dinner, meeting a host again); choose the routine. One productive use = the right routine produced in context.
- **Sources:** Routines [I].

## B1

### `s-passive`
- **Form:** *-s* added to the active form: present *-as* (*öppnas*), *-s* after group 2 with the *-er* dropping its *e* (*köps*, *stängs*), group 3 *-s* (*bos*-type rare); stems ending in *-s* keep *-es* in the present passive (*läses*, not *läss*) [V, read 2026-12-09: https://en.wikipedia.org/wiki/Swedish_grammar, Verbs, introductory paragraphs]; past *-ades*, *-des*, *-tes* (*öppnades*, *stängdes*, *köptes*), strong *skrevs*; supine *-ats*, *-ts*, *-its* (*har öppnats*, *har skrivits*); infinitive *-as* after modals (*kan köpas*, *ska skickas*). Agent with *av* [I].
- **Use:** News, signs, instructions, official letters; Swedish uses the passive more than English [I]. Focus on the action, agent usually left out [I].
- **Pitfalls:** en speakers default to *bli* + participle or avoid the passive; es, pt-BR and fr speakers use a reflexive *sig* calque (*se vende*, *se vend*); zh-Hans speakers transfer the adversative *bèi* sense; all learners confuse the s-passive with deponent and reciprocal *-s* verbs [I].
- **Teach and prove:** Transform active → s-passive, including an *-s* stem (*läses*); read signs and news; typed fill-blank. One productive use = a correctly formed s-passive (present, past or after a modal) in a produced answer.
- **Sources:** en.wikipedia.org/wiki/Swedish_grammar, "Verbs", introductory paragraphs (-s added, -r replaced, -er often loses -e- except in monosyllables and -s stems, more frequent than in English), read 2026-12-09 [V]; Holmes & Hinchliffe, the passive [I].

### `bli-passive`
- **Form:** *bli* + past participle agreeing with the subject (*blev stulen*, *blev stulet*, *blev stulna*); *vara* + participle for a resulting state (*är stängd*) [I].
- **Use:** *bli* marks an event or change; *vara* the state that results [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12-09]. *bli* is often a single occurrence [I]. The s-passive is more neutral for routine or general processes [I].
- **Pitfalls:** en speakers use *vara* for events ("was stolen"); all learners leave the participle unagreeing (*blev stulen* with an *ett*-subject); fr, es and pt-BR speakers agree for masculine/feminine and miss the neuter *-t* [I].
- **Teach and prove:** Choose *bli*/*vara*; agreement items. One productive use = *bli* + an agreeing participle describing an event.
- **Sources:** Holmes & Hinchliffe, the periphrastic passive [I].

### `deponent-verbs`
- **Form:** Verbs with only an *-s* form and active meaning: *hoppas*, *finnas*, *minnas*, *låtsas*, *andas*, *trivas*, *lyckas*, *synas*, *kännas*, *svettas* [I]. Present *hoppas*, *finns*, *minns*, *trivs*; past *hoppades*, *fanns*, *mindes*, *trivdes*, *lyckades*; supine *hoppats*, *funnits*, *mints*, *trivts* [I].
- **Use:** Everyday meaning (*trivas* = enjoy being somewhere; *lyckas* = succeed) [I].
- **Pitfalls:** All learners drop the *-s* (*hoppar*) or treat them as passive; en speakers add a reflexive (*trivs sig*); es, pt-BR and fr speakers map *trivas* to *gustar*/*plaire* structures [I].
- **Teach and prove:** Tense transform; choose the form. One productive use = a deponent verb in the correct tense.
- **Sources:** Holmes & Hinchliffe, deponent verbs [I].

### `reciprocal-s-verbs`
- **Form:** *ses*, *hörs*, *träffas*, *kramas*, *pussas*, *slåss*; past *sågs*, *hördes*, *träffades* [I].
- **Use:** Doing something to each other; very frequent in leave-taking chunks (*vi ses*, *vi hörs*) [I].
- **Pitfalls:** All learners add *varandra* redundantly or use the active verb with *varandra*; es, pt-BR and fr speakers use a reflexive pronoun (*nos vemos*, *on se voit*) calque [I].
- **Teach and prove:** Choose the reciprocal form; chunk Say-it. One productive use = a reciprocal *-s* verb used in context.
- **Sources:** Holmes & Hinchliffe, reciprocal verbs [I].

### `pluperfect`
- **Form:** *hade* + supine (*hade ätit*, *hade gått*) [I].
- **Use:** An event before another past event; frequent with *när*, *innan*, *efter att* [I]. In subordinate clauses *hade* may be omitted in writing (B2, ha-deletion) [I].
- **Pitfalls:** zh-Hans speakers omit it; fr, es and pt-BR speakers use *var* + participle for motion verbs; all learners use the participle instead of the supine (*hade skriven*) [I].
- **Teach and prove:** Sequence two past events; transform. One productive use = *hade* + correct supine for an earlier past.
- **Sources:** Holmes & Hinchliffe, the pluperfect [I].

### `conditional-om-clauses`
- **Form:** Real condition: *om* + present, main clause present or future [I]. Unreal (present): *om* + past (*om jag hade*, *om jag var*/*vore*) with *skulle* + infinitive or the past in the main clause [I]. The past unreal pattern (*om* + *hade* + supine) is taught at B2 (`unreal-past-conditionals`) [I]. Fronted *om*-clause triggers inversion [I].
- **Use:** Conditions, advice, hypotheticals; *vore* is the only subjunctive taught for production [I].
- **Pitfalls:** en speakers put *skulle* in the *om*-clause ("if I would"); fr, es and pt-BR speakers look for a conditional ending and use *skulle* in both clauses; zh-Hans speakers omit *om*; all forget inversion after the fronted clause [I].
- **Teach and prove:** Transform real → unreal; complete-the-clause items. One productive use = an unreal condition with past in the *om*-clause and *skulle* in the main clause.
- **Sources:** Holmes & Hinchliffe, conditional clauses and the subjunctive *vore* [I]; `docs/curriculum/sv.md`, spoken-forms decision (*vore*) [V-doc].

### `past-participle-forms`
- **Form:** Group 1 *-ad*/*-at*/*-ade* (*målad*); group 2 *-d*/*-t*/*-da* (*stängd*, *stängt*, *stängda*) or *-t*/*-t*/*-ta* (*köpt*, *köpta*); group 3 *-dd*/*-tt*/*-dda* (*sydd*); strong *-en*/*-et*/*-na* (*skriven*, *skrivet*, *skrivna*) [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12-09]. Definite and plural in *-a*; group 1 *-ade* [I].
- **Use:** Adjectival use and with *bli*/*vara*; frequent on signs (*stängt*, *förbjuden*-type labels) [I].
- **Pitfalls:** All learners use the supine (*skrivit*) as an adjective; en and zh-Hans speakers leave participles unagreeing; fr, es and pt-BR speakers agree for gender categories that do not exist [I].
- **Teach and prove:** Agreement items; sign reading. One productive use = an agreeing participle in *-en*/*-et*/*-na* or *-d*/*-t*/*-da*.
- **Sources:** en.wikipedia.org/wiki/Swedish_grammar, "Supine form" (group 4 supine -it vs neuter participle -et), read 2026-12-09 [V]; Holmes & Hinchliffe, participles [I].

### `present-participle`
- **Form:** *-ande* (most verbs: *spännande*, *levande*), *-ende* after stems ending in a long vowel (*boende*, *gående*) [I].
- **Use:** Adjective (*spännande*), adverb, noun (*en studerande*, *de boende*), and with *bli* or *komma* (*komma springande*, *bli sittande*) [I]. Not a progressive tense [I].
- **Pitfalls:** en speakers use it as a progressive ("-ing"); es, pt-BR and fr speakers use it as a gerund (*-ando*, *en ...-ant*); hi speakers transfer *-te hue* [I].
- **Teach and prove:** Recognise; form adjectives; choose correct use. One productive use = a present participle used as an adjective.
- **Sources:** Holmes & Hinchliffe, the present participle [I].

### `indirect-questions`
- **Form:** *om* (whether) for yes/no; question words for open questions; subordinate order (sentence adverb before the finite verb) [I]. *vad som*, *vem som*, *vilken som* when the question word is the subject [I].
- **Use:** Asking politely, reporting questions, admin and service talk [I].
- **Pitfalls:** All learners keep inversion from the direct question; en speakers omit *som* with subject question words; es, pt-BR and fr speakers use *si* → *om* correctly (positive) but omit *som*; zh-Hans speakers keep the question word in place [I].
- **Teach and prove:** Transform direct → indirect; ordering. One productive use = an indirect question with correct order and *som* where required.
- **Sources:** Holmes & Hinchliffe, indirect questions [I].

### `relative-clauses-advanced`
- **Form:** *vars* (whose), *vilket* (referring to a whole clause), *vilken*/*vilket*/*vilka* in formal style and after a preposition, *där* and *dit* for places, preposition stranded at the end with *som* (or with zero relative) [I].
- **Use:** Richer description in writing and careful speech; *vilket* to comment on a whole statement [I].
- **Pitfalls:** en, fr, es and pt-BR speakers front the preposition with *som* (impossible); all use *som* for a whole-clause reference; zh-Hans and hi speakers avoid post-nominal relatives [I].
- **Teach and prove:** Join sentences; choose relative. One productive use = a stranded preposition with *som*, or *vilket* referring to a clause.
- **Sources:** Holmes & Hinchliffe, relative pronouns and adverbs [I].

### `sentence-adverb-placement`
- **Form:** Sentence adverbs *inte*, *alltid*, *aldrig*, *också*, *kanske*, *ju*, *väl*, *nog*, *redan*, *bara*: in main clauses after the finite verb (and after the subject if inverted); in subordinate clauses before the finite verb [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12-09].
- **Use:** The core of Swedish clause structure; *ju*, *väl*, *nog* are unstressed (`discourse-particles`) [I].
- **Pitfalls:** en speakers put *alltid*/*aldrig* before the main-clause verb; fr, es and pt-BR speakers place adverbs after the object; hi speakers place them before the final verb [I].
- **Teach and prove:** Ordering items in both clause types. One productive use = correct placement of a sentence adverb in a main and a subordinate clause.
- **Sources:** Teleman et al., *Svenska Akademiens grammatik*, positional scheme [I]; en.wikipedia.org/wiki/Swedish_grammar, "Syntax", read 2026-12-09 [V].

### `fronting-and-inversion`
- **Form:** Any constituent (object, adverbial, predicative, subordinate clause) in first position, followed by the finite verb, then the subject [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12-09].
- **Use:** Linking to the previous sentence or putting emphasis; fronted objects and adverbials are common in speech [I].
- **Pitfalls:** en, es, pt-BR, fr and zh-Hans speakers keep subject before verb; hi speakers place the verb last [I]. Learners also front two constituents [I].
- **Teach and prove:** Transform by fronting; ordering. One productive use = a fronted non-subject with inversion.
- **Sources:** en.wikipedia.org/wiki/Swedish_grammar, "Syntax" (fronted element followed by the finite verb), read 2026-12-09 [V]; Teleman et al., fundament [I].

### `cleft-sentences`
- **Form:** *det är/var* + focused element + *som* + rest; in questions *vem är det som*, *vad är det som*, *var är det som* [I].
- **Use:** Focus and contrast; very frequent in spoken questions, more than in English [I].
- **Pitfalls:** All learners omit *som*; en speakers avoid clefts in questions; fr speakers transfer *c'est ... qui* (positive); es and pt-BR speakers use *es ... que* (positive) [I].
- **Teach and prove:** Transform to a cleft; listening for focus. One productive use = a cleft question with *det som*.
- **Sources:** Holmes & Hinchliffe, cleft sentences [I].

### `infinitive-clauses`
- **Form:** *för att* + infinitive (purpose), *utan att* + infinitive (without), *efter att* + *ha* + supine (after doing), *istället för att* [I]. *innan* is normally followed by a full clause rather than an infinitive in standard Swedish [I].
- **Use:** Purpose, manner and sequence with a shared subject [I].
- **Pitfalls:** en speakers use *att* alone for purpose ("to"); fr, es and pt-BR speakers use *för* without *att*; all learners use *-ing*-like forms after *utan* [I].
- **Teach and prove:** Join sentences; choose the connector. One productive use = *för att* or *utan att* + infinitive.
- **Sources:** Holmes & Hinchliffe, infinitive phrases [I].

### `connector-adverbs-and-inversion`
- **Form:** *därför*, *dessutom*, *sedan*/*sen*, *ändå*, *alltså*, *annars*, *då*, *sedan* in first position, followed by inversion; contrasted with *eftersom* (subordinator, no inversion inside) and *för* (coordinator, no inversion) [I].
- **Use:** Linking sentences in narrative and argument [I].
- **Pitfalls:** en, es, pt-BR and fr speakers skip inversion after *därför* (like "therefore" or *por eso*); all learners mix *därför* (therefore) with *eftersom* (because); zh-Hans speakers use paired connectors (*yīnwèi ... suǒyǐ*) and double them [I].
- **Teach and prove:** Choose connector by meaning; ordering. One productive use = a connector adverb in first position with inversion.
- **Sources:** Holmes & Hinchliffe, conjunctional adverbs [I]; `docs/curriculum/sv.md`, English contrast [V-doc].

### `reported-speech-tense`
- **Form:** *sa att*, *frågade om*, *berättade att* + subordinate order; tense shift (present → past, perfect → pluperfect) after a past reporting verb in writing; often no shift in speech when the content is still true [I].
- **Use:** Reporting statements and questions [I].
- **Pitfalls:** All learners keep main-clause order after *att*; fr, es and pt-BR speakers shift mechanically everywhere (acceptable); zh-Hans and hi speakers do not shift at all [I].
- **Teach and prove:** Transform direct → reported. One productive use = a reported statement with subordinate order and a consistent tense. For word order to count, the clause must contain *inte* or another sentence adverb (*alltid*, *också*, *kanske*); items are built with negated content.
- **Sources:** Holmes & Hinchliffe, reported speech [I].

### `two-part-conjunctions`
- **Form:** *både ... och*, *varken ... eller*, *antingen ... eller*, *inte bara ... utan också* [I].
- **Use:** Pairing alternatives and additions [I].
- **Pitfalls:** en speakers use *och* after *varken* ("neither ... nor" mapping) or add *inte* with *varken* (double negative); fr, es and pt-BR speakers use *men också* for *utan också* (*mais aussi*, *sino también* is close: *utan* after a negative) [I].
- **Teach and prove:** Choose the pair; typed fill-blank. One productive use = a correct two-part conjunction.
- **Sources:** Holmes & Hinchliffe, correlative conjunctions [I].

### `sjalv-and-egen`
- **Form:** *själv* (singular), *själva* (plural), *självt* (neuter, formal) [I]; *egen*, *eget*, *egna* (own, agreeing; definite *egna*); *varandra* (each other).
- **Use:** Emphasis (*själv*), ownership (*egen*), reciprocity (*varandra*) [I].
- **Pitfalls:** en speakers use *sig själv* for emphasis instead of *själv*; all learners leave *egen* unagreeing; fr, es and pt-BR speakers use *själv* for *même* in "same" (*samma*) [I].
- **Teach and prove:** Choose form; agreement items. One productive use = an agreeing *egen*/*eget*/*egna* or correct *själv*/*själva*.
- **Sources:** Holmes & Hinchliffe, pronouns: *själv*, *egen* [I].

### `bli-uses`
- **Form:** *bli* (*blir*, *blev*, *blivit*) [I].
- **Use:** "Become" (change of state), the passive auxiliary (`bli-passive`), and fixed expressions (*bli av*, *bli kvar*, *bli sjuk*) [I]. *blev* for a completed change at a past time; *har blivit* for a change with present relevance [I].
- **Pitfalls:** en speakers use *vara* or *få* for "get" (get tired); fr, es and pt-BR speakers use *göra sig* or *sätta sig* (*se poner*, *ficar*); all mix *blev*/*har blivit* like past/perfect [I].
- **Teach and prove:** Choose *bli*/*vara*; tense choice. One productive use = *bli* for a change of state with the right tense.
- **Sources:** Holmes & Hinchliffe, *bli* [I].

### `written-de-dem`
- **Form:** Written *de* (subject), *dem* (object); speech *dom* for both [I].
- **Use:** Formal writing requires the split; informal writing accepts *dom* [I].
- **Pitfalls:** All learners who learnt *dom* first choose by guess; native writers also confuse them [I]; en speakers map "they"/"them" (positive transfer once taught).
- **Teach and prove:** Choose *de*/*dem* in written texts; substitution test with *vi*/*oss*. One productive use = correct *de*/*dem* in a formal text.
- **Sources:** `docs/curriculum/sv.md`, spoken-forms decision [V-doc]; Språkrådet, *Svenska skrivregler* [I].

### `verb-and-adjective-prepositions`
- **Form:** *tänka på*, *vänta på*, *tro på*, *titta på*, *lyssna på*, *bo i*, *intresserad av*, *rädd för*, *nöjd med*, *trött på*, *kär i*, *stolt över*, *beroende av* [I]. The preposition stays at the end in questions and relative clauses [I].
- **Use:** Learnt with each word; *på* is very frequent [I].
- **Pitfalls:** en speakers translate prepositions directly (*vänta för*, *intresserad i*); fr, es and pt-BR speakers use *av* for *de* everywhere; zh-Hans and hi speakers omit the preposition [I].
- **Teach and prove:** Choose the preposition; typed fill-blank. One productive use = the correct preposition with a taught verb or adjective.
- **Sources:** Holmes & Hinchliffe, prepositional verbs and adjectives [I].

### `work-and-study-vocab`
- **Form:** *jobb*, *arbete*, *ansökan*, *CV*, *intervju*, *anställning*, *lön*, *chef*, *kollega*, *fack* (union), *kollektivavtal*, *semester* (holiday leave); *förskola*, *grundskola*, *gymnasium*, *universitet*, *högskola*, *SFI* (Swedish for immigrants) [I]. B1 band [I].
- **Use:** Job applications, the workplace, education [I].
- **Pitfalls:** en speakers: *semester* = holiday, *chef* = boss; fr, es and pt-BR speakers: *gymnasium* = upper secondary school (not a gym), *semester* (*semestre*) false friend; gender traps *ett jobb*, *ett arbete* [I].
- **Teach and prove:** Job-ad reading; application scene. One productive use = a work or study noun used correctly in a written application line.
- **Sources:** Word list [I]; `docs/curriculum/sv.md` description [V-doc].

### `technology-internet-vocab`
- **Form:** *dator*, *mobil*, *app*, *konto*, *lösenord*, *ladda ner*, *ladda upp*, *mejl*, *sms*, *skärm*, *BankID*, *wifi*; English loans with Swedish gender (*en app*, *ett mejl*, *ett sms*) [I].
- **Use:** Devices, accounts, online services [I].
- **Pitfalls:** All learners guess the gender of loans; en speakers use English spellings (*mail*); particle verbs *ladda ner* [I].
- **Teach and prove:** UI reading; choose gender for loans. One productive use = a tech noun with correct article.
- **Sources:** Word list [I].

### `housing-vocab`
- **Form:** *hyra*, *hyresvärd*, *hyreskontrakt*, *förstahandskontrakt*, *andrahand* (sublet), *bostadskö*, *bostadsrätt*, *hyresrätt*, *granne*, *tvättstuga* [I].
- **Use:** Renting and housing administration [I].
- **Pitfalls:** All learners lack the concepts *bostadsrätt* and *bostadskö*; en speakers confuse *hyra* (rent, noun and verb) usage [I].
- **Teach and prove:** Ad reading; contract-term matching. One productive use = a housing term used correctly in an inquiry.
- **Sources:** Word list and concepts [I].

### `everyday-admin-vocab`
- **Form:** *personnummer*, *folkbokföring*, *Skatteverket*, *Försäkringskassan*, *Migrationsverket*, *blankett*, *ansöka*, *intyg*, *digital brevlåda*, *kivra* [I].
- **Use:** Letters from authorities, registering, benefits [I].
- **Pitfalls:** All learners treat agency names as translatable; *blankett* (form) vs blanket for en speakers [I].
- **Teach and prove:** Letter reading items. One productive use = identifying the right agency or form term in a task.
- **Sources:** Agency names [I]; `docs/curriculum/sv.md` description [V-doc].

### `false-friends`
- **Form:** Keyed by native language [I]. en: *eventuellt* (possibly), *aktuell* (current), *semester* (holiday), *rolig* (fun), *glass* (ice cream), *gift* (married, poison), *chef* (boss), *kind* (cheek), *fart* (speed), *slut* (end), *blankett* (form) [I]. es and pt-BR: *rar* (sweet, kind), *fin* (nice), *semester*, *kostym* (suit) [I]. fr: *semester*, *bra* (good, not arm), *kostym* [I]. zh-Hans and hi: mostly via English loans [I].
- **Use:** Reading and listening accuracy [I].
- **Pitfalls:** As listed per native language; fr speakers share many Latin loans with Swedish (*aktuell* = *actuel*: positive) [I].
- **Teach and prove:** Choose meaning items per native language. One productive use = a false friend used with its Swedish meaning.
- **Sources:** `docs/curriculum/sv.md`, English contrast note (*eventuellt*, *aktuell*, *semester*, *rolig*, *glass*) [V-doc]; others [I].

### `loanwords-and-anglicisms`
- **Form:** English loans with Swedish spelling and endings (*mejla*, *chatta*, *googla*, *jobba*, *fixa*), gender (*en app*, *ett mejl*), Swedish equivalents preferred in formal text (*e-post*) [I].
- **Use:** Informal speech uses many loans; formal texts prefer Swedish words [I].
- **Pitfalls:** en speakers keep English spelling and plural *-s*; fr, es and pt-BR speakers assign gender from their own language [I].
- **Teach and prove:** Choose formal/informal word; inflection items. One productive use = a loan verb correctly inflected.
- **Sources:** Språkrådet recommendations [I].

### `sentence-stress-and-rhythm`
- **Form:** Stress-timed rhythm: stressed syllables (long vowel or long consonant) carry the beat and unstressed syllables are shortened; the main sentence accent falls on new information; function words (pronouns, prepositions, auxiliaries, *och*, *att*) are unstressed and reduced [I].
- **Use:** Intelligibility and natural flow; unstressed pronunciation of function words is what produces the spoken forms (`spoken-reduced-forms`) [I].
- **Pitfalls:** es, pt-BR, fr and zh-Hans speakers give each syllable similar length (syllable timing); hi speakers stress function words and pronouns; en speakers are close (stress-timed, positive) but reduce vowels to schwa where Swedish keeps a full short vowel [I].
- **Teach and prove:** Listening for the stressed word; shadowing Say-it with feedback. Stress position on single words is scorable; phrase rhythm is feedback only. Recognition only for mastery.
- **Sources:** Riad, *The Phonology of Swedish* (2014), stress and prosody [I]; `docs/curriculum/sv.md`, pronunciation inventory notes [V-doc].

### `connected-speech-reductions`
- **Form:** Dropped endings (*-t* in *det*, *-g* in *jag*, *-de* in past forms in fast speech), merged words, *r* fused with a following dental across word boundaries, *n* assimilated to the next consonant [I].
- **Use:** Understanding fast natural speech in the feed; not required in production [I].
- **Pitfalls:** All learners lose word boundaries; en speakers expect English reductions; zh-Hans and es speakers miss dropped final consonants; learners taught only written forms fail to recognise everyday words [I].
- **Teach and prove:** Listening items: transcribe or choose the written form of a reduced chunk. Recognition only.
- **Sources:** `docs/curriculum/sv.md`, grading notes (recognition only) and description [V-doc]; individual reductions [I].

### `intonation-patterns`
- **Form:** The focal accent (a high pitch on the key word), continuation melody (non-final rise or level) vs final melody (fall), and how word accents 1 and 2 combine with focus within the phrase [I].
- **Use:** Marking what is new or important, listing, signalling that a turn continues [I].
- **Pitfalls:** zh-Hans speakers impose a lexical tone on each syllable; fr speakers put a rise at every phrase end; en speakers use a high final rise on statements; es, pt-BR and hi speakers carry their own nuclear pitch patterns [I].
- **Teach and prove:** Listening (which word is focused; is the speaker finished); Say-it with feedback only, not scored. Recognition only.
- **Sources:** Riad 2014, intonation [I]; `docs/curriculum/sv.md`, pronunciation inventory notes (intonation feedback only) [V-doc].

### `discourse-particles`
- **Form:** Unstressed *ju* (as we both know), *väl* (I suppose, isn't it), *nog* (probably), *då* (then, softener in questions and imperatives), and the fillers and hedges *ba* (just, quote marker), *liksom*, *typ*, *asså* (*alltså*) [I]. *ju*, *väl*, *nog* sit in the sentence-adverb slot [I].
- **Use:** Signalling shared knowledge, seeking agreement, hedging; frequent in speech, *ba*, *typ*, *asså* informal and youth-associated [I].
- **Pitfalls:** All learners stress *ju* or *väl*, which changes the meaning; en, es, pt-BR and fr speakers have no direct equivalents and omit them (sounding blunt); zh-Hans speakers map them onto final particles (*ba*, *ne*) and place them at the end; overuse of *typ* sounds childish to some [I].
- **Teach and prove:** Listening for function; choose the particle; place it in the slot. One productive use = *ju* or *väl* used unstressed in the sentence-adverb slot in a chat or Say-it.
- **Sources:** Teleman et al., *Svenska Akademiens grammatik*, modal sentence adverbs [I]; Kotsinas (1994), *Ungdomsspråk*, for *ba*/*typ* [I].

### `spoken-fillers`
- **Form:** Hesitation sounds *eh*, *öh*, *ehm*; the ingressive (breathed-in) *ja* and *jo* as back-channel; *alltså*, *liksom*, *va*, *mm* [I].
- **Use:** Holding the turn, signalling listening; the ingressive *ja* is a well-known Swedish (and wider Nordic) back-channel [I].
- **Pitfalls:** Learners transfer native fillers (en *um*/*like*, es *este*, pt-BR *tipo*/*né*, fr *euh*/*bah*, zh-Hans *nàge*, hi *matlab*); learners take the ingressive *ja* for a gasp of surprise [I].
- **Teach and prove:** Listening items (identify back-channel vs answer). Recognition only.
- **Sources:** Ingressive *ja* and filler inventory [I].

### `idioms`
- **Form:** High-frequency idioms of conversation, taught as fixed units with their register label (neutral, informal); selection from frequency data and learner dictionaries [I]. No idiom text is fixed here; items are quoted only from a cited dictionary [I].
- **Use:** Everyday conversation, understanding the feed [I].
- **Pitfalls:** Literal translation in both directions (all learners); en speakers assume English idioms exist word for word; register misjudged by zh-Hans and hi speakers learning from written sources [I].
- **Teach and prove:** Meaning match; choose the situation; listening in context. One productive use = an idiom used in an appropriate context.
- **Sources:** Idiom selection to be taken from a cited dictionary (SAOL/SO via svenska.se) [I].

### `sequencing-a-story`
- **Form:** Sequencers *först*, *sedan*/*sen*, *efter det*, *till slut*, *då*; time clauses with *när*, *innan*, *efter att*; past, perfect and pluperfect (`pluperfect`) [I].
- **Use:** Telling a story or film plot in order [I].
- **Pitfalls:** All learners skip inversion after fronted sequencers and clauses; fr, es and pt-BR speakers use the perfect for narrative; zh-Hans speakers drop tense marking [I].
- **Teach and prove:** Story retell from pictures; ordering. One productive use = a short narrative with at least two sequencers and correct V2.
- **Sources:** `docs/curriculum/can-do.md` §2 shared id [V-doc]; forms [I].

### `expressing-opinion`
- **Form:** *jag tycker att*, *jag tror att*, *jag anser att* (formal), *enligt mig*, *vad tycker du om*; reasons with *eftersom*, *för* [I].
- **Use:** *tycker* for opinions from experience or taste, *tror* for beliefs about facts, *anser* in formal speech and writing [I].
- **Pitfalls:** en speakers use *tänker* for "I think"; fr, es and pt-BR speakers merge *tycker*/*tror* (*penser*, *creer*/*achar*); all keep main-clause order after *att* [I].
- **Teach and prove:** Opinion task with reason; choose *tycker*/*tror*. One productive use = an opinion with *tycker att* and a reason. For word order to count, the clause must contain *inte* or another sentence adverb (*alltid*, *också*, *kanske*); items are built with negated content.
- **Sources:** `docs/curriculum/can-do.md` §2 [V-doc]; Holmes & Hinchliffe, verbs of thinking [I].

### `cause-and-consequence`
- **Form:** *eftersom* (subordinate order), *för* (coordinator, main order), *därför* (adverb, inversion), *så* (so, result), *så att* (so that), *på grund av* (because of + noun) [I].
- **Use:** Giving reasons and results, each connector with its own word order [I].
- **Pitfalls:** All learners invert after *eftersom* or fail to invert after *därför*; en speakers use *därför att* and *eftersom* as interchangeable (largely fine) but confuse *därför* with "because"; es, pt-BR and fr speakers render *porque*/*parce que* always as *för* [I].
- **Teach and prove:** Join sentences; choose the connector. One productive use = a cause or result with correct order for the connector used.
- **Sources:** `docs/curriculum/can-do.md` §2 [V-doc]; Holmes & Hinchliffe, conjunctions [I].

### `complaints-and-problems`
- **Form:** *det är ett problem med*, *det fungerar inte*, *jag skulle vilja*, *kan ni*, *jag undrar om*, *reklamera*, *byta*, *pengarna tillbaka* [I].
- **Use:** Explaining a problem, complaining politely and asking for a solution in shops, housing and services [I].
- **Pitfalls:** zh-Hans and hi speakers may be too indirect for a Swedish service context, es, pt-BR and fr speakers too emphatic [I]; en speakers overuse *förlåt*; all learners use *ni* to one person for politeness.
- **Teach and prove:** Scene target (faulty product, landlord); typed complaint message. One productive use = a polite complaint with problem, request and indirect question.
- **Sources:** `docs/curriculum/can-do.md` §2 [V-doc]; chunks [I].

### `hopes-plans-ambitions`
- **Form:** *hoppas att*, *tänker* + infinitive, *ska*, *skulle vilja*, *drömmer om att*, *planerar att*, *har som mål att* [I].
- **Use:** Hopes, intentions, wishes and long-term goals [I].
- **Pitfalls:** All learners say *hoppar* (jumps) for *hoppas*; en speakers use *vill* for future plans; fr, es and pt-BR speakers use a subjunctive-like form after *hoppas* (Swedish uses the indicative) [I].
- **Teach and prove:** Write or say plans; choose the verb. One productive use = *hoppas att* or *tänker* + infinitive used correctly.
- **Sources:** `docs/curriculum/can-do.md` §2 [V-doc]; `deponent-verbs` entry [I].

### `online-comments-and-replies`
- **Form:** Reaction and reply conventions: agreement and disagreement chunks, *@*-replies, asking for clarification (*vad menar du*), informal spellings accepted [I].
- **Use:** Commenting on posts and replying to others [I].
- **Pitfalls:** zh-Hans and hi speakers over-formal; en speakers transfer English slang; all learners misjudge irony and tone; formal *ni* in comments sounds odd [I].
- **Teach and prove:** Write a reply to a post; choose an appropriate reaction. One productive use = a register-appropriate reply with an opinion or question.
- **Sources:** `docs/curriculum/can-do.md` §2 [V-doc]; conventions [I].

### `summarising-a-short-text`
- **Form:** *texten handlar om*, *artikeln tar upp*, *enligt texten*, s-passive for reported facts, *att*-clauses [I].
- **Use:** Passing on the information in a short, clear text on a familiar subject [I].
- **Pitfalls:** All learners copy sentences instead of condensing; main-clause order after *att*; en speakers use *om* wrongly with *handlar* [I].
- **Teach and prove:** Read a short text, write a 2–3 line summary; choose the best summary. One productive use = a summary sentence with *handlar om* or a correct s-passive. For word order to count, the clause must contain *inte* or another sentence adverb (*alltid*, *också*, *kanske*); items are built with negated content.
- **Sources:** `docs/curriculum/can-do.md` §2 [V-doc]; forms [I].

### `checking-understanding`
- **Form:** *förlåt?*, *va?* (informal), *vad sa du?*, *kan du upprepa*, *menar du att*, *har jag förstått rätt*, *alltså* [I].
- **Use:** Repeating back, asking for repetition, confirming details [I].
- **Pitfalls:** en speakers use *ursäkta?* only; *va?* can sound rude to some in formal contexts [I]; zh-Hans and hi speakers avoid asking and guess; indirect question order (`indirect-questions`).
- **Teach and prove:** Scene targets with a misheard detail. One productive use = a clarification request with correct indirect question order.
- **Sources:** `docs/curriculum/can-do.md` §2 [V-doc]; chunks [I].

### `informal-go-between`
- **Form:** *hon säger att*, *han undrar om*, *de vill veta*, *hon frågar vad*; subordinate order and pronoun shifts [I].
- **Use:** Relaying the main sense of what one person says to another in everyday situations (friends, family, neighbours) [I].
- **Pitfalls:** All learners keep direct-question order in the relayed question; pronoun shifts (*jag* → *hon*) missed; en speakers drop *att* [I].
- **Teach and prove:** Mediation task: hear one person, relay to another. One productive use = a relayed statement or question with correct order and pronouns. For word order to count, the clause must contain *inte* or another sentence adverb (*alltid*, *också*, *kanske*); items are built with negated content.
- **Sources:** `docs/curriculum/can-do.md` §2 [V-doc]; forms [I].

### `formal-register`
- **Form:** Greetings *Hej*, *Hej* + name, *Bästa* + name (formal) [I]; closings *Med vänliga hälsningar* (*mvh*), *Vänliga hälsningar*; written forms throughout (*mig*, *de*/*dem*, *något*, *sedan*); *du* as the neutral address used by Swedish authorities [I].
- **Use:** Formal emails and letters to employers, landlords, authorities [I].
- **Pitfalls:** fr, es, pt-BR and hi speakers use *ni* and long formulas (*Bästa herr*), which sound dated; zh-Hans speakers transfer elaborate politeness; all carry spoken spellings into formal writing (flagged) [I].
- **Teach and prove:** Write a formal email; choose opening and closing. One productive use = a formal message with correct opening, closing and written forms.
- **Sources:** `docs/curriculum/sv.md` description and grading notes [V-doc]; conventions [I].

### `spoken-vs-written-swedish`
- **Form:** Pairs: *dom* vs *de*/*dem*, *mej* vs *mig*, *nåt* vs *något*, *sen* vs *sedan*, *sa* vs *sade*; main-clause order after *att* in speech; *denna*/*detta* in writing vs *den här* in speech [I].
- **Use:** Choosing forms for the medium; both are correct in their place [I].
- **Pitfalls:** All learners mix registers within a text; learners who started from writing (zh-Hans, hi speakers learning from textbooks) sound bookish in speech; en speakers write *dom* [I].
- **Teach and prove:** Transform spoken → written and back; choose by task type. One productive use = a written text without spoken spellings, or a Say-it using spoken forms.
- **Sources:** `docs/curriculum/sv.md`, spoken-forms decision [V-doc].

### `regional-standard-recognition`
- **Form:** Finland Swedish (no word accents, no retroflex fusion, different sj-sound) and southern Swedish (Skåne: uvular *r*, diphthongised vowels) [V Wikipedia Swedish phonology, en.wikipedia.org, read 2026-12-09]; Finland Swedish's own vocabulary, Gothenburg and Norrland standards [I].
- **Use:** Recognising varieties in the feed and in real life; all are accepted in grading [I].
- **Pitfalls:** All learners take Finland Swedish or southern speech for errors or another language; learners with a uvular *r* (fr speakers) fear it is wrong (it is accepted) [I].
- **Teach and prove:** Listening: identify the same word across varieties; recognition only.
- **Sources:** `docs/curriculum/sv.md`, variety section [V-doc]; variety features [I].

## B2

### `passive-forms-advanced`
- **Form:** The s-passive after a modal is the infinitive plus *-s* (*kan ses*, *måste göras*, *ska betalas*), and in the perfect it is *ha* plus the supine plus *-s* (*har gjorts*, *hade skrivits*, *har byggts*) [I]. The present s-passive drops the *-r* (*kallas*, *byggs*); verbs of group 2 have a formal *-es* and a short form (*stärkes* beside *stärks*), but stems ending in *-s* keep *-es* (*läses*) [V, read 2026-12-09: https://en.wikipedia.org/wiki/Swedish_grammar, Verbs]. The *få* passive (*få* + object + participle, having something done to one, with a subject other than the usual one) is recognised [V, read 2026-12-09: https://en.wikipedia.org/wiki/Swedish_grammar, Passive voice, the fourth way]. The *bli* passive runs through all tenses: *blir*, *blev*, *har blivit*, *kommer att bli* plus the participle, which agrees with the subject (*blev stulen*, *blev stulet*, *blev stulna*) [I].
- **Use:** The s-passive is the general, neutral passive of writing, rules and news, and the normal one after modals and for generic or repeated actions [I]. The *bli* passive stresses a single event and its result and is more frequent in speech; *vara* plus the participle describes a state, not an event [I]. Choosing between them is a matter of tendency, not a strict rule, so lessons present the tendency and accept both where both are natural [I].
- **Pitfalls:** Speakers of en, es, pt-BR and fr overuse *bli* because it resembles "be/ser/être + participle", and put a reflexive *sig* where Swedish wants *-s* (from es *se*, pt-BR *se*, fr *se*) [I]. zh-Hans speakers link the passive to an adverse meaning (from 被) and avoid it for neutral events [I]. Learners at every level confuse the s-passive with deponent verbs (*hoppas*, *finnas*) and forget the *-s* on the supine (*har gjort* instead of *har gjorts*) [I].
- **Teach and prove:** Transform active to s-passive after a modal and in the perfect; choose-the-form between s-passive, *bli* passive and *vara* plus participle, with notices and news headlines as input; typed fill-blank of the participle agreement after *bli*. One productive use is a correctly formed s-passive after a modal or in the perfect, or a *bli* passive with the right agreement, in a typed or spoken answer.
- **Sources:** SAG, volume 4 (clause types, passive) [I]; HH, chapter on the passive voice [I]; map row `passive-forms-advanced` [V-doc: docs/curriculum/sv.md].

### `ha-deletion`
- **Form:** In a subordinate clause the finite auxiliary *har* or *hade* may be left out, so the supine stands alone after the subject (when + subject + supine, as in the pattern *som* + subject + supine) [I]. It applies only to the perfect and pluperfect auxiliary *ha*, and only in subordinate clauses; a main clause always keeps it [I].
- **Use:** Very frequent in written Swedish of every kind (news, reports, fiction) and possible in careful speech [I]. It carries no meaning difference: the reader restores *har* or *hade* from the context of the main clause [I]. In speech the auxiliary is usually kept [I].
- **Pitfalls:** Learners who meet a bare supine read it as a past tense or as a participle (all six native languages), and some overgeneralise the deletion to main clauses, where it is ungrammatical [I]. Whether *har* or *hade* is meant must be read from the main clause; en and fr speakers tend to assume the pluperfect [I].
- **Teach and prove:** Recognition first: reading items that ask which auxiliary was dropped; then transform a subordinate clause with *har* or *hade* into the deleted form in a formal-writing task. One productive use is a correct deletion in a subordinate clause of a written answer, with no deletion in the main clause.
- **Sources:** SAG, volume 4 (the auxiliary in subordinate clauses) [I]; HH, chapter on the perfect and pluperfect [I]; map placement note, B2 [V-doc: docs/curriculum/sv.md].

### `participle-attributes`
- **Form:** A participle with its own complements stands between the determiner and the noun: determiner + complement (often an *av*-phrase or adverbial) + participle + noun [I]. Past participles take the adjective endings, with *-a* (or *-e* for a male person) in the definite and plural, and present participles in *-ande* or *-ende* do not inflect [I]. Double definiteness applies: *den*, *det* or *de* before, the definite suffix on the noun [I].
- **Use:** A compact written style of reports, news and official texts that packs a relative clause into the noun phrase [I]. Speech and plain-language writing prefer a *som*-clause instead [I].
- **Pitfalls:** en, es, pt-BR and fr speakers expect the participle after the noun and lose the thread of a long prenominal phrase; zh-Hans speakers recognise the left-branching order from 的 phrases but miss the agreement ending [I]. hi speakers have prenominal participles too (positive transfer) but must add the double definiteness [I].
- **Teach and prove:** Reading items that unpack a participial attribute into a *som*-clause (choose the matching paraphrase); transform a *som*-clause into an attribute in a formal-writing task. Productive use: one correctly ordered and inflected participial attribute in written output; the receptive part is scored separately.
- **Sources:** SAG, volume 3 (noun phrases, attributes) [I]; HH, chapter on participles [I].

### `nominalisation`
- **Form:** Derived nouns from verbs and adjectives: *-ning* (*en*-words, plural *-ar*), *-else* (gender varies: *en händelse*, *ett fängelse*), *-het* (*en*-words, plural *-er*), and *-ande* or *-ende* in two types: neuter abstract and event nouns are *ett*-words with an *-n* plural (*ett meddelande*, *meddelanden*; *ett påstående*, *påståenden*), while common-gender person nouns are zero-plural (*en studerande*, *studerande*; *en sökande*) [I]. Loans in *-tion* are *en*-words with stress on the suffix [I]. Many verbs also have a bare-stem noun (*ett köp*, *ett besök*) [I].
- **Use:** Nominal style dominates reports, official letters and academic text: actions become nouns with genitives and prepositional phrases [I]. The plain-language rules for authorities advise using verbs instead where possible, so recognising and unpacking nominalisations matters as much as producing them [I].
- **Pitfalls:** Learners guess the gender of *-else* and *-ande* nouns from the English or Romance suffix (all six languages), and choose the wrong suffix for a stem (*-ning* vs *-ande* vs *-else*) [I]. fr and es speakers transfer *-tion* nouns where Swedish prefers a *-ning* noun or a verb [I].
- **Teach and prove:** Choose-the-suffix items with the gender; a typed plural item for each *-ande* type (*meddelanden* vs *studerande*); transform verb-to-noun and noun-to-verb in short written tasks. One productive use is a correctly formed derived noun with the right gender and plural in a written answer.
- **Sources:** SAG, volume 2 (word formation) [I]; Språklag (2009:600) §11 on plain official language, https://www.riksdagen.se/sv/dokument-och-lagar/dokument/svensk-forfattningssamling/spraklag-2009600_sfs-2009-600/ [V, read 2026-12-09].

### `verb-first-conditionals`
- **Form:** A condition without *om*, with the finite verb first and the subject after it (verb + subject + rest), followed by the main clause, which often opens with *så* or has the verb straight after the condition [I]. The common openers are *har*, *är*, *kan*, *vill*, *skulle* (for a remote possibility) and *hade* (for an unreal past, see `unreal-past-conditionals`) [I].
- **Use:** Frequent in instructions and notices and in conversation, especially with *skulle* for "should it happen that" and *hade* for counterfactuals [I]. It has the same meaning as an *om*-clause and a slightly more compact feel [I].
- **Pitfalls:** All learners read the verb-first clause as a yes/no question, since the order is the same [I]. en speakers know only the formal inversion of "had I known" and do not expect it with the present; es, pt-BR, fr and hi have no verb-first condition at all [I].
- **Teach and prove:** Listening and reading items that ask whether a verb-first clause is a question or a condition; transform an *om*-clause into the verb-first form. One productive use is a correct verb-first condition with a correctly ordered main clause.
- **Sources:** SAG, volume 4 (conditional clauses) [I]; HH, chapter on conditional clauses [I].

### `unreal-past-conditionals`
- **Form:** *om* + *hade* + supine in the condition, and *hade* + supine or *skulle ha* + supine in the main clause; in speech *hade* is common in both clauses [I]. The verb-first variant opens with *hade* [I]. *skulle ha* is often reduced in speech (said roughly as *skulle* a) [I].
- **Use:** Counterfactual past conditions: regrets, reproaches and speculation about what did not happen [I]. Both main-clause variants are standard; *skulle ha* is felt as slightly more explicit [I].
- **Pitfalls:** fr and es speakers put a conditional (*skulle ha*) in the *om*-clause because their languages mark it differently, or a simple past instead of *hade*; pt-BR speakers transfer the subjunctive pattern [I]. en speakers write *om* ... *skulle ha* in both clauses from "would have" [I]. zh-Hans and hi speakers mark counterfactuals mainly by context and omit *hade* [I].
- **Teach and prove:** Typed fill-blank of *hade* and *skulle ha* in a two-clause frame; transform a real condition into an unreal past one; Say-it of a regret in a scene. One productive use is a correct *om* + *hade* + supine condition with either main-clause form.
- **Sources:** SAG, volume 4 (conditional clauses, tense) [I]; HH, chapter on the conditional [I].

### `subjunctive-remnants`
- **Form:** *vore*, the past subjunctive of *vara*, is still produced, chiefly after *om* and in wishes (*om jag vore*, *det vore*) [I]. Present subjunctive forms survive in fixed formulas: *leve*, *ske*, *vare*, *bevare*, give [I]. Other past subjunctives (*finge*, *ginge*) are literary [I].
- **Use:** *vore* marks a hypothetical in careful speech and writing, where *var* is the everyday alternative with the same meaning [I]. The fixed forms appear in toasts, hymns, ceremonies and set phrases and are not productive [I].
- **Pitfalls:** es, pt-BR and fr speakers expect a full subjunctive and try to build one for other verbs [I]. en speakers equate *vore* with "were" and overuse it in casual speech, where it sounds formal [I]. zh-Hans and hi speakers have no category to anchor it to and miss it in reading [I].
- **Teach and prove:** *vore*: choose-the-form between *var* and *vore* by register, and one Say-it or written hypothetical using *vore*. The fixed forms: recognition only (reading and listening items that ask for the meaning). One productive use is *vore* in a hypothetical *om*-clause or main clause.
- **Sources:** SAG, volume 2 (verb inflection, mood) [I]; recognition policy in the map's spoken-forms decision [V-doc: docs/curriculum/sv.md].

### `concessive-clauses`
- **Form:** Subordinators *även om* (even if, even though), *trots att* (although; *trots* alone takes a noun), fast (although, informal), and *hur* + adjective or adverb + *än* (however) [I]. The adverb *ändå* (still, nevertheless) in the main clause, causing inversion when it comes first [I]. Subordinate clauses keep subordinate order with *inte* before the finite verb; with fast, main-clause order is frequent in speech [I].
- **Use:** Conceding a fact while asserting something against it; *även om* also covers hypothetical concession [I]. fast is spoken and informal, *trots att* and *även om* neutral, *hur* ... *än* more formal [I].
- **Pitfalls:** en speakers use *trots att* and *trots* interchangeably and write *trots* + clause [I]. es, pt-BR and fr speakers look for a subjunctive after the concessive and misplace *inte* after the verb in the clause [I]. hi and zh-Hans speakers use a pair (although ... but) and add men after the clause, which Swedish does not need [I].
- **Teach and prove:** Choose-the-connector items with a register cue; typed fill-blank checking subordinate order; transform two clauses with men into a concessive clause. One productive use is a concessive clause with the right connector and order.
- **Sources:** SAG, volume 4 (adverbial clauses, concession) [I]; HH, chapter on subordinate clauses [I].

### `ju-desto`
- **Form:** *ju* + comparative opens a subordinate clause (subordinate order), then *desto* + comparative opens the main clause with the finite verb straight after it (inversion) [I]. In speech the second half often repeats *ju* instead of *desto*; the idiom *ju förr desto bättre* is a fixed form [I].
- **Use:** Proportional comparison (the more ..., the more ...) [I]. *desto* is standard in writing; *ju* ... *ju* is colloquial [I].
- **Pitfalls:** en speakers translate "the" twice and get the order wrong in the second clause; fr and es speakers use plus ... plus or *cuanto* más ... más word for word [I]. All learners forget the inversion after *desto* [I].
- **Teach and prove:** Typed fill-blank of *ju* and *desto* with the comparative; a word-order check on the *desto* clause. One productive use is a complete *ju* ... *desto* sentence with the inversion.
- **Sources:** SAG, volume 4 (comparative clauses) [I]; HH, chapter on comparison [I].

### `particle-vs-prefixed-verbs`
- **Form:** Many particle verbs have a prefixed counterpart: *stryka under* / *understryka*, *gå igenom* / *genomgå*, *se över* / *överse*, *ta upp* / *uppta* [I]. Participles and many derived nouns of particle verbs put the particle in front: *bjuda* in gives *inbjuden*, *stänga av* gives *avstängd*, *slå på* gives *påslagen* [I].
- **Use:** The particle verb is usually spoken, concrete or literal; the prefixed verb written, abstract or figurative, and sometimes a different meaning (*se över* = review, *överse med* = excuse) [I]. The prefixed participle is the normal attributive and predicative form even in speech [I].
- **Pitfalls:** Learners form the participle with the particle after it (all six languages), and assume a prefixed verb means the same as the particle verb [I]. en speakers trust the phrasal-verb parallel and miss the meaning split [I].
- **Teach and prove:** Choose between the particle and the prefixed verb by register and meaning; transform a particle verb into its participle. One productive use is a correctly formed participle from a particle verb, or the right member of a pair in context.
- **Sources:** SAG, volume 2 (word formation, particle verbs) [I]; HH, chapter on particle verbs [I].

### `extraposition-and-det`
- **Form:** *det* as a formal subject pointing forward to an *att*-clause or an infinitive phrase (*det är viktigt att* ...) [I]. *det* as a formal subject with a postponed indefinite logical subject after intransitive verbs of existence, position and arrival (*det sitter*, *det kom*, *det står*) [I]. The postponed subject must be indefinite [I].
- **Use:** It keeps a heavy or new subject out of first position and is the normal way to introduce new referents [I]. In first position *det* is the subject, so in inversion it follows the verb (*är det*) [I].
- **Pitfalls:** es, pt-BR and hi speakers leave out the formal subject (pro-drop or no dummy); zh-Hans speakers leave it out because Mandarin has no dummy subject [I]. en speakers use *det* only with *är* and *finns* and put a definite noun after the verb, which is ungrammatical [I]. fr speakers handle il y a and il est but over-use *det finns* for posture verbs [I].
- **Teach and prove:** Transform a sentence with a heavy subject into the *det* form; choose between *det finns* and a posture verb with *det*; typed fill-blank of *det*. One productive use is a correct *det*-extraposition or presentational *det* with an indefinite subject.
- **Sources:** SAG, volume 4 (formal subject, presentational sentences) [I]; HH, chapter on word order [I].

### `left-dislocation-and-resumptive`
- **Form:** A phrase is put before the clause and picked up by a pronoun in first position (noun phrase, then *den*, *det*, *han* or *hon*, then the verb) [I]. Right dislocation adds the full phrase after the clause, repeating a pronoun inside it [I]. The resumptive pronoun fills the first position, so V2 holds [I].
- **Use:** Frequent in conversation to announce a topic or clarify a referent; rare in formal writing [I].
- **Pitfalls:** Learners take it as an error, or break V2 by putting the verb third after the dislocated phrase (all six languages) [I]. fr speakers know dislocation and transfer it well (positive), but put the pronoun in the wrong place [I]. zh-Hans speakers transfer topic-comment order without the resumptive pronoun [I].
- **Teach and prove:** Listening items that ask what the pronoun refers to; recognition in clips first, then Say-it in a scene with a topic phrase and resumptive pronoun. One productive use is a dislocated phrase with a resumptive pronoun and V2 preserved.
- **Sources:** SAG, volume 4 (dislocation) [I]; map placement note, B2 [V-doc: docs/curriculum/sv.md].

### `reported-speech-advanced`
- **Form:** *ska ha* + supine for what someone is said or alleged to have done, and *ska* + infinitive for what is said to be the case [I]. *lär* + infinitive for "reportedly" or "probably" [I]. The s-forms *sägs* and *uppges* + infinitive, and the reporting verbs of the news: *uppger*, *meddelar*, *hävdar*, *påstår*, *menar*, *enligt* [I].
- **Use:** News and reports distance themselves from unconfirmed claims with these forms [I]. *ska ha* is the standard hearsay form of crime and court reporting [I].
- **Pitfalls:** All learners read *ska ha* as a future or an obligation, and read *lär* as "learn" (*lära*) [I]. en speakers confuse *hävdar* (claims, a stronger verb) with *menar* (means, holds) [I].
- **Teach and prove:** Reading and listening items on news text: who claims what, and how certain it is; transform a direct claim into the *ska ha* form. One productive use is a correct hearsay form (*ska ha* or *sägs*) in a written relay of a news item.
- **Sources:** SAG, volume 4 (modal verbs, evidential use) [I]; HH, chapter on modal verbs [I].

### `complex-verb-chains`
- **Form:** modal finite verb + *ha* + supine (*borde ha*, *måste ha*, *kan ha*, *lär ha*), and with a modal inside the chain: *skulle ha kunnat*, *skulle ha velat*, *hade behövt* [I]. The supines of the modals are *kunnat*, *velat*, *fått*, *behövt*, and *måst* for *måste* [I].
- **Use:** Speculation about the past (*måste ha* for a confident inference, *kan ha* for a possibility), regret and reproach (*borde ha*, *skulle ha kunnat*) [I].
- **Pitfalls:** en speakers put the modal in the infinitive after *ha* (from "should have been able to") or drop *ha*; es, pt-BR and fr speakers render "debería haber" with the wrong modal or tense [I]. All learners misplace *inte*, which goes after the finite modal in a main clause [I].
- **Teach and prove:** Typed fill-blank of the chain; choose-the-meaning items (inference vs regret); Say-it of a regret in a scene. One productive use is a correct three- or four-verb chain with *ha* and the supine.
- **Sources:** SAG, volume 4 (verb chains) [I]; HH, chapter on modal verbs [I].

### `negation-scope`
- **Form:** *inte* after the finite verb negates the clause; *inte* before a phrase negates that phrase, often with *utan* in the correction (*inte* X *utan* Y) [I]. With a perfect or a modal, *ingen* and *inget* cannot stand after the supine or infinitive: Swedish uses *inte* + *någon* instead [I]. In subordinate clauses *inte* precedes the finite verb [I]. Unstressed pronoun objects may move before *inte* with a simple verb (object shift) [I].
- **Use:** Precise control of what is denied; correction with *utan* [I].
- **Pitfalls:** en and fr speakers write the object after the supine with *ingen* [I]; es and pt-BR speakers use double negation (*inte* ... *ingen*) from no ... *nada* [I]. All learners confuse *utan* (but rather, after a negation) with men [I].
- **Teach and prove:** Choose between *ingen* and *inte någon* in perfect and modal frames; transform a clause negation into a phrase negation with *utan*. One productive use is a correct *inte någon* after a perfect or modal, or a correct *inte* ... *utan* contrast.
- **Sources:** SAG, volume 4 (negation, sentence adverbials) [I]; HH, chapter on negation [I].

### `future-perfect`
- **Form:** *kommer att ha* + supine for what will have happened by a point in the future; *ska ha* + supine can also carry this planned meaning in speech, but it is mostly hearsay (see `reported-speech-advanced`), so context decides [I]. In *när*, *innan*, *tills* and *efter att* clauses about the future, the perfect (*har* + supine) is used [I].
- **Use:** Deadlines and projections; the *när*-clause perfect is very frequent in instructions and plans [I].
- **Pitfalls:** en speakers translate "will have" as *vill ha*, which means "want" (a false friend) [I]. fr, es and pt-BR speakers put a future in the *när*-clause (from *quand* + *futur antérieur* or *cuando* + subjunctive) [I]. zh-Hans and hi speakers omit the perfect and rely on a time word [I].
- **Teach and prove:** Typed fill-blank of *kommer att ha* + supine; choose the tense in a *när*-clause about the future. One productive use is a correct future perfect or a correct perfect in a future *när*-clause.
- **Sources:** SAG, volume 4 (tense, future reference) [I]; HH, chapter on the future [I].

### `causative-lata-and-fa`
- **Form:** *låta* + bare infinitive for having something done or allowing it (*låta bygga*, *låta bli*); *få* + object + *att* + infinitive for getting someone to act; *göra* + object + adjective for making someone feel something (*göra glad*, *göra arg*) [I]. *få* + infinitive alone means "be allowed to" or "get to", a different construction [I].
- **Use:** *låta* is also "let"; the reading (cause vs allow) comes from context [I]. *få* ... *att* is the normal "make/get someone to do" [I].
- **Pitfalls:** en speakers say *göra* + person + verb from "make someone do"; fr speakers transfer *faire* + infinitive the same way; es and pt-BR speakers from *hacer* / *fazer* [I]. hi speakers have a morphological causative and look for one; zh-Hans speakers map 让 to *låta* in every sense [I]. Learners add *att* after *låta* [I].
- **Teach and prove:** Choose between *låta*, *få* ... *att* and *göra* + adjective; typed fill-blank checking no *att* after *låta*. One productive use is one correct causative of any of the three types.
- **Sources:** SAG, volume 4 (infinitive constructions) [I]; HH, chapter on verbs with infinitives [I].

### `news-and-media-vocab`
- **Form:** Press and broadcast words: *nyheter*, *rubrik*, ingress, reporter, *källa*, *uppgift*, public service, *tittare*, *lyssnare*, *sändning*, *granska*, *avslöja* [I]. Mostly the 2,000–5,000 band of a frequency list, with the reporting verbs of `reported-speech-advanced` [I].
- **Use:** Following broadcast news, press articles and the media debate [I].
- **Pitfalls:** *uppgift* means both "task" and "piece of information" (all learners); *aktuell* means current, not actual (en, fr, es, pt-BR all have the trap) [I]. Gender of loans (en reporter) must be learnt [I].
- **Teach and prove:** Word cards with gender and plural; listening items from news clips; translate headlines. One productive use is a word used correctly in a relay of a news item.
- **Sources:** CEFR B2 vocabulary can-dos [V-doc: docs/curriculum/can-do.md]; Kelly list for band placement [V-doc: docs/curriculum/sv.md, Vocabulary targets]; forms [I].

### `society-politics-vocab`
- **Form:** *riksdag*, *regering*, *statsminister*, *myndighet*, region, *kommun*, *val*, *parti*, *välfärd*, migration, *asyl*, *skatt* [I]. Mostly the 2,000–5,000 band [I].
- **Use:** Following politics and public debate; Swedish government agencies (*myndigheter*) are separate from ministries (*departement*), a distinction learners need for the news [I].
- **Pitfalls:** region is the newer name of the former *landsting* [I]. en speakers confuse *regering* (the government, the cabinet) with *riksdag* (parliament) [I]. Topics such as migration need neutral wording (see `connotation-and-nuance`) [I].
- **Teach and prove:** Word cards with gender; matching institution to role; reading items from news. One productive use is a correct term in a written summary.
- **Sources:** CEFR B2 [V-doc: docs/curriculum/can-do.md]; map row [V-doc: docs/curriculum/sv.md]; institutional facts [I].

### `business-and-economy-vocab`
- **Form:** *företag*, *bolag*, *arbetsmarknad*, *kollektivavtal*, *fackförbund*, *lön*, *vinst*, *förlust*, *ränta*, inflation, *handel*, export [I]. Mostly the 2,000–5,000 band [I].
- **Use:** The economy in the news and working life; collective agreements and unions are central to Swedish working life [I].
- **Pitfalls:** *fack* (union, also compartment) and *bolag* vs *företag* (*bolag* is the legal company form) [I]. en speakers read *lön* as "loan" (*lån*) [I].
- **Teach and prove:** Word cards; reading items from business news; translate. One productive use is a correct term in a written or spoken answer.
- **Sources:** CEFR B2 [V-doc: docs/curriculum/can-do.md]; forms and facts [I].

### `science-environment-vocab`
- **Form:** *klimat*, *utsläpp*, *energi*, *förnybar*, *återvinning*, *forskning*, *studie*, *forskare*, *miljö*, *hållbar* [I]. Mostly the 2,000–5,000 band; many compounds (*klimatförändring*, *återvinningsstation*) [I].
- **Use:** Climate, energy and research in the news; recycling routines in daily life [I].
- **Pitfalls:** *miljö* means environment and also surroundings; *studie* vs *studier* (study, studies as education) [I]. Long compounds must be split into parts to be read (see `word-building`) [I].
- **Teach and prove:** Word cards; compound-splitting items; listening from science news. One productive use is a correct term in context.
- **Sources:** CEFR B2 [V-doc: docs/curriculum/can-do.md]; forms [I].

### `arts-culture-vocab`
- **Form:** *roman*, *författare*, *föreställning*, *utställning*, *recension*, *regissör*, *skådespelare*, *konstnär*, *formgivning* [I]. Mostly the 2,000–5,000 band [I].
- **Use:** Talking about books, film, music and design, and reading reviews [I].
- **Pitfalls:** *roman* (novel) is transparent for fr (*roman*) and pt-BR (*romance*), not for en or es; *novell* means short story, a trap for en (novel) and es and pt-BR (*novela*) speakers and positive for fr (*nouvelle*) [I]. *föreställning* vs *uppträdande* [I].
- **Teach and prove:** Word cards; reading items from reviews; Say-it of an opinion about a film. One productive use is a correct term in a review-style answer.
- **Sources:** CEFR B2 [V-doc: docs/curriculum/can-do.md]; forms [I].

### `word-building`
- **Form:** Prefixes: *o*- (negation), miss-, be-, *för*-, an-, sam- [I]. Suffixes: *-lig*, *-ig*, *-bar*, *-sam*, *-aktig*, *-lös*, *-fri*, *-skap*, *-dom*, *-eri*, *-are* [I]. Compounds: the last part decides gender and plural; joints with -s-, -e-, -a-, -u- or none, and a final *-a* dropped in the first part (*flicka* gives flick-) [I].
- **Use:** Understanding new words, especially long compounds, and forming transparent ones [I].
- **Pitfalls:** Learners use the wrong joint (all six languages) and write compounds as two words (*särskrivning*), which can change the meaning; en speakers are most prone [I]. es, pt-BR and fr speakers read the compound in reverse order [I].
- **Teach and prove:** Split-the-compound items; choose the joint; form a word from a stem and affix. One productive use is a correctly formed derivation or compound written as one word.
- **Sources:** SAG, volume 2 (word formation) [I]; Språkrådet, *Svenska skrivregler* (compounds) [I].

### `contrastive-focus-accent`
- **Form:** The focal (sentence) accent, a high pitch added on the stressed syllable of the focused word, is moved to the word that is contrasted or corrected [I]. In central Swedish the focal accent combines with the word accent (accent 2 gets its second peak) [I].
- **Use:** Correcting or contrasting a single element (this, not that) without changing word order [I].
- **Pitfalls:** fr speakers mark contrast with a cleft or phrase-final stress; zh-Hans speakers use lexical tone and may flatten the word accent; es and pt-BR speakers stress the last word of the phrase by default [I].
- **Teach and prove:** Listening items: which word is contrasted; Say-it with reference audio. Feedback only, not counted for level-up (owner decision D8).
- **Sources:** RIAD (Riad 2014), chapter on intonation [I]; D8 in docs/curriculum-map.md as cited by the map [V-doc: docs/curriculum/sv.md].

### `pitch-accent-in-inflection`
- **Form:** Monosyllables have accent 1; the definite suffix keeps accent 1, while most syllabic plural endings (*-ar*, *-or*) give accent 2 [I]. Vowel-change plurals in *-er* keep accent 1 (*händer*) [I]. A few pairs differ only in accent, the textbook case being *anden* (accent 1, the duck) vs *anden* (accent 2, the spirit) [I].
- **Use:** Native-like melody in inflected forms; meaning differences in a handful of pairs, nearly always also clear from context [I].
- **Pitfalls:** All learners use one melody for all words; zh-Hans speakers hear the contrast best but may assign a tone per syllable; Finland Swedish has no tonal word accents, so it is not an error there [I].
- **Teach and prove:** Listening discrimination of pairs; Say-it with reference audio. Feedback only, not scored, not counted for level-up (D8).
- **Sources:** RIAD, chapter on word accents [I]; map pronunciation notes [V-doc: docs/curriculum/sv.md].

### `argument-connectors`
- **Form:** Adding: *dessutom*, *vidare*, *även*, *också*; contrasting: *däremot*, *dock*, *emellertid*, men; concluding: *alltså*, *således*, *därmed*, *sammanfattningsvis* [I]. Adverbs first in the clause cause inversion; the conjunctions men, *och*, *för* and *så* do not; *dock* and *emellertid* are most often placed after the finite verb [I].
- **Use:** Signposting in essays, reports and spoken argument; *dock*, *emellertid* and *således* are formal [I].
- **Pitfalls:** en speakers break V2 after a fronted connector (the most persistent error) [I]. All learners confuse *för* (because, conjunction) with *därför* (therefore, adverb with inversion) and with *eftersom* [I].
- **Teach and prove:** Choose the connector by function and register; typed fill-blank with a word-order check. One productive use is a connector with correct word order in an argued text.
- **Sources:** CEFR B2 [V-doc: docs/curriculum/can-do.md]; SAG, volume 4 (adverbials and conjunctions) [I].

### `concession-and-opposition`
- **Form:** *visserligen* ... men for conceding; *däremot* and *i stället* for contrast; *medan* for "whereas"; *å ena sidan* / *å andra sidan*; *tvärtom* [I]. Word order follows `concessive-clauses` and `argument-connectors` [I].
- **Use:** Acknowledging a point and stating the opposing view, a key move in Swedish discussion style [I].
- **Pitfalls:** *medan* means both "while" and "whereas" (all learners use only the time sense) [I]; en speakers use *däremot* for "however" in every position [I].
- **Teach and prove:** Choose the connector; transform two statements into a concessive pair. One productive use is a *visserligen* ... men or *medan* structure with correct order.
- **Sources:** CEFR B2 [V-doc: docs/curriculum/can-do.md]; SAG [I].

### `facilitating-a-discussion`
- **Form:** Open questions (*vad tycker du*, *hur ser du på*), invitations (*vill du*, *någon annan*), building on (*bygga vidare på*, *precis som*) and indirect questions with subordinate order [I].
- **Use:** Running a meeting or group task; Swedish meetings expect everyone to be invited to speak [I].
- **Pitfalls:** Direct-question habits from es, pt-BR and hi can sound pushy; word order in indirect questions is the grammar error to watch (all six) [I].
- **Teach and prove:** Scene target: lead a short discussion with an AI group; choose-the-phrase items. One productive use is an invitation or build-on move in a scene.
- **Sources:** CEFR B2 mediation can-dos [V-doc: docs/curriculum/can-do.md]; cultural norm [I].

### `hedging-and-nuance`
- **Form:** *kanske*, *nog*, *väl*, *lite*, *ganska*, *typ*, *skulle* (*jag skulle säga*), verbs *tror*, *verkar*, *känns* [I]. *inte så* + adjective as a softened negative evaluation [I].
- **Use:** Swedish conversation prefers understated claims; unhedged statements can sound blunt [I].
- **Pitfalls:** es, pt-BR, fr and hi speakers may sound categorical; en speakers over-hedge with literal "I think that" chains. *ganska* can mean "quite" or "rather", and the reading depends on intonation [I].
- **Teach and prove:** Transform a blunt claim into a hedged one; Say-it in a disagreement scene. One productive use is a hedge that fits the situation.
- **Sources:** CEFR B2 [V-doc: docs/curriculum/can-do.md]; pragmatic norm [I].

### `online-collaboration`
- **Form:** The phrases of shared documents and chat threads: *tagga*, *kommentera*, *dela*, *svara i tråden*, *återkoppling*, input (loan) [I].
- **Use:** Group work in chats and documents, clarifying misunderstandings politely [I].
- **Pitfalls:** Anglicisms (input, feedback) are common and accepted, but formal contexts prefer *återkoppling*; tone can read as curt without a softener [I].
- **Teach and prove:** Scene target: reply in a shared thread; choose-the-reply items. One productive use is a reply that links to another's contribution.
- **Sources:** CEFR B2 online can-dos [V-doc: docs/curriculum/can-do.md]; forms [I].

### `polite-disagreement`
- **Form:** Acknowledge first (*det stämmer*, *absolut*, *visst*), then disagree with a hedge (men, *samtidigt*, *jag är inte riktigt säker*), with *skulle* and *kanske* [I].
- **Use:** The consensus-seeking style: disagreement is indirect and the other view is acknowledged first [I].
- **Pitfalls:** es, pt-BR, fr and hi speakers can sound confrontational with direct contradiction; zh-Hans speakers may avoid disagreeing at all [I]. *visst* at the start is a concession, not agreement [I].
- **Teach and prove:** Scene target with an AI partner holding an opposite view; choose the more polite reply. One productive use is an acknowledged and hedged disagreement in a scene.
- **Sources:** CEFR B2 [V-doc: docs/curriculum/can-do.md]; cultural norm [I].

### `reformulating`
- **Form:** *alltså*, *jag menar*, *med andra ord*, *det vill säga* (*dvs*.), *eller snarare* [I].
- **Use:** Clarifying, correcting yourself and checking that the listener follows [I].
- **Pitfalls:** *alltså* is both "that is" and a filler; learners overuse it as a filler (all six) [I].
- **Teach and prove:** Say-it: rephrase a statement in simpler words; choose the reformulation marker. One productive use is a reformulation with a marker in a scene.
- **Sources:** CEFR B2 [V-doc: docs/curriculum/can-do.md]; forms [I].

### `relaying-detailed-arguments`
- **Form:** Reporting verbs (*menar*, *hävdar*, *framhåller*, *påpekar*, *anser*), *enligt* + source, *att*-clauses with tense shift in writing, and the hearsay forms of `reported-speech-advanced` [I].
- **Use:** Passing on the arguments of a complex text in the learner's field, keeping the source's stance clear [I].
- **Pitfalls:** Choosing a reporting verb that changes the stance (*hävdar* suggests doubt); subordinate order in *att*-clauses (all six) [I].
- **Teach and prove:** Mediation task: relay a source's argument in writing; choose the reporting verb. One productive use is a relayed argument with a correct reporting verb and *att*-clause order.
- **Sources:** CEFR B2 mediation [V-doc: docs/curriculum/can-do.md]; SAG [I].

### `structuring-an-argument`
- **Form:** *för det första*, *för det andra*, *slutligen*, *å ena sidan*, *å andra sidan*, *sammanfattningsvis*; *för- och nackdelar* written with the hyphen for the shared part of a compound [I].
- **Use:** Introducing, developing and concluding an argument in writing and speech [I].
- **Pitfalls:** Missing inversion after fronted structuring phrases (all six); writing the coordinated compound without the hyphen [I].
- **Teach and prove:** Write a short argued text with a structure checklist; order-the-paragraphs items. One productive use is a structured paragraph with correct inversion.
- **Sources:** CEFR B2 [V-doc: docs/curriculum/can-do.md]; Språkrådet, *Svenska skrivregler* (hyphen) [I].

### `verb-noun-collocations`
- **Form:** *fatta ett beslut*, *ta ställning*, *göra skillnad*, *ställa en fråga*, *dra en slutsats*, *ta hänsyn till*, *ställa krav*, *ta ansvar*, *hålla ett tal*, *föra protokoll* [I].
- **Use:** Fixed verb choices of everyday and written Swedish; *fatta ett beslut* is formal, *ta ett beslut* common in speech [I].
- **Pitfalls:** en speakers say *göra ett beslut* and *fråga en fråga* (calques of make a decision, ask a question); fr and es speakers use the verb for "take" or "make" by analogy [I].
- **Teach and prove:** Choose-the-verb items; typed fill-blank of the verb. One productive use is a correct collocation in a written or spoken answer.
- **Sources:** CEFR B2 [V-doc: docs/curriculum/can-do.md]; collocations [I].

### `professional-writing-register`
- **Form:** Openings with *Hej* and the name; closings *Med vänliga hälsningar* or *Vänliga hälsningar* (*mvh*); *du* to the reader; *ansökan*, *personligt brev*, CV; plain verbs over nominal chains [I].
- **Use:** Work emails, applications and reports: neutral, brief and plain, following the plain-language ideal [I].
- **Pitfalls:** es, pt-BR, fr and hi speakers use elaborate formulas and *ni*, which read as stiff; zh-Hans speakers may add hierarchical courtesy that is out of place [I].
- **Teach and prove:** Write a work email or a cover letter with a checklist (greeting, *du*, closing, plain style). One productive use is a work email with the expected formulas.
- **Sources:** CEFR B2 [V-doc: docs/curriculum/can-do.md]; Språklag (2009:600) §11 [V, read 2026-12-09, riksdagen.se, see `nominalisation`]; conventions [I].

### `everyday-colloquial-swedish`
- **Form:** Intensifiers *sjukt*, *fett*, *jätte*-, *skit*- (as a prefix: *skitbra*), as- [I]; slang *käka*, *plugga*, *grej*, *snubbe*, *kille*, *tjej* [I]; the reductions of `spoken-reduced-forms`; *ba*, *typ*, *liksom*, *asså* [I].
- **Use:** The colloquial standard of films, series and conversation among peers [I]. *skit*- and as- are vulgar-tinged and avoided in formal settings [I].
- **Pitfalls:** Learners use slang in formal contexts or mix registers (all six); en speakers read *sjukt* literally [I].
- **Teach and prove:** Listening items from clips; choose the register-appropriate word; Say-it in an informal scene. One productive use is a colloquial form used in a fitting informal context.
- **Sources:** KOT (Kotsinas, *Ungdomsspråk*, 1994) [I]; forms [I].

### `gender-neutral-hen`
- **Form:** *hen* (subject), *hen* as the object form with *henom* also in use, *hens* (possessive) [V, read 2026-12-09: https://sv.wikipedia.org/wiki/Hen_(pronomen)].
- **Use:** For a person whose gender is unknown, irrelevant or non-binary; added to SAOL in its 14th edition (April 2015) [V, same page]. Common in official and media texts, used variably in speech, and some readers still react to it [I].
- **Pitfalls:** Learners use *den* or *det* for people; en speakers transfer singular they as *de* [I]. Never present it as a political marker; Okiri accepts *hen* and *han eller hon* alike [I].
- **Teach and prove:** A register task: choose between *hen*, *han eller hon* and a rephrasing for a given text type and audience; reading media and official texts that use *hen*. The forms themselves are met at A1 (`personal-pronouns`). One productive use is a context-appropriate choice in a written task [I].
- **Sources:** Wikipedia, "Hen (pronomen)", https://sv.wikipedia.org/wiki/Hen_(pronomen) [V, read 2026-12-09, a secondary source to be checked against SAOL]; SAOL 14th ed. [I].

## C1

### `nominal-vs-verbal-style`
- **Form:** Nominal style: derived nouns (*-ning*, *-het*, *-ande*), genitives, prepositional chains (*av*, *för*, *vid*) and participle attributes [I]. Verbal style: finite verbs, active voice and short clauses [I].
- **Use:** Reports and official texts lean nominal; plain-language guidance and speech prefer verbal [I]. A C1 learner unpacks a dense noun phrase into clauses and the reverse [I].
- **Pitfalls:** fr and es speakers carry nominal style from their academic writing into Swedish where verbal style is expected; zh-Hans speakers struggle with long prepositional chains [I].
- **Teach and prove:** Rewrite tasks (nominal to verbal and back) checked by the *grader*; reading items. One productive use is a correct rewrite of a nominal phrase into a clause.
- **Sources:** SAG, volume 3 (noun phrases) [I]; Språklag (2009:600) §11 [V, read 2026-12-09, riksdagen.se].

### `topic-drop-and-ellipsis`
- **Form:** The first-position element (a pronoun such as *jag* or *det*, or an object *det*) can be dropped, so the clause starts with the finite verb [I]. Only the first position can be emptied [I]. Answers and messages also drop the verb or the subject with clear context [I].
- **Use:** Casual speech, chat and diaries; inappropriate in formal writing [I].
- **Pitfalls:** es and pt-BR speakers, who drop subjects freely, drop them in other positions, which Swedish does not allow; en and fr speakers miss that a verb-first clause can be a statement [I].
- **Teach and prove:** Listening items (is this a question or a statement with a dropped pronoun); informal message tasks. One productive use is a correct topic drop in an informal message.
- **Sources:** SAG, volume 4 (ellipsis) [I].

### `spoken-syntax-features`
- **Form:** Main-clause order (*inte* after the verb) after *att* and *eftersom* in casual speech; *så* as a link after a fronted clause; *som* in indirect questions (*vem som*); *ba* as a quotative; repeated subject pronouns [I].
- **Use:** Fast conversation; recognised by all learners, produced in informal speech, not in writing [I].
- **Pitfalls:** Learners who notice main-clause order after *att* in speech conclude that subordinate order is optional in writing (all six) [I].
- **Teach and prove:** Listening items with clips; contrast spoken and written versions. Productive use: a spoken-style pattern used in an informal Say-it, with written answers still graded on standard order.
- **Sources:** SAG, volume 4 [I]; KOT [I].

### `formal-written-syntax`
- **Form:** *samt* (and, formal), *varvid*, *varigenom*, *vilket* (referring to a whole clause), *ha*-deletion, s-passive chains and nominal phrases; formulas such as *med anledning av*, *i enlighet med*, *beträffande* [I].
- **Use:** Official, legal and administrative texts [I].
- **Pitfalls:** Learners lose the referent of *vilket* and *varvid*; es, pt-BR and fr speakers produce over-long sentences that break plain-language norms [I].
- **Teach and prove:** Reading comprehension of official texts; paraphrase items. Productive use: one correct formal linker (*samt*, *vilket*) in a formal written task.
- **Sources:** SAG, volume 4 [I].

### `information-structure`
- **Form:** Given before new; the first position for the link to the previous sentence; *det*-extraposition and presentational *det* for new subjects; clefts (*det är* ... *som*); passives to keep the topic; object shift of unstressed pronouns before *inte* [I].
- **Use:** Cohesive, natural-sounding texts and speech [I].
- **Pitfalls:** en speakers always start with the subject; zh-Hans speakers topicalise without V2; fr speakers overuse clefts [I].
- **Teach and prove:** Choose the best next sentence for a text; reorder items. One productive use is a fronted linking element with V2 in a written text.
- **Sources:** SAG, volume 4 (information structure) [I].

### `academic-lexicon`
- **Form:** *avhandling*, *uppsats*, *hypotes*, *metod*, *undersökning*, *studie*, *analysera*, *påvisa*, *belysa*, *utgå från*; *-era* verbs and *-tion* nouns with their stress on the suffix [I]. The 5,000–8,000 band and beyond [I].
- **Use:** Essays, reports and lectures [I].
- **Pitfalls:** Romance speakers overuse Latinate words where Swedish prefers a native one (*undersöka* for *analysera*) [I].
- **Teach and prove:** Word cards; synonym choice by register; reading. One productive use is a correct academic term in an essay task.
- **Sources:** CEFR C1 [V-doc: docs/curriculum/can-do.md]; forms [I].

### `proverbs-and-references`
- **Form:** Proverbs, labelled by key word (*lagom*; *ko på isen*) and references to Astrid Lindgren characters, Evert Taube songs, *Allsång på* Skansen, Donald Duck on Christmas Eve TV [I]. Proverbs are quoted only from a cited collection in lessons [I].
- **Use:** Recognising allusions natives make in speech and the media [I].
- **Pitfalls:** Learners translate proverbs from their own language word for word (all six) [I].
- **Teach and prove:** Recognition items (what does this allusion mean); explain-the-reference tasks. One productive use is explaining a reference correctly.
- **Sources:** CEFR C1 [V-doc: docs/curriculum/can-do.md]; references [I].

### `synonym-precision`
- **Form:** Near-synonym sets: *tycka* / *tro* / *anse* / *mena*; *ändra* / *förändra*; *börja* / *påbörja* / *inleda*; *sluta* / *avsluta* / *upphöra*; *få* / *erhålla* [I].
- **Use:** Choosing by meaning, register and collocation [I].
- **Pitfalls:** All learners use one member for all; en speakers mix *ändra* (alter) and *förändra* (transform) [I].
- **Teach and prove:** Choose-the-word items with context; typed fill-blank. One productive use is the right member of a set in context.
- **Sources:** CEFR C1 [V-doc: docs/curriculum/can-do.md]; SAOL for forms [I].

### `colloquial-lexicon`
- **Form:** General slang (*snubbe*, *käk*, nice, random, cringe) and words from multiethnolectal Swedish in general use: *jalla*, *len*, *keff*, *guss*, *para*, *wallah* [I].
- **Use:** Understanding series and youth speech; producing only the general ones in informal contexts [I].
- **Pitfalls:** Learners use dated or group-marked slang out of place (all six) [I].
- **Teach and prove:** Listening items; register sorting. Production only for general slang in informal scenes; group-marked words are recognition only. One productive use is a general slang word used in an informal scene where it fits [I].
- **Sources:** KOT [I]; forms [I].

### `expressive-intonation`
- **Form:** Pitch range, focal accent placement and final melody for surprise, irony, impatience and emphasis [I].
- **Use:** Conveying attitude in speech [I].
- **Pitfalls:** zh-Hans speakers keep a narrow range on the word accents; es and pt-BR speakers transfer a wider Romance range that can sound exaggerated [I].
- **Teach and prove:** Listening items (which attitude); Say-it with reference audio. Feedback only, not counted for level-up (D8).
- **Sources:** RIAD, chapter on intonation [I].

### `regional-standard-pronunciation`
- **Form:** Southern Swedish: uvular r, diphthongised long vowels; Finland Swedish: no tonal word accents, no retroflex fusion, a different *sj*-sound; Gotland: distinct diphthongs [V Wikipedia Swedish phonology, en.wikipedia.org, read 2026-12-09]; Gothenburg and Norrland features [I].
- **Use:** Following these varieties at natural speed; all are accepted in grading [I].
- **Pitfalls:** Learners assume their own uvular or front r is wrong; fr speakers benefit from the uvular r (positive) [I].
- **Teach and prove:** Listening items tagged by variety; identification items. Recognition only; not counted for level-up (D8).
- **Sources:** RIAD [I]; variety policy [V-doc: docs/curriculum/sv.md].

### `modal-particle-nuance`
- **Form:** *ju* (shared knowledge), *väl* (seeking agreement, assumption), *nog* (unstressed: probably; stressed: certainly, concessive), *då* (softener or impatience), and combinations (*ju ändå*, *väl ändå*, *nog ändå*) [I].
- **Use:** Fine attitudes in conversation [I].
- **Pitfalls:** All learners overuse *ju* and misread stressed *nog*; en speakers equate *väl* with "well" [I].
- **Teach and prove:** Listening items (what is the attitude); choose-the-particle items. One productive use is a particle that fits the attitude in a scene.
- **Sources:** SAG, volume 4 (modal adverbials) [I].

### `debate-and-persuasion`
- **Form:** Argument connectors, concessions, rhetorical questions and anticipation of objections (*man kan invända att*, *visserligen*) [I].
- **Use:** Arguing a case at length [I].
- **Pitfalls:** Overly direct style for Swedish norms (es, pt-BR, fr, hi); V2 errors under pressure (all six) [I].
- **Teach and prove:** Scene target: a debate with an AI opponent. One productive use is an argument that anticipates an objection.
- **Sources:** CEFR C1 [V-doc: docs/curriculum/can-do.md]; style norm [I].

### `explaining-cultural-references`
- **Form:** Concepts: *lagom*, *allemansrätten*, *fika*, Melodifestivalen, *midsommar*, Lucia, *mellandagarna* [I].
- **Use:** Explaining them to outsiders without caricature [I].
- **Pitfalls:** Stereotyping; *jantelagen* used as a put-down (see the readiness brief) [V-doc: docs/languages/sv.md §6].
- **Teach and prove:** Mediation task: explain a reference to a friend. One productive use is a correct, non-stereotyped explanation.
- **Sources:** CEFR C1 [V-doc: docs/curriculum/can-do.md]; sensitivity notes [V-doc: docs/languages/sv.md §6].

### `idiomatic-fluency`
- **Form:** Idioms, particle verbs, fixed expressions and discourse particles used without searching [I].
- **Use:** Natural conversation [I].
- **Pitfalls:** Calques from the native language (all six) [I].
- **Teach and prove:** Scene targets scored for natural phrasing; choose-the-idiom items. One productive use is an idiom used correctly in a scene.
- **Sources:** CEFR C1 [V-doc: docs/curriculum/can-do.md].

### `irony-and-understatement`
- **Form:** Understatement (*inte helt fel*, *inte så dumt* as praise), ironic *toppen* or *snyggt* with flat intonation [I].
- **Use:** Dry humour of Swedish conversation [I].
- **Pitfalls:** Learners take understatement literally (all six, especially hi and es) [I].
- **Teach and prove:** Listening items (literal or ironic); Say-it. One productive use is an understatement used appropriately.
- **Sources:** CEFR C1 [V-doc: docs/curriculum/can-do.md]; pragmatic norm [I].

### `steering-a-discussion`
- **Form:** Open questions, summaries (*om jag sammanfattar*), redirections (*för att återgå till*) [I].
- **Use:** Guiding a group towards a decision [I].
- **Pitfalls:** Too directive for Swedish norms (es, pt-BR, hi) [I].
- **Teach and prove:** Scene target: chair a meeting. One productive use is a summary or redirection in a scene.
- **Sources:** CEFR C1 [V-doc: docs/curriculum/can-do.md].

### `storytelling-and-anecdote`
- **Form:** Historic present, *ba* as a quotative, *och så*, *helt plötsligt*, and listener checks (*fattar du*) [I].
- **Use:** Vivid anecdotes [I].
- **Pitfalls:** Tense switching that confuses; V2 after time adverbials (all six) [I].
- **Teach and prove:** Say-it of an anecdote with a checklist. One productive use is a told anecdote with correct V2.
- **Sources:** CEFR C1 [V-doc: docs/curriculum/can-do.md]; forms [I].

### `synthesis-of-sources`
- **Form:** *enligt*, *menar*, *hävdar*, *i likhet med*, *till skillnad från*, *medan* [I].
- **Use:** Combining several sources into one account with attribution [I].
- **Pitfalls:** Losing attribution; reporting-verb stance errors (all six) [I].
- **Teach and prove:** Writing task from two or three short texts. One productive use is a synthesis with correct attribution.
- **Sources:** CEFR C1 [V-doc: docs/curriculum/can-do.md].

### `wordplay-and-humour`
- **Form:** Compound-based puns and split-compound jokes (*rökfritt* vs *rök fritt*, *sjuksköterska* vs *sjuk sköterska* as the well-known *särskrivning* cases) [I].
- **Use:** Understanding jokes, comedy and ads [I].
- **Pitfalls:** Missing the compound split (all six) [I].
- **Teach and prove:** Recognition items (explain the joke). One productive use is explaining a pun correctly.
- **Sources:** CEFR C1 [V-doc: docs/curriculum/can-do.md]; examples [I].

### `written-cohesion`
- **Form:** *denna*, *detta*, *dessa*; *den senare*, *förstnämnda*, *sistnämnda*; *därmed*, *härav*; linking first positions [I].
- **Use:** Long coherent texts [I].
- **Pitfalls:** *denna* is followed by an indefinite noun in standard writing; learners add the definite suffix (all six) [I].
- **Teach and prove:** Writing task with cohesion checks; fill-blank of reference words. One productive use is a correct *denna* + noun reference.
- **Sources:** CEFR C1 [V-doc: docs/curriculum/can-do.md]; SAG [I].

### `register-switching`
- **Form:** Formal, neutral and informal choices in pronouns (*dom* vs *de*), vocabulary and particles [I].
- **Use:** Adapting smoothly to situation changes [I].
- **Pitfalls:** Over-formality from textbook Swedish (all six) [I].
- **Teach and prove:** Scene targets that shift context; transform items. One productive use is a correct register switch.
- **Sources:** CEFR C1 [V-doc: docs/curriculum/can-do.md].

### `online-tone-and-register`
- **Form:** Platform norms: lower case, emoji, *mvh*, *tjena*, *Hej*! [I].
- **Use:** Adapting tone to platform and audience [I].
- **Pitfalls:** Curt messages without softeners; over-formality on social media (all six) [I].
- **Teach and prove:** Write posts for different platforms. One productive use is a post in the fitting tone.
- **Sources:** CEFR C1 [V-doc: docs/curriculum/can-do.md].

### `strong-language-awareness`
- **Form:** Swearing based mainly on the devil and hell (fan, *jävla*, *helvete*, *satan*) and on bodily words (*skit*) [I]. Swedish has few illness-based curses (*pest* as a mild insult) [I]; the map description no longer mentions them (corrected on review).
- **Use:** Recognising strength and social impact [I].
- **Pitfalls:** Learners underestimate *jävla* and use it casually (all six) [I].
- **Teach and prove:** Recognition only: strength-ranking items.
- **Sources:** CEFR C1 [V-doc: docs/curriculum/can-do.md]; forms [I].

### `literary-and-journalistic-register`
- **Form:** Past-tense narration, *sade* in writing, the dialogue dash in fiction, journalistic ingress and attribution after the quote (*säger hon*) [I].
- **Use:** Reading literature and quality journalism [I].
- **Pitfalls:** Missing the dialogue dash convention (en, es, fr use other marks) [I].
- **Teach and prove:** Reading items. Productive use: a short news-style text with correct attribution.
- **Sources:** CEFR C1 [V-doc: docs/curriculum/can-do.md]; conventions [I].

### `multiethnolect-recognition`
- **Form:** Lexis drawn from many languages (*jalla*, *len*, *keff*, *wallah*, *para*), a staccato, more syllable-timed rhythm with a reduced accent 2 contrast, and a fronted adverbial followed by the subject without inversion [I].
- **Use:** Recognising a way of speaking of multilingual urban areas, used for identity and solidarity among peers, with its own social meaning; often called *förortssvenska* [I].
- **Pitfalls:** Treating it as broken Swedish; imitating it for comedy (all six) [V-doc: docs/languages/sv.md §6].
- **Teach and prove:** Recognition only: listening items tagged by variety.
- **Sources:** KOT [I]; sensitivity notes [V-doc: docs/languages/sv.md §6].

### `official-swedish-and-klarsprak`
- **Form:** The vocabulary of decisions and letters: *beslut*, *ansökan*, *handläggare*, *ärende*, *överklaga*, *intyg*, *deklaration*, *delgivning* [I]. *Språklag* (2009:600) §11 requires that the language of public activity be "vårdat, enkelt och begripligt" [V, read 2026-12-09, riksdagen.se]; authorities address the reader with *du* [I].
- **Use:** Reading letters, contracts and decisions, finding what is decided, by when and how to appeal, and explaining it to someone else in plain words [I].
- **Pitfalls:** Learners miss the appeal section and its deadline, and read *ärende* as "errand" (all six) [I]. Nominal chains and *ha*-deletion hide who does what (see `nominal-vs-verbal-style`) [I].
- **Teach and prove:** Reading and mediation tasks. One productive use is a plain-language explanation.
- **Sources:** Språklag §11, riksdagen.se [V, read 2026-12-09].

## C2

### `literary-and-archaic-forms`
- **Form:** Plural verb forms of written Swedish before the mid-20th century (*äro*, *voro*, *hava*, *gingo*, *kunna* and *vilja* as plurals) [I]. Subjunctives beyond *vore* (*finge*, *ginge*; *leve*, *vare*, *ske* in formulas) and dative or genitive case remnants in fixed phrases (*sinom*, *stundom*, *fots*, *sjöss*) [I].
- **Use:** Met in older literature, hymns, Bible translations, legal formulas and fixed phrases; never produced in modern prose except for effect [I].
- **Pitfalls:** Learners read plural forms such as *kunna* and *vilja* as infinitives, and take the case remnants for typos (all six languages) [I]. es, pt-BR and fr speakers over-interpret the subjunctives through their own living mood systems [I].
- **Teach and prove:** Recognition only: reading items.
- **Sources:** SAG, volume 2 [I]; recognition policy [V-doc: docs/curriculum/sv.md].

### `stylistic-word-order`
- **Form:** Fronting of a predicative, an object or a whole verb phrase; when a bare verb is fronted, *gör* fills the finite position (fronted verb, then *gör*, then the subject) [I]. Heavy phrases moved to the end of the clause; adverbials placed for rhythm in the middle field [I].
- **Use:** Emphasis, contrast and rhythm in essays, speeches and literary prose, keeping information structure clear across long sentences [I].
- **Pitfalls:** Learners overuse marked orders so that every sentence sounds emphatic (all six languages); en speakers fronting a verb forget the *gör* support [I].
- **Teach and prove:** Rewrite tasks. One productive use is a correctly marked order.
- **Sources:** SAG, volume 4 [I].

### `orthography-and-norm-variants`
- **Form:** Variant spellings listed side by side in SAOL; the spoken spellings *dom*, *mej*, *dej*, *nåt*, *sen* and their status in writing; compounds written apart (*särskrivning*) as the best-known norm error [I]. Spellings from before the 1906 reform in older texts (hv- for v-, f or fv for v, *-dt* for *-tt*) [I].
- **Use:** Choosing the variant the text type expects (standard forms in formal writing, spoken spellings only where informality is intended) and reading older texts without stumbling [I].
- **Pitfalls:** Split compounds, most frequent with en speakers, as English writes compounds apart [I]. Learners treat every spoken spelling as wrong or, the reverse, use them in formal texts (all six) [I].
- **Teach and prove:** Error-spotting items. One productive use is a correct norm choice.
- **Sources:** SAOL [I]; Svenska skrivregler [I].

### `connotation-and-nuance`
- **Form:** Loaded words: *zigenare* (now rom), *lapp* (now same), *handikappad* vs *funktionsnedsättning* [I].
- **Use:** Choosing respectful terms [I].
- **Pitfalls:** Using dated terms from old texts (all six) [I].
- **Teach and prove:** Choose-the-term items. One productive use is a respectful term.
- **Sources:** CEFR C2 [V-doc: docs/curriculum/can-do.md]; terms [I].

### `rare-and-literary-lexicon`
- **Form:** *förvisso*, *icke*, *ty*, *ej*, *såsom*, *ehuru*, *emedan*, *blott*, *huru* [I].
- **Use:** Reading literature and essays [I].
- **Pitfalls:** *emedan* means because, not while (all six) [I].
- **Teach and prove:** Recognition items. Productive use: *ej* in formal writing.
- **Sources:** CEFR C2 [V-doc: docs/curriculum/can-do.md].

### `prosody-for-precision`
- **Form:** Control of word accents, focal accent and phrasing [I].
- **Use:** Fine meaning distinctions [I].
- **Pitfalls:** Flat accent 2 (all six) [I].
- **Teach and prove:** Feedback only (D8).
- **Sources:** RIAD [I].

### `regional-accents`
- **Form:** *Skånska*, *göteborgska*, *norrländska*, *gotländska*, *dalmål*, Finland Swedish [I].
- **Use:** Following dialect-coloured speech [I].
- **Pitfalls:** Marking variants wrong [I].
- **Teach and prove:** Recognition only; listening items (D8).
- **Sources:** Variety policy [V-doc: docs/curriculum/sv.md].

### `allusion-and-wordplay`
- **Form:** Allusions to songs, films and literature; compound wordplay [I].
- **Use:** Understanding and making them [I].
- **Pitfalls:** Missing cultural references (all six) [I].
- **Teach and prove:** Explain-the-allusion items. One productive use is a fitting allusion.
- **Sources:** CEFR C2 [V-doc: docs/curriculum/can-do.md].

### `building-consensus`
- **Form:** *förankra*, *landa i*, *gemensam linje* [I].
- **Use:** Swedish meeting culture expects anchoring decisions [I].
- **Pitfalls:** Pushing decisions too fast (es, pt-BR, hi) [I].
- **Teach and prove:** Scene target. One productive use is a consensus summary.
- **Sources:** CEFR C2 [V-doc: docs/curriculum/can-do.md]; norm [I].

### `explaining-how-a-text-works`
- **Form:** Terms for slant, framing, irony and understatement [I].
- **Use:** Explaining a text's strategy [I].
- **Pitfalls:** Missing understatement (all six) [I].
- **Teach and prove:** Mediation task. One productive use is a correct analysis.
- **Sources:** CEFR C2 [V-doc: docs/curriculum/can-do.md].

### `fine-modification`
- **Form:** Degree words (*ganska*, *rätt*, *någorlunda*, *synnerligen*), particles [I].
- **Use:** Finer shades of meaning [I].
- **Pitfalls:** *rätt* as "quite" misread as "right" (all six) [I].
- **Teach and prove:** Choose-the-modifier items. One productive use is a correct modifier.
- **Sources:** CEFR C2 [V-doc: docs/curriculum/can-do.md].

### `genre-conventions`
- **Form:** Report, review, essay and letter structure [I].
- **Use:** Writing to genre norms [I].
- **Pitfalls:** Transferring native genre norms (all six) [I].
- **Teach and prove:** Writing tasks with a genre checklist. One productive use is a text that meets the checklist.
- **Sources:** CEFR C2 [V-doc: docs/curriculum/can-do.md].

### `managing-online-friction`
- **Form:** De-escalating phrases, hedges, apologies (*förlåt*, *ursäkta*) [I].
- **Use:** Defusing online conflict [I].
- **Pitfalls:** Sarcasm misread in text (all six) [I].
- **Teach and prove:** Scene target in a thread. One productive use is a *de*-escalating reply.
- **Sources:** CEFR C2 [V-doc: docs/curriculum/can-do.md].

### `self-repair-and-restructuring`
- **Form:** *eller*, *alltså*, *jag menar*, rather restructured clauses [I].
- **Use:** Smooth repair [I].
- **Pitfalls:** Visible searching (all six) [I].
- **Teach and prove:** Say-it tasks scored for fluency. One productive use is a smooth repair.
- **Sources:** CEFR C2 [V-doc: docs/curriculum/can-do.md].

### `social-meaning-of-variation`
- **Form:** Regional, social, generational and multiethnolectal variation; Finland Swedish as an official standard [I].
- **Use:** Understanding what variation signals [I].
- **Pitfalls:** Ranking varieties (all six) [I].
- **Teach and prove:** Recognition and discussion items. One productive use is an accurate explanation.
- **Sources:** KOT [I]; variety policy [V-doc: docs/curriculum/sv.md].

### `institutional-and-diplomatic-register`
- **Form:** Herr *talman*, *statsråd*, *departement*, *remiss*, *betänkande*, proposition, SOU [I].
- **Use:** Institutional and formal public speech [I].
- **Pitfalls:** Confusing proposition (bill) with a proposal (*förslag*) (en, fr, es, pt-BR) [I].
- **Teach and prove:** Reading items; formal speech task. One productive use is a correct institutional term.
- **Sources:** CEFR C2 [V-doc: docs/curriculum/can-do.md]; terms [I].

### `cross-cultural-mediation`
- **Form:** Norms of directness, consensus, punctuality, personal space; *du* as default [I].
- **Use:** Mediating between Swedish and other norms [I].
- **Pitfalls:** Stereotyping (all six) [V-doc: docs/languages/sv.md §6].
- **Teach and prove:** Mediation scene. One productive use is a fair explanation.
- **Sources:** CEFR C2 [V-doc: docs/curriculum/can-do.md]; sensitivity notes [V-doc: docs/languages/sv.md §6].
