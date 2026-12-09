# Norwegian Bokmål (nb): grammar and usage notes

```gate
language: nb
concepts: 224
written_by: workflow notes agents, 2026-12-09
```

This file holds one grammar and usage entry per concept of the Norwegian Bokmål map
(`docs/curriculum/nb.md`), in map order and grouped by level, in the format of
`docs/languages/STANDARD.md` §2.2: Form, Use, Pitfalls (with the native languages en, es, zh-Hans,
hi, pt-BR and fr in mind), Teach and prove, and Sources. It was written by AI notes agents on
9 December 2026. "NRG" is Faarlund, Lie & Vannebo, *Norsk referansegrammatikk* (1997), cited from
the writers' knowledge ([I]) because it was not read today; Bokmålsordboka entries are [V] only where
an entry names the ord.uib.no article it was checked against. For the B2–C2 entries the writers read
Store norske leksikon, "riksmål" (https://snl.no/riksmål), *Lov om språk (språklova)*,
LOV-2021-05-21-42 (https://lovdata.no/dokument/NL/lov/2021-05-21-42, § 1, § 4, § 9, § 13) and
Språkrådet's klarspråk page (https://sprakradet.no/klarsprak/, title and topics only) on
9 December 2026 [V]; every other grammatical form in those levels is [I] unless marked. The map and
the readiness brief (`docs/languages/nb.md`) are cited as [V-doc]. Every factual claim carries an
evidence tag: [V] verified today with the source named, [V-doc] taken from an Okiri doc, [V-att]
attested in a named corpus, [I] the writer's own knowledge, not verified. No native speaker has
checked this file; [I] claims should be reviewed before they are treated as settled.
Target-language material is limited to labels, morphemes, function words, single forms and
short fixed chunks of two or three words (greetings, set formulas); a longer string appears only
as a Bokmålsordboka expression cited by article URL [V]. There are no invented example
sentences. **Review resolution, 9 December 2026:** the findings of two independent AI reviews were
applied by a resolver (log: `docs/curriculum/reviews/nb.md`); four entries were added
(`ordinals-and-dates`, `bli-become`, `prepositional-verbs-and-adjectives`,
`aspectual-periphrases`), `da-vs-naar` moved to A2, and untagged Form, Use and Pitfalls claims in
A1–B1 were tagged [I]. Pronunciation concepts are feedback only and never count for level-up
(D8 [V-doc: docs/curriculum-map.md]).

## A1

### `noun-gender-three`
- **Form:** Three genders shown by the indefinite article: masculine *en*, feminine *ei*, neuter *et*. Bokmål lets every feminine noun take masculine forms instead (*ei bok* or *en bok*; *boka* or *boken* [V Bokmålsordboka, https://ord.uib.no/bm/article/6790.json, /27603.json, /11557.json, /39034.json, read 2026-12-09]), and both are official. Okiri content uses the feminine for the everyday feminine nouns of Eastern speech (*jente*, *dør*, *bok*, *mor*) and grades both sets as correct. [I]
- **Use:** Gender decides the article, the definite ending, adjective agreement (`adjective-agreement-indefinite`), the possessive form and the pronoun *den* or *det* for a thing. It is learnt with each noun, not deduced: there are only weak tendencies (nouns in *-het* masculine, many nouns in unstressed *-e* for female persons feminine). [I]
- **Pitfalls:** Speakers of es, pt-BR, fr and hi transfer their own two-gender system and expect it to map (it does not: biological and grammatical gender often differ, and neuter is new to them). zh-Hans speakers drop articles altogether. en speakers learn the noun without its article and then guess; everyone over-corrects by refusing *en* with a feminine noun, which is never wrong in Bokmål. [I]
- **Teach and prove:** Present every noun with its article (card front shows *ei jente*, not *jente*). Items: choose-the-article, typed fill-blank of *en/ei/et*, sort-by-gender. One productive use = a correct article (either official form for a feminine noun) typed or said with a noun in a fill-blank, translate or Say-it item.
- **Sources:** NRG, noun gender chapter [I]; feminine-or-masculine pairs checked in Bokmålsordboka: *jente* (jenta/jenten), *dør* (døra/døren), *bok* (boka/boken) [V, https://ord.uib.no/bm/article/27603.json, /11557.json, /6790.json, read 2026-12-09]; content norm *(judgement)* [V-doc: docs/curriculum/nb.md, Variety and orthography].

### `definite-suffix`
- **Form:** "The" is a suffix: masculine *-en*, feminine *-a* (or *-en*), neuter *-et*, plural *-ene* for all genders. Neuter plurals also allow *-a* (*barna* or *barnene*, *husa* or *husene*). A noun in unstressed *-e* adds only *-n*, *-t* or the *-a* replaces the *e* (*jente*, *jenta*; *eple*, *eplet*). [V Bokmålsordboka, https://ord.uib.no/bm/article/4546.json, /24627.json, /12946.json, /27603.json, /36912.json, read 2026-12-09]
- **Use:** The suffix marks known, unique or previously mentioned things, much like English *the*; the indefinite article marks a first mention. With an adjective, a separate front article is added as well (`double-definiteness`, A2). Spoken Eastern Norwegian pronounces the neuter *-et* without the *t* (`sound-spelling-patterns`). [I]
- **Pitfalls:** en, es, pt-BR and fr speakers put a separate word in front instead of the suffix (a transfer of their article position); zh-Hans and hi speakers, with no article system, omit definiteness entirely. Learners who know Danish or Swedish may expect *-a* to be wrong or the neuter plural to end in *-ene* only. [I]
- **Teach and prove:** Present as a pair table (indefinite, definite) per gender. Items: transform indefinite to definite, typed fill-blank, choose-the-form with a picture showing first versus second mention. One productive use = a correct definite form (any official variant) typed or said in context.
- **Sources:** NRG, noun inflection [I]; definite and plural forms checked in Bokmålsordboka: *barn* (barnet, barna/barnene), *hus* (huset, husa/husene), *eple* (eplet, epla/eplene) [V, https://ord.uib.no/bm/article/4546.json, /24627.json, /12946.json, read 2026-12-09].

### `plural-patterns`
- **Form:** Most nouns add *-er* (*-r* after unstressed *-e*: *jenter* [V Bokmålsordboka, https://ord.uib.no/bm/article/27603.json, read 2026-12-09]). Many one-syllable neuter nouns take no ending in the indefinite plural (*hus*, *barn*) but *-ene* or *-a* in the definite [V Bokmålsordboka, https://ord.uib.no/bm/article/24627.json, /4546.json, read 2026-12-09]. A small set of frequent irregulars changes the vowel or adds *-e*/*-r*: *mann*/*menn*, *bok*/*bøker*, *bror*/*brødre*, *far*/*fedre*, *mor*/*mødre*, *datter*/*døtre*, *tå*/*tær*, *øye*/*øyne* (also *øyer*) [V Bokmålsordboka, https://ord.uib.no/bm/article/36912.json, /6790.json, /7635.json, /13845.json, /39034.json, /9356.json, /63487.json, /42942.json, read 2026-12-09]. Some masculines are also unchanged (*sko*, *ting*) [V Bokmålsordboka, https://ord.uib.no/bm/article/53208.json, /61047.json, read 2026-12-09]. The general statement that most nouns add *-er* is [I].
- **Use:** Plural forms are learnt with each noun alongside gender; the definite plural *-ene* is the most regular form in the system and a useful anchor. [I]
- **Pitfalls:** en, es, pt-BR and fr speakers add a plural ending to the unchanged neuter nouns (a regular-*s* habit becomes over-use of *-er*). zh-Hans speakers omit plural marking because Mandarin has no obligatory plural. hi speakers manage marking but confuse which nouns are unchanged. [I]
- **Teach and prove:** Table of the four slots (singular and plural, indefinite and definite) per noun; frequent irregulars as their own set. Items: transform singular to plural, typed fill-blank, choose-the-form with picture counts. One productive use = a correct plural (indefinite or definite) typed or said.
- **Sources:** NRG, noun inflection [I]; forms checked in Bokmålsordboka: *mann* (menn), *bror* (brødre), *far* (fedre), *mor* (mødre), *datter* (døtre), *tå* (tær), *øye* (øyne/øyer), *sko* (sko), *ting* (ting), *hus* (hus) [V, https://ord.uib.no/bm/article/36912.json, /7635.json, /13845.json, /39034.json, /9356.json, /63487.json, /42942.json, /53208.json, /61047.json, /24627.json, read 2026-12-09].

### `personal-pronouns`
- **Form:** Subject forms *jeg*, *du*, *han*, *hun*, *den*, *det*, *vi*, *dere*, *de*; object forms *meg*, *deg*, *ham* (also *han*), *henne*, *den*, *det*, *oss*, *dere*, *dem*. *Den* refers to a masculine or feminine thing, *det* to a neuter thing. In parts of Eastern speech *dem* is also used as a subject; this is recognised, not taught. [I]
- **Use:** Subject pronouns are obligatory, since the verb has no person ending (`present-tense-one-form`). The object form follows verbs and prepositions. *De* (they) and *dem* (them) are pronounced alike in much Eastern speech, which is why natives sometimes confuse them in writing. [I]
- **Pitfalls:** es and pt-BR speakers drop the subject pronoun (their verb endings carry person); hi speakers may too. Speakers of every language use *han*/*hun* for things instead of *den*/*det*. en speakers confuse *de* and *dere* (they versus you plural). Writing *dem* as subject is a native-like error that content should not model. [I]
- **Teach and prove:** Present as a two-column table; *den*/*det* taught with the noun gender of known nouns. Items: choose-the-form, typed fill-blank (subject or object slot), transform a noun to a pronoun. One productive use = a correct subject or object pronoun in a typed or spoken item.
- **Sources:** NRG, pronoun chapter [I]; *dem* as subject in Eastern speech [I].

### `present-tense-one-form`
- **Form:** The present is the infinitive plus *-r* (*bo*, *bor*; *spise*, *spiser*), the same for every person [V Bokmålsordboka, https://ord.uib.no/bm/article/6740.json, /56144.json, read 2026-12-09]. A few frequent verbs are irregular: *er* (være), *gjør* (gjøre), *vet* or *veit* (vite), *sier* (si), and the modal presents *kan*, *vil*, *skal*, *må*, *bør* [V Bokmålsordboka, https://ord.uib.no/bm/article/69211.json, /20054.json, /68826.json, /51264.json, /32751.json, /68339.json, /53801.json, /40055.json, /8158.json, read 2026-12-09].
- **Use:** One present covers the simple and the ongoing meaning (English "I eat" and "I am eating") and, with a time word, the future (`future-expressions`). [I]
- **Pitfalls:** es, pt-BR, fr and hi speakers expect a person ending and may vary the verb by subject. en speakers look for a progressive form and translate "am eating" with *er* plus a verb. zh-Hans speakers drop the *-r* because Mandarin verbs do not inflect. [I]
- **Teach and prove:** Introduce with the pronoun table so the "one form" point is visible. Items: typed fill-blank, transform infinitive to present, Say-it. One productive use = a correctly formed present verb typed or said.
- **Sources:** NRG, verb inflection [I]; presents checked in Bokmålsordboka: *bor*, *spiser*, *er*, *gjør*, *vet*/*veit*, *sier*, *bør* [V, https://ord.uib.no/bm/article/6740.json, /56144.json, /69211.json, /20054.json, /68826.json, /51264.json, /8158.json, read 2026-12-09].

### `infinitive-with-aa`
- **Form:** Infinitives end in unstressed *-e* (*spise*, *kaste*); verbs whose stem ends in a stressed vowel have no *-e* (*bo*, *gå*, *se*, *ha*, *si*) [V Bokmålsordboka, https://ord.uib.no/bm/article/6740.json, /21740.json, /50315.json, /21804.json, /51264.json, read 2026-12-09]. The infinitive marker is *å*, left out after the modals *kan*, *vil*, *skal*, *må*, *bør* and after *la*. [I]
- **Use:** *å* plus infinitive follows most verbs and expressions of liking, starting and trying (*liker å*, *begynner å*, *prøver å*) and adjectives and nouns (`infinitive-clauses-and-purpose`, B1). In speech *å* and *og* (and) are pronounced alike, so natives confuse them in writing; the learner must learn the written choice from structure. [I]
- **Pitfalls:** All learners add *å* after modals (from en "to", es/pt-BR/fr infinitive habits applied wrongly). en speakers write *og* for *å* once they hear speech. zh-Hans and hi speakers omit *å* after full verbs. [I]
- **Teach and prove:** Contrast two frames: modal plus bare infinitive, other verb plus *å*. Items: choose *å*/*og*/nothing, typed fill-blank, transform. One productive use = a correct *å* or its correct absence in a typed item.
- **Sources:** NRG, infinitive [I]; infinitive forms checked in Bokmålsordboka (*bo*, *gå*, *se*, *ha*, *si*) [V, https://ord.uib.no/bm/article/6740.json, /21740.json, /50315.json, /21804.json, /51264.json, read 2026-12-09]; *å*/*og* confusion among natives [I].

### `vaere-and-ha`
- **Form:** *være*: present *er*, past *var*, participle *vært*, imperative *vær*. *ha*: present *har*, past *hadde*, participle *hatt*. [V Bokmålsordboka, https://ord.uib.no/bm/article/69211.json, /21804.json, read 2026-12-09]
- **Use:** *være* for identity, origin, profession, state and location; *ha* for possession, family and some physical states. Age uses *være* with *år gammel*. Both are auxiliaries later (`present-perfect`, `pluperfect`). [I]
- **Pitfalls:** es and pt-BR speakers use *ha* for age, hunger and cold (calques of *tener*/*ter*); fr speakers likewise from *avoir*. es and pt-BR also look for a ser/estar split that does not exist. zh-Hans speakers omit the copula before adjectives. [I]
- **Teach and prove:** Present with `introducing-yourself`. Items: choose *er*/*har*, typed fill-blank, translate short phrases. One productive use = a correct form of *være* or *ha* in a typed or spoken item.
- **Sources:** NRG, verb chapter [I]; forms checked in Bokmålsordboka [V, https://ord.uib.no/bm/article/69211.json, /21804.json, read 2026-12-09].

### `verb-second`
- **Form:** In a main clause the finite verb is the second element. When anything other than the subject comes first (a time word, a place, an object, a subordinate clause), the subject follows the verb: element 1, verb, subject. [I]
- **Use:** Fronting is very common in Norwegian, especially time and place expressions, so inversion is needed in most short narratives. Coordinating conjunctions (*og*, *men*, *eller*, *for*) do not count as the first element. [I]
- **Pitfalls:** en speakers keep subject-verb order after a fronted adverb (the most persistent error, as in Danish). es, pt-BR and fr speakers do the same; hi speakers (verb-final) place the verb late; zh-Hans speakers keep subject-verb-object order everywhere. [I]
- **Teach and prove:** Present as slots (1st place, verb, subject, rest) with colour coding, using only short chunks. Items: drag-to-order, transform (move a time word to the front), typed fill-blank, Say-it. One productive use = a correctly inverted clause produced in an ordering, transform or spoken item.
- **Sources:** NRG, word order and the field model [I]; contrast notes [V-doc: docs/curriculum/nb.md §5].

### `questions-hv-and-verb-first`
- **Form:** Yes/no questions put the finite verb first. Question words: *hva*, *hvem*, *hvor*, *når*, *hvordan*, *hvorfor*, *hvor mye*, *hvor mange*, *hvor gammel*, followed directly by the verb. In Eastern speech *hvordan* is often heard as a short form (recognised only). [I]
- **Use:** All open questions keep verb-second order with the question word in first place. *hvor mye* goes with mass nouns and prices, *hvor mange* with countable plurals. [I]
- **Pitfalls:** en speakers look for a do-support equivalent and insert *gjør*. es, pt-BR and fr speakers use intonation alone with statement order. zh-Hans and hi speakers leave the question word in place (in situ) instead of fronting it. The *hv-* spelling (silent *h*) is misspelt by all learners. [I]
- **Teach and prove:** Items: drag-to-order, choose-the-question-word, typed fill-blank, Say-it questions in a scene. One productive use = a correctly ordered question typed or said.
- **Sources:** NRG, interrogative clauses [I]; spoken short forms [I].

### `negation-ikke`
- **Form:** *ikke* follows the finite verb in a main clause (and the subject if it is inverted). *ingen* negates a noun; speech often prefers *ikke noen* (people, countable) and *ikke noe* (things, mass). [I]
- **Use:** *ikke* is the default negation; *aldri* (never) takes the same place. The subordinate-clause position comes at A2 (`sentence-adverbial-placement`). [I]
- **Pitfalls:** en speakers put *ikke* before the verb or add *gjør*. es, pt-BR and fr speakers put it before the verb (from *no*/*não*/*ne*). hi speakers place it before the verb at the end of the clause. zh-Hans speakers put it before the verb (*bù*/*méi* position). [I]
- **Teach and prove:** Items: drag *ikke* into place, transform positive to negative, typed fill-blank, choose *ingen*/*ikke noe*. One productive use = *ikke* placed correctly in a produced clause.
- **Sources:** NRG, negation [I].

### `ja-nei-jo`
- **Form:** *ja* (yes), *nei* (no), *jo* (yes, contradicting a negative question or statement). Short answers are taught as a label pattern, not as sentences: *ja* or *nei* + *det* + the auxiliary or *gjør* + subject (+ *ikke*) [I].
- **Use:** *jo* is obligatory when answering "yes" to a negative question; using *ja* there sounds like agreement with the negative. [I]
- **Pitfalls:** en, es, pt-BR, hi and zh-Hans speakers have no separate word and answer *ja*; fr speakers have *si* and transfer well (positive transfer). zh-Hans speakers may answer by agreeing with the proposition (*nei* meaning "right, not") — a reversal to flag. [I]
- **Teach and prove:** Items: choose *ja*/*nei*/*jo* after audio questions, Say-it replies in a scene. One productive use = a correct *jo* in reply to a negative question.
- **Sources:** NRG, answer particles [I].

### `modal-verbs`
- **Form:** Presents *kan*, *vil*, *skal*, *må*, *bør*; infinitives *kunne*, *ville*, *skulle*, *måtte*, *burde* [V Bokmålsordboka, https://ord.uib.no/bm/article/32751.json, /68339.json, /53801.json, /40055.json, /8158.json, read 2026-12-09]. All take a bare infinitive. Fixed chunks: *vil gjerne ha* (ordering), *har lyst til* (want to, often with *å*). [I]
- **Use:** *kan* ability and permission; *vil* want (not future in the first place); *skal* plans and arrangements; *må* must; *bør* should. *vil gjerne ha* is the polite ordering formula. [I]
- **Pitfalls:** en speakers read *vil* as "will" (future) and *skal* as "shall"; they also add *å*. es, pt-BR and fr speakers add *å* by analogy with infinitive markers. *må ikke* is "must not", not "need not" (`necessity-and-trenger-ikke`). [I]
- **Teach and prove:** Items: choose-the-modal from situation pictures, typed fill-blank, Say-it ordering in a café scene. One productive use = a modal with a correct bare infinitive in a produced item.
- **Sources:** NRG, modal verbs [I]; forms of *kunne*, *burde* checked in Bokmålsordboka [V, https://ord.uib.no/bm/article/32751.json, /8158.json, read 2026-12-09]; *ville* (https://ord.uib.no/bm/article/68339.json), *skulle* (https://ord.uib.no/bm/article/53801.json) and *måtte* (https://ord.uib.no/bm/article/40055.json) read 2026-12-09 [V]; HK-dir A1 learning goals [I].

### `det-er-existential`
- **Form:** *det er*, *det var*, *det finnes* (also *det fins* [V Bokmålsordboka, https://ord.uib.no/bm/article/14771.json, read 2026-12-09]); *det* is a dummy subject and the real subject follows, usually indefinite. [I]
- **Use:** Saying what exists or is available (there is, there are). *det finnes* is slightly more formal and general. Location of objects often prefers posture verbs (`posture-verbs-for-location`, A2). [I]
- **Pitfalls:** es and pt-BR speakers use *har* (from *hay*/*tem*); fr speakers use *det har* from *il y a*. zh-Hans speakers use *har* from *yǒu*. All learners put the real subject first, which is grammatical but less natural for new information. [I]
- **Teach and prove:** Items: typed fill-blank, choose *det er*/*har*, describe a picture with a scene target. One productive use = a correct existential frame produced in writing or speech.
- **Sources:** NRG, presentation sentences [I]; *finnes*/*fins* in Bokmålsordboka [V, https://ord.uib.no/bm/article/14771.json, read 2026-12-09].

### `adjective-agreement-indefinite`
- **Form:** Base form for masculine and feminine singular; *-t* with neuter singular; *-e* in the plural. Applies before an indefinite noun and after *er* (predicative). Exceptions met at A1: adjectives in *-ig* and *-sk* take no *-t* (*billig*, *norsk* [V Bokmålsordboka, https://ord.uib.no/bm/article/5977.json, /41120.json, read 2026-12-09]); a stressed final vowel doubles the *t* (*blå*, *blått* [V Bokmålsordboka, https://ord.uib.no/bm/article/6678.json, read 2026-12-09]); a long vowel before *t* gives *-tt* (*hvit*, *hvitt* [V Bokmålsordboka, https://ord.uib.no/bm/article/24830.json, read 2026-12-09]). The plurals in *-e* are shown by *billige*, *norske*, *hvite*, *gode* [V Bokmålsordboka, https://ord.uib.no/bm/article/5977.json, /41120.json, /24830.json, /20435.json, read 2026-12-09]; the general rules are [I].
- **Use:** Agreement follows the noun the adjective describes, including after *er* in predicative position. [I]
- **Pitfalls:** zh-Hans and hi speakers omit agreement; en speakers forget *-t* and *-e*. es, pt-BR and fr speakers agree by their own gender (wrongly feminine forms). Everyone adds *-t* to *-ig* and *-sk* adjectives. [I]
- **Teach and prove:** Table of the three forms; exceptions as small sets. Items: choose-the-form, typed fill-blank, transform singular to plural. One productive use = a correctly agreeing adjective typed or said.
- **Sources:** NRG, adjective inflection [I]; forms checked in Bokmålsordboka: *billig* (neuter billig), *norsk* (neuter norsk), *blå* (blått; plural blå/blåe), *hvit* (hvitt), *god* (godt, gode) [V, https://ord.uib.no/bm/article/5977.json, /41120.json, /6678.json, /24830.json, /20435.json, read 2026-12-09].

### `possessives-after-noun`
- **Form:** *min*, *mi*, *mitt*, *mine*; *din*, *di*, *ditt*, *dine*; *vår*, *vårt*, *våre*; invariable *hans*, *hennes*, *deres*. Everyday order: definite noun plus possessive (noun with *-en*/*-a*/*-et*/*-ene*, then *min* etc.). Possessive before an indefinite-looking noun is the contrastive and written order. *mi* and *di* go with feminine nouns in feminine forms; *min* and *din* are accepted. [I]
- **Use:** The after-noun order is the neutral spoken order; the before-noun order stresses whose it is and is common in formal writing. Agreement follows the possessed noun's gender and number. [I]
- **Pitfalls:** en, es, pt-BR, fr, hi and zh-Hans speakers all put the possessive in front by default and forget the definite ending when it comes after. Agreement with the possessed noun is positive transfer for fr, es and pt-BR speakers (their possessives agree with the thing owned); en speakers, used to owner-based *his*/*her*, are the ones who choose the form by the owner [I].
- **Teach and prove:** Teach the after-noun order first, the front order as a contrast. Items: transform (front to after), typed fill-blank, choose-the-form. One productive use = a correct possessive with correct agreement and the definite ending in the after-noun order.
- **Sources:** NRG, possessive pronouns [I]; frequency-first placement *(judgement)*, to verify against NoTa-Oslo counts [V-doc: docs/curriculum/nb.md §6].

### `past-frequent-verbs`
- **Form:** Fixed past forms learnt as words: *var* (være), *hadde* (ha), *gikk* (gå), *så* (se), *kom* (komme), *gjorde* (gjøre), and optionally *dro* (dra), *fikk* (få), *tok* (ta), *sa* (si) [V Bokmålsordboka, https://ord.uib.no/bm/article/69211.json, /21804.json, /21740.json, /50315.json, /30960.json, /20054.json, /10697.json, /18820.json, /59502.json, /51264.json, read 2026-12-09].
- **Use:** Enough to say what one did in short posts; the system of weak and strong pasts comes at A2. [I]
- **Pitfalls:** en speakers confuse *så* (saw) with *så* (so). es, pt-BR and fr speakers expect person endings. zh-Hans speakers omit past marking and rely on a time word. [I]
- **Teach and prove:** Items: choose present or past from a time word, typed fill-blank, Say-it in a weekend scene. One productive use = one of these past forms correctly produced.
- **Sources:** Past forms checked in Bokmålsordboka [V, https://ord.uib.no/bm/article/69211.json, /21804.json, /21740.json, /50315.json, /30960.json, /20054.json, /10697.json, /18820.json, /59502.json, /51264.json, read 2026-12-09]; selection by frequency [I].

### `imperative`
- **Form:** The stem: the infinitive minus unstressed *-e* (*spise* → *spis* [V Bokmålsordboka, https://ord.uib.no/bm/article/56144.json, read 2026-12-09]); verbs without *-e* are unchanged (*gå*, *se* [V Bokmålsordboka, https://ord.uib.no/bm/article/21740.json, /50315.json, read 2026-12-09]); a double consonant is simplified at the end (*komme* → *kom* [V Bokmålsordboka, https://ord.uib.no/bm/article/30960.json, read 2026-12-09]) [I]; *være* → *vær* [V Bokmålsordboka, https://ord.uib.no/bm/article/69211.json, read 2026-12-09].
- **Use:** Instructions, directions and recipes. In speech an imperative is softened with *bare* and sentence-final *da* (`softening-with-da-and-bare`); a bare imperative to a stranger can sound abrupt. [I]
- **Pitfalls:** All learners keep the *-e* or use the present (*spiser*). en speakers add *vær så snill* everywhere as "please", which is far less frequent in Norwegian. es, pt-BR and fr speakers look for a polite plural form. [I]
- **Teach and prove:** Items: transform infinitive to imperative, typed fill-blank, choose-the-form in a directions scene. One productive use = a correct imperative form produced.
- **Sources:** NRG, imperative [I]; *vær* as imperative of *være* checked in Bokmålsordboka [V, https://ord.uib.no/bm/article/69211.json, read 2026-12-09].

### `basic-prepositions`
- **Form:** *i*, *på*, *til*, *fra*, *med*, *om*, *hos*, learnt in chunks: *i* with countries and cities and enclosed spaces; *på* with many places that must be learnt (*på kontoret*, *på skolen* type labels), islands, and days; *til* for destinations; *hos* for at someone's home or business. [I]
- **Use:** The *i*/*på* choice is partly lexical; learn place nouns with their preposition. *om* in time means "in" (future) and also "about". [I]
- **Pitfalls:** en speakers map *in/at/on* one-to-one and over-use *i*. es and pt-BR speakers collapse *i* and *på* into *en*/*em*. fr speakers use *på* for "à". zh-Hans and hi speakers use postpositions or locative nouns and omit the preposition. *hos* (fr *chez*) is a positive transfer for fr speakers. [I]
- **Teach and prove:** Items: choose-the-preposition with a noun, typed fill-blank in chunks, scene target (say where you are). One productive use = a correct preposition in a learnt chunk.
- **Sources:** NRG, prepositions [I]; chunk-first approach *(judgement)*.

### `coordinating-conjunctions`
- **Form:** *og* (and), *men* (but), *eller* (or), *for* (because, formal and written), joining words or main clauses. [I]
- **Use:** These conjunctions do not take a place in the clause, so the following clause keeps subject-verb order (unless something else is fronted). *for* in the sense "because" is formal; speech prefers *fordi* (A2). [I]
- **Pitfalls:** en speakers confuse *for* (because) with the preposition *for*. Learners who have studied V2 over-apply inversion after *og* and *men*. Writing *og* for *å* is a separate trap (`infinitive-with-aa`). [I]
- **Teach and prove:** Items: choose-the-conjunction, drag-to-order, typed join two short clauses. One productive use = two clauses joined correctly with word order intact.
- **Sources:** NRG, coordination [I].

### `compound-nouns`
- **Form:** Compounds are one word; the last part decides gender and plural. Linking elements: none, *-s-* or *-e-* between parts, learnt per word. Writing a compound as two words (*særskriving*) is a recognised error that can change meaning. [I]
- **Use:** Compounding is the main way Norwegian forms new nouns; reading long nouns means splitting from the end. [I]
- **Pitfalls:** en speakers split compounds as in English; es, pt-BR and fr speakers build the reverse order with a preposition (*de*). zh-Hans speakers handle head-final compounds well (positive transfer). Choosing the gender of the first part is a common error for all. [I]
- **Teach and prove:** Items: split-the-compound (recognition), choose the gender of a compound, typed join two parts. One productive use = a correctly written one-word compound with the right gender.
- **Sources:** Språkrådet guidance on compounds [I]; NRG, word formation [I].

### `interrogative-hvilken-and-hva-slags`
- **Form:** *hvilken* (masculine/feminine), *hvilket* (neuter), *hvilke* (plural), agreeing with the following noun. Speech often prefers *hva slags* (invariable) and *hva for en*, *hva for ei*, *hva for et*, *hva for noen* (recognised, also produced). [I]
- **Use:** "Which" for a choice among known options; *hva slags* asks what kind. Word order is verb-second after the question phrase. [I]
- **Pitfalls:** All learners forget agreement (*hvilken* with a neuter noun). en speakers use *hva* plus noun for "what" plus noun. es and pt-BR speakers transfer *qué*/*que* + noun as *hva* + noun. [I]
- **Teach and prove:** Items: choose-the-form by noun gender, typed fill-blank, Say-it asking about a choice in a shop scene. One productive use = a correctly agreeing *hvilken/hvilket/hvilke* or a correct *hva slags* question.
- **Sources:** NRG, interrogative determiners [I]; spoken preference for *hva slags* and *hva for en* [I].

### `everyday-vocab`
- **Form:** The most frequent lemmas of everyday speech (function words, core nouns, verbs, adjectives, adverbs), about the first several hundred of the A1 band of ~1,000 cumulative lemmas, ranked by the FrequencyWords `no` subtitle list after lemmatisation; each noun with gender and plural. [I]
- **Use:** The words of greetings, home, shopping and daily talk, prioritised by spoken frequency over textbook order. [I]
- **Pitfalls:** Learning nouns without their article (all languages). Loans from English look familiar but take Norwegian gender and plural (en speakers). Danish- or Swedish-looking forms in other sources may be wrong for Bokmål. [I]
- **Teach and prove:** Items: picture choose, listen-and-choose, typed recall with article. One productive use = the word correctly typed or said (with correct gender for nouns) in a fill-blank, translate or Say-it item.
- **Sources:** Ranking and band rules [V-doc: docs/curriculum/frequency/nb.md, Lessons and feed]; NoTa-Oslo is NonCommercial and used only as an internal cross-check [V-doc: docs/curriculum/frequency/nb.md, Sources].

### `numbers-time`
- **Form:** Numbers in tens-first order (*tjueen*, *tjueto*), *kroner* (*kr*) and *øre* rarely now; the 24-hour clock in writing and announcements; spoken clock: *kvart over*, *kvart på*, and *halv* plus the next hour (half to: *halv tre* = 2:30), with *fem på halv* and *fem over halv* for :25 and :35. [I]
- **Use:** Prices, times, phone numbers (said in pairs or singly), dates and ages. [I]
- **Pitfalls:** en speakers read *halv tre* as 3:30 (the most common time error; de speakers share the system). es, pt-BR, fr and hi speakers make the same error. Older speakers use units-first numbers (`old-counting-order`). [I]
- **Teach and prove:** Items: listen-and-choose the time or price, typed digits from audio, Say-it the time from a clock. One productive use = a correctly produced number or time, including a *halv* time.
- **Sources:** NRG, numerals [I]; clock conventions [I].

### `ordinals-and-dates`
- **Form:** Ordinals *første* ([V, https://ord.uib.no/bm/article/18754.json, read 2026-12-09]), *andre*, *tredje*, *fjerde* … up to *trettiførste*, from the fifth on mostly in *-te* or *-ende* [I]; written with a full stop after the digit (*17.* for 17th) [I; the date use "15. denne måned" appears in Bokmålsordboka [V, https://ord.uib.no/bm/article/9740.json, read 2026-12-09]]. Dates: *den* + ordinal + month, written day first (*17. mai*); months with small letters (`days-months-seasons`) [I]. Birth dates on forms in day-month-year order [I].
- **Use:** Birthdays, appointments, deadlines, national days and the date fields of forms. [I]
- **Pitfalls:** en speakers write month first and drop the full stop after the digit [I]. es, pt-BR and fr speakers use cardinal numbers for dates (except the first) and transfer it [I]. hi and zh-Hans speakers order the date by their own convention (zh-Hans year-month-day) [I]. All learners read *andre* only as "other" [I].
- **Teach and prove:** Items: listen-and-choose the date, typed date from audio, fill a form's date field, Say-it a birthday. One productive use = a correctly written or said date with an ordinal.
- **Sources:** NRG, numerals [I]; Bokmålsordboka for *første* and the dated *denne* example [V, https://ord.uib.no/bm/article/18754.json, read 2026-12-09], [V, https://ord.uib.no/bm/article/9740.json, read 2026-12-09].

### `old-counting-order`
- **Form:** Units before tens with *og* (*en og tjue* type), the counting order replaced as the official one in 1951. [I]
- **Use:** Heard from some older speakers and in fixed uses (some ages, dates, hymn numbers) [I]. Recognised only.
- **Pitfalls:** Learners who know German or Danish may produce it; en, es, pt-BR, fr, hi speakers simply misread it as two numbers. hi speakers have unit-first numbers in Hindi itself (a partial positive transfer for recognition). [I]
- **Teach and prove:** Recognition only: listen-and-choose the number. No productive item.
- **Sources:** NRG, numerals [I]; the 1951 date [I].

### `family-vocab`
- **Form:** Close and extended family (*mor*, *far*, *bror*, *søster*, *datter*, *sønn*, *besteforeldre*, *mormor*/*farmor*), partners (*kjæreste*, *samboer*, *mann*, *kone*), marital status; A1 band. [I]
- **Use:** Introductions and describing one's family; *mormor* versus *farmor* distinguish maternal and paternal grandparents. [I]
- **Pitfalls:** Irregular plurals (*brødre*, *døtre*, *mødre*, *fedre*). *kjæreste* is a partner of any gender, not "dearest". *samboer* (cohabiting partner) is very common and has no single en word. es and pt-BR speakers expect gendered forms of *kjæreste*. [I]
- **Teach and prove:** Items: family-tree choose, typed fill-blank, Say-it describing a family. One productive use = a family word correctly used with gender and plural.
- **Sources:** Plurals checked in Bokmålsordboka [V, https://ord.uib.no/bm/article/7635.json, /9356.json, /39034.json, /13845.json, read 2026-12-09]; *samboer* frequency [I].

### `food-drink-vocab`
- **Form:** Foods, drinks and meals (*frokost*, *lunsj*, *middag*, *kveldsmat*), the packed lunch (*matpakke*), brown cheese (*brunost*), bread and spreads; A1 band. [I]
- **Use:** Menus, shopping lists, ordering. *middag* is the main hot meal, eaten in the late afternoon [I].
- **Pitfalls:** en speakers equate *middag* with midday. Mass nouns take *mye*, not *mange*. Compounds dominate (`compound-nouns`). [I]
- **Teach and prove:** Items: picture choose, menu reading, Say-it ordering. One productive use = a food or drink word correctly used with article or quantity.
- **Sources:** CEFR theme [V-doc: docs/curriculum/can-do.md]; cultural notes on meals [I].

### `home-vocab`
- **Form:** Rooms, furniture and household objects with their genders (*stue*, *kjøkken*, *bad*, *soverom*, *seng*, *bord*, *stol*); A1 band. [I]
- **Use:** Describing one's home and where things are (later with posture verbs). [I]
- **Pitfalls:** Gender guessing (*seng* feminine, *bord* neuter). Neuter one-syllable plurals unchanged (*bord*). en speakers take *rom* as "room" correctly but miss its unchanged plural. [I]
- **Teach and prove:** Items: picture choose, label a floor plan, typed recall with article. One productive use = a home word correctly used with gender.
- **Sources:** CEFR theme [V-doc: docs/curriculum/can-do.md]; genders to be checked per word in Norsk Ordbank [I].

### `colors-vocab`
- **Form:** *rød*, *blå*, *grønn*, *gul*, *hvit*, *svart*, *grå*, *brun*, *rosa*, *lilla*, *oransje*, with their *-t* and *-e* forms; *rosa*, *lilla*, *oransje* are indeclinable. [I]
- **Use:** Describing clothes and objects; agreement follows `adjective-agreement-indefinite`. [I]
- **Pitfalls:** *blå* → *blått*, *grå* → *grått*, *hvit* → *hvitt*, *rød* → *rødt* (written *t*, spoken short). Learners inflect the indeclinable loans. es, pt-BR and fr speakers put the colour after the noun. [I]
- **Teach and prove:** Items: picture choose, typed fill-blank with agreement. One productive use = a colour adjective with correct agreement.
- **Sources:** Forms of *blå* and *hvit* checked in Bokmålsordboka [V, https://ord.uib.no/bm/article/6678.json, /24830.json, read 2026-12-09]; others [I].

### `body-vocab`
- **Form:** Parts of the body with plurals (*hode*, *arm*, *bein*/*ben*, *hånd*/*hender*, *fot*/*føtter*, *øye*/*øyne*, *tå*/*tær*); A1 band. [I]
- **Use:** Health basics, describing people, pointing to pain. [I]
- **Pitfalls:** Irregular plurals (*hender*, *føtter*, *øyne*, *tær*). Norwegian uses the definite form for one's own body parts where en uses a possessive [I].
- **Teach and prove:** Items: picture choose, typed plural, Say-it pointing to a body part. One productive use = a body word with correct plural.
- **Sources:** *øye* and *tå* plurals checked in Bokmålsordboka [V, https://ord.uib.no/bm/article/42942.json, /63487.json, read 2026-12-09]; *hender*, *føtter* [I].

### `clothing-vocab`
- **Form:** Everyday clothes (*bukse*, *genser*, *jakke*, *sko*, *lue*, *votter*), wool layers (*ull*, *ullundertøy*) and rain gear (*regnjakke*), sizes and colours; A1 band. [I]
- **Use:** Shopping and dressing for weather; layering is a cultural norm. [I]
- **Pitfalls:** *sko* has an unchanged plural. *bukse* is singular for one pair. Gender guessing for *lue* (feminine) and *genser* (masculine). [I]
- **Teach and prove:** Items: picture choose, typed fill-blank with colour agreement, shop scene. One productive use = a clothing word used correctly in a request or description.
- **Sources:** *sko* checked in Bokmålsordboka [V, https://ord.uib.no/bm/article/53208.json, read 2026-12-09]; others [I].

### `weather-vocab`
- **Form:** Weather nouns and verbs (*sol*, *regn*, *snø*, *vind*, *det regner*, *det snør*, *det blåser*), temperature words (*kaldt*, *varmt*, *minus*, *pluss*), A1 band. [I]
- **Use:** Small talk and forecasts; impersonal *det* as subject; neuter adjective forms after *det er* (*kaldt*). [I]
- **Pitfalls:** es, pt-BR and zh-Hans speakers drop *det* (no dummy subject in their languages). Learners use the base adjective after *det er* instead of the neuter *-t*. [I]
- **Teach and prove:** Items: picture choose, typed fill-blank, Say-it about today's weather. One productive use = a weather statement with *det* and correct form.
- **Sources:** CEFR theme [V-doc: docs/curriculum/can-do.md]; impersonal *det* [I].

### `places-town-vocab`
- **Form:** Shops, services, stations and places (*butikk*, *apotek*, *post*, *bank*, *stasjon*, *sentrum*, *kiosk*, *bibliotek*), as written on signs; A1 band. [I]
- **Use:** Reading signs and asking for places, with the right *i*/*på* chunk. [I]
- **Pitfalls:** Preposition per noun (`basic-prepositions`). *apotek* (pharmacy) is a positive friend for es, pt-BR and fr speakers. [I]
- **Teach and prove:** Items: sign reading, picture choose, Say-it asking where a place is. One productive use = a place noun with its correct preposition chunk.
- **Sources:** CEFR theme [V-doc: docs/curriculum/can-do.md].

### `directions-vocab`
- **Form:** *til venstre*, *til høyre*, *rett fram*, *over*, *ved siden av*, *bak*, *foran*, *mellom*, inside imperatives (*gå*, *ta*, *sving*). [I]
- **Use:** Giving and following directions. [I]
- **Pitfalls:** Learners drop *til* in *til venstre*/*til høyre*. Movement versus location adverbs come at A2 (`adverbs-of-motion-and-place`). [I]
- **Teach and prove:** Items: map listening, choose-the-direction, Say-it directions. One productive use = a correct direction chunk produced.
- **Sources:** CEFR theme [V-doc: docs/curriculum/can-do.md].

### `jobs-vocab`
- **Form:** Job titles, mostly one form for all genders (*lærer*, *sykepleier*, *lege*, *ingeniør*); no article after *er* with a job. [I]
- **Use:** Introductions; job titles are common nouns and lower case. [I]
- **Pitfalls:** en speakers add *en* after *er* (calque of "a teacher"). es, pt-BR and fr speakers create feminine forms that are not used (*-inne* forms are dated) [I].
- **Teach and prove:** Items: picture choose, typed fill-blank, Say-it introducing a job. One productive use = a job title after *er* with no article.
- **Sources:** NRG, bare predicative nouns [I].

### `days-months-seasons`
- **Form:** Days (*mandag*–*søndag*), months (*januar*–*desember*) and seasons (*vår*, *sommer*, *høst*, *vinter*), all written with small letters; *på* with days, *i* with months and seasons. [I]
- **Use:** Dates and plans; *på mandag* can mean next Monday; *om mandagen*/*på mandager* for habit. [I]
- **Pitfalls:** en speakers capitalise days and months (and hi speakers who write English often do too). es, pt-BR and fr speakers write them lower case already (positive transfer). Preposition choice errors for all. [I]
- **Teach and prove:** Items: calendar choose, typed fill-blank with preposition, dictation with lower case. One productive use = a day or month with correct preposition and lower case.
- **Sources:** Språkrådet capitalisation rules [I].

### `common-adjectives`
- **Form:** The most frequent adjectives (*god*, *stor*, *liten*, *ny*, *gammel*, *fin*, *lang*, *ung*), with their *-t* and *-e* forms and the irregulars *liten* (*lita*, *lite*, *små*) and *gammel* (*gammelt*, *gamle*). [I]
- **Use:** Description; *fin* and *god* are very frequent in speech. [I]
- **Pitfalls:** *liten* has a plural *små*; *gammel* drops an *m*. *ny* → *nytt*. *god* versus *bra* (bra is indeclinable). [I]
- **Teach and prove:** Items: choose-the-form, typed fill-blank, picture describe. One productive use = a common adjective with correct agreement.
- **Sources:** Forms checked in Bokmålsordboka: *liten*, *gammel*, *god*, *stor*, *lang*, *ung* [V, https://ord.uib.no/bm/article/35408.json, /18979.json, /20435.json, /57372.json, /33770.json, /64476.json, read 2026-12-09].

### `common-verbs`
- **Form:** The most frequent verbs in speech (*være*, *ha*, *gå*, *komme*, *si*, *gjøre*, *få*, *ta*, *se*, *vite*, *tenke*, *like*), with the past form marked. [I]
- **Use:** Basic statements; many are irregular in the past (learnt with the form). [I]
- **Pitfalls:** *vite* (know a fact) versus *kjenne* (know a person) comes at B1 (`confusable-verbs`). *få* has several meanings (get, may). [I]
- **Teach and prove:** Items: picture choose, typed fill-blank in present, Say-it. One productive use = a common verb in correct present form.
- **Sources:** Forms checked in Bokmålsordboka [V, https://ord.uib.no/bm/article/69211.json, /21804.json, /21740.json, /30960.json, /51264.json, /20054.json, /18820.json, /59502.json, /50315.json, /68826.json, read 2026-12-09]; frequency ranking [I].

### `vowel-inventory`
- **Form:** Nine vowel letters *a*, *e*, *i*, *o*, *u*, *y*, *æ*, *ø*, *å*, each long or short; *u* is a central rounded vowel; *o* is often pronounced like *u* (*bok*, *sol*); diphthongs *ei*, *au*, *øy*. [I]
- **Use:** Vowel quality distinguishes many words; *y* and *u* are separate rounded vowels. [I]
- **Pitfalls:** es, pt-BR and hi speakers have no front rounded vowels and merge *y* with *i* and *ø* with *e*; fr speakers handle *y* and *ø* well (positive). en speakers read *u* as in "but" and *o* as in "go". zh-Hans speakers handle *y* (*ü*) well. [I]
- **Teach and prove:** Items: listen-and-choose minimal pairs, Say-it with feedback. Feedback on vowel quality; Practice by listening items; feedback only, not counted for level-up (D8).
- **Sources:** Kristoffersen (2000), vowels [I].

### `vowel-length-and-double-consonants`
- **Form:** Stressed syllables are long vowel plus short consonant, or short vowel plus long consonant; a double consonant letter marks a short vowel. [I]
- **Use:** Length distinguishes word pairs; spelling shows length in most words. Exceptions: Bokmål never writes a final *-mm* (*hjem*, *dum*, *som*, *fem* are short), and short function words have a single consonant after a short vowel (*han*, *hun*, *den*, *vil*, *til*) [I].
- **Pitfalls:** es, pt-BR, fr and zh-Hans speakers do not use length contrastively. en speakers rely on vowel quality instead of length. [I]
- **Teach and prove:** Items: listen-and-choose long/short, spelling choice single/double letter, Say-it. Practice by listening and spelling items; feedback only, not counted for level-up (D8).
- **Sources:** Kristoffersen (2000), quantity [I].

### `tonal-accents`
- **Form:** Accent 1 and accent 2, two pitch melodies on stressed syllables; most one-syllable words have accent 1, many two-syllable native words accent 2 [I].
- **Use:** They separate a few word pairs and give each dialect its melody; context almost always disambiguates. [I]
- **Pitfalls:** zh-Hans speakers over-weight pitch as lexical tone; en, es, pt-BR, fr and hi speakers ignore it (harmless for understanding). [I]
- **Teach and prove:** Recognition only: listen-and-compare, imitation encouraged, never graded.
- **Sources:** Kristoffersen (2000), tonal accents [I].

### `retroflex-clusters`
- **Form:** In Eastern speech *r* plus *t*, *d*, *n*, *l* or *s* merges into one retroflex sound; *rs* sounds like the sh-sound [V WP-NP, secondary, https://en.wikipedia.org/w/index.php?title=Norwegian_phonology&action=raw, read 2026-12-09]; this happens across word boundaries too: the WP-NP sample transcription has [ɖ] across the boundary in *var den* [V-att WP-NP sample transcription of *The North Wind and the Sun*, https://en.wikipedia.org/w/index.php?title=Norwegian_phonology&action=raw], although WP-NP also says /rd/ across word boundaries may stay [ɾd] [V WP-NP, secondary, https://en.wikipedia.org/w/index.php?title=Norwegian_phonology&action=raw, read 2026-12-09]; the across-boundary claim for the other clusters is [I].
- **Use:** Needed to recognise very common words; production is feedback only. [I]
- **Pitfalls:** hi speakers have retroflex consonants (strong positive transfer). en, es, pt-BR, fr and zh-Hans speakers pronounce *r* plus consonant separately (understood, but non-Eastern); learners misread the sh-sound in *rs* as a separate word. [I]
- **Teach and prove:** Items: listen-and-choose, Say-it with feedback only. Recognition counts; production not scored as error.
- **Sources:** Kristoffersen (2000), retroflexion [I]; WP-NP, https://en.wikipedia.org/w/index.php?title=Norwegian_phonology&action=raw, read 2026-12-09 [V, secondary].

### `sj-and-kj-sounds`
- **Form:** The sh-sound spelt *sj*, *skj*, and *sk* before *i*, *y* (and *ei*, *øy*); the kj-sound spelt *kj*, *tj*, and *k* before *i*, *y* (and *ei*, *øy*) [I]. Many younger speakers merge them; the merger is accepted.
- **Use:** Spelling-to-sound rules for reading aloud and spelling from dictation. [I]
- **Pitfalls:** en, es, pt-BR and fr speakers read *k* and *sk* before *i* as hard *k* and *sk*. es and pt-BR speakers lack the kj-sound. zh-Hans speakers map *kj* to pinyin *x* (close) [I].
- **Teach and prove:** Items: listen-and-choose, spelling from audio, Say-it with feedback. Practice by listening and spelling items; merger not penalised; feedback only, not counted for level-up (D8).
- **Sources:** Kristoffersen (2000) [I].

### `sound-spelling-patterns`
- **Form:** Silent *h* before *v* and *j* (*hv-*, *hj-*); silent final *d* after vowels and in *-ld*, *-nd*; silent *t* in the pronoun *det* and in the definite neuter suffix *-et* (*huset*), while the indefinite article *et* keeps its *t*; *g* before *i*, *y* in some words pronounced as *j*; *-ig* pronounced without *g*. [I]
- **Use:** Reading aloud and recognising written forms of spoken words. [I]
- **Pitfalls:** All learners pronounce the silent letters; en speakers apply English values. hi and zh-Hans speakers pronounce every letter of the spelling. [I]
- **Teach and prove:** Items: listen-and-choose the spelling, dictation, read-aloud with feedback. Practice by dictation and listening; feedback only, not counted for level-up (D8).
- **Sources:** Kristoffersen (2000) [I]; Språkrådet spelling [I].

### `high-frequency-spoken-forms`
- **Form:** Spoken forms of the commonest words: *jeg* (often like *jæ*), *meg*/*deg* (like *mæi*/*dæi*), *det* (like *de*), *hva* (like *va*), *ikke* (often reduced in fast speech), *noe*, *og* and *å* (both like *å*) [I].
- **Use:** Recognising real speech from day one. [I]
- **Pitfalls:** Learners pronounce spelling forms (understood but stiff) and fail to recognise the spoken forms in fast speech. [I]
- **Teach and prove:** Items: listen-and-choose, written-to-audio matching. Recognition counts; spelling forms accepted in production.
- **Sources:** Kristoffersen (2000) [I]; spoken corpus check *(judgement)* [V-doc: docs/curriculum/nb.md §3].

### `r-sound`
- **Form:** Eastern *r* is a tap or trill at the alveolar ridge; Western and Southern speakers use a uvular *r*; both accepted. [I]
- **Use:** Feedback only; *r* also triggers retroflexes in the East. [I]
- **Pitfalls:** es and pt-BR speakers have a tap (positive transfer); fr speakers' uvular *r* matches the Western variant (accepted). en speakers use an approximant; zh-Hans speakers use the pinyin *r*. [I]
- **Teach and prove:** Say-it with feedback only; not scored.
- **Sources:** Kristoffersen (2000) [I].

### `word-stress-first-syllable`
- **Form:** Stress on the first syllable of native words; prefixes *be-* and *for-* are unstressed; many loans keep final or later stress (*-ere* verbs, *-sjon* nouns stress the suffix) [I].
- **Use:** Stress placement is part of intelligibility. [I]
- **Pitfalls:** fr speakers stress the last syllable; es and pt-BR speakers stress the penultimate. en speakers stress loans on the English syllable. [I]
- **Teach and prove:** Items: tap-the-stressed-syllable, Say-it with stress feedback. Practice by a listening item; feedback only, not counted for level-up (D8).
- **Sources:** Kristoffersen (2000) [I].

### `alphabet-and-spelling-aloud`
- **Form:** 29 letters including *æ*, *ø*, *å* at the end; letter names; symbols for email (*krøllalfa* for @, *punktum* for dot) [I].
- **Use:** Spelling names, addresses and email on the phone. [I]
- **Pitfalls:** All learners misplace *æ*, *ø*, *å* in alphabetical order; en speakers use English letter names (*e*, *i*, *y*). [I]
- **Teach and prove:** Items: listen-and-type letters, multiple choice from spelled-aloud audio, Say-it spelling a name as practice. Proof is by typed or choice items, not by transcript match of spelled letters (recognisers transcribe them poorly [V-doc: docs/curriculum/phonology/nb.md]). Feedback only; not counted for level-up (D8).
- **Sources:** Alphabet order [I]; email symbol names [I].

### `question-intonation`
- **Form:** Questions are marked by word order (verb first, *hv*-words) and tags (*ikke sant*, *eller*), not by pitch. Melodies differ by dialect: Eastern phrases end with a phrase-accent rise and little or no final fall (WP-NP [V, secondary, via docs/curriculum/phonology/nb.md]); how Western and Northern phrases end is [I] and is not stated in content until checked (map §6).
- **Use:** Pitch alone is a weak cue for questions. [I]
- **Pitfalls:** en, es, pt-BR and fr speakers rely on rising intonation with statement order; learners misread a phrase-final rise in a statement as a question [I].
- **Teach and prove:** Recognition: listen-and-choose question or statement; production is feedback only.
- **Sources:** Kristoffersen (2000) [I]; WP-NP [V, secondary, via docs/curriculum/phonology/nb.md].

### `introducing-yourself`
- **Form:** Chunks for name, origin, home, age, job and languages: *jeg heter*, *jeg kommer fra*, *jeg bor i*, *jeg er ... år*, *jeg jobber som*, *jeg snakker*; and question frames *hva heter du*, *hvor kommer du fra*. [I]
- **Use:** First meetings; reciprocal questions are expected. [I]
- **Pitfalls:** en speakers say *mitt navn er* (calque) instead of *jeg heter*. es, pt-BR and fr speakers use *ha* for age. *jobber som* + bare job title (no article). [I]
- **Teach and prove:** Items: Say-it scene target (introduce yourself), typed fill-blank, listen-and-choose. One productive use = a complete self-introduction chunk produced.
- **Sources:** CEFR (as French D3) [V-doc: docs/curriculum/can-do.md §2].

### `likes-and-dislikes`
- **Form:** *liker* + noun or *å* + verb; *gjerne* (gladly); *liker ikke*; *elsker*; *synes ... er* for evaluations. [I]
- **Use:** Expressing preferences; *gjerne* softens and expresses willingness. [I]
- **Pitfalls:** en, es and pt-BR speakers omit *å* (*like* + verb). es and pt-BR speakers calque *gustar* with the thing as subject. [I]
- **Teach and prove:** Items: Say-it, typed fill-blank, choose. One productive use = a like or dislike stated correctly.
- **Sources:** CEFR (as French D3) [V-doc: docs/curriculum/can-do.md §2].

### `everyday-transactions`
- **Form:** Ordering chunks (*kan jeg få*, *jeg vil gjerne ha*), price questions (*hva koster*), payment words (*kort*, *Vipps* as a brand) [I], *takk*.
- **Use:** Shops, cafés and kiosks, where card and mobile payment are the norm. [I]
- **Pitfalls:** en speakers search for "please"; the polite work is done by *kan jeg få* and *takk*. Learners use the imperative. [I]
- **Teach and prove:** Items: scene target (order and pay), Say-it, listen-and-choose prices. One productive use = a completed order with a polite frame.
- **Sources:** CEFR [V-doc: docs/curriculum/can-do.md]; HK-dir A1 [I]; card norm [I].

### `simple-online-posts`
- **Form:** Short past-tense statements (*var*, *hadde*), reactions (*så fint*, *gratulerer*), and form labels (*navn*, *adresse*, *fødselsnummer*, *postnummer*). [I]
- **Use:** Posting about what you did; filling Norwegian forms. [I]
- **Pitfalls:** Learners confuse *fødselsnummer* (11-digit national identity number) with a date of birth [I]. en speakers capitalise nouns in labels.
- **Teach and prove:** Items: form fill, typed short post, choose reactions. One productive use = a correctly filled form or a short post with a past form.
- **Sources:** CEFR (as French D9) [V-doc: docs/curriculum/can-do.md §2]; *fødselsnummer* format [I].

### `relaying-simple-information`
- **Form:** Single items: names, numbers, prices, times and places, with prepositions. [I]
- **Use:** Passing on information from signs or people. [I]
- **Pitfalls:** Number and *halv* time errors; preposition choice. [I]
- **Teach and prove:** Items: listen-and-relay (type the number/time), Say-it. One productive use = information relayed accurately.
- **Sources:** CEFR (as French D9) [V-doc: docs/curriculum/can-do.md §2].

### `greetings-politeness`
- **Form:** *hei*, *hallo*, *heisann*, *god morgen*, *god dag* (formal), *god kveld*, *ha det* (bye), *hvordan går det*, *takk*, *unnskyld*. [I]
- **Use:** *hei* works with everyone; *ha det* closes most exchanges. [I]
- **Pitfalls:** en and es speakers over-use *god dag* (sounds formal). Learners answer *hvordan går det* with long explanations. [I]
- **Teach and prove:** Items: scene target (greet and leave), listen-and-choose. One productive use = an appropriate greeting or leave-taking produced.
- **Sources:** CEFR [V-doc: docs/curriculum/can-do.md]; spoken-usage [I].

### `du-as-default`
- **Form:** *du*, *deg*, *din* with everyone; formal *De* recognised only. [I]
- **Use:** First names and *du* are normal with teachers, doctors and managers. [I]
- **Pitfalls:** es, pt-BR, fr and hi speakers look for formal address; hi speakers have three levels; en speakers add titles (*herr*, *fru*) where Norwegians use first names. Using *De* sounds old-fashioned [I].
- **Teach and prove:** Scene with a doctor, teacher or official: the learner addresses the person with *du* and the first name or a neutral frame, without English-style titles; distractors use *De* or *herr*/*fru*. One productive use = a correct, untitled *du* address produced in such a scene.
- **Sources:** Språkrådet [I]; NRG [I].

### `takk-routines`
- **Form:** *takk for maten*, *takk for sist*, *takk for i dag*, answers *vel bekomme*, *takk i like måte*, *bare hyggelig*. [I]
- **Use:** Expected thanks after a meal, at the next meeting, at the end of the day. [I]
- **Pitfalls:** All learners omit *takk for sist* (no equivalent). en speakers want a "please" word. [I]
- **Teach and prove:** Items: choose the routine for a situation, scene target. One productive use = an appropriate *takk* routine produced.
- **Sources:** Cultural note [I].

## A2

### `past-tense-weak`
- **Form:** Four weak classes: *-et* or *-a* (*kaste*: *kastet*/*kasta*, participle the same); *-te* (*spise*: *spiste*, *spist*); *-de* (*leve*: *levde*, *levd*); *-dde* after a stressed vowel (*bo*: *bodde*, *bodd*) [V Bokmålsordboka, https://ord.uib.no/bm/article/28932.json, /56144.json, /35002.json, /6740.json, read 2026-12-09]. Both *-et* and *-a* are official in the first class [V Bokmålsordboka, https://ord.uib.no/bm/article/28932.json, read 2026-12-09]; Okiri content uses *-et* and grades both as correct [V-doc: docs/curriculum/nb.md, Variety and orthography].
- **Use:** The regular past for most verbs; which class a verb takes is partly predictable from the stem (a stem in a single consonant after a long vowel often *-te*; in *-v*, *-g* often *-de*) but is learnt with the verb. [I]
- **Pitfalls:** Learners over-apply one class (*-et* everywhere). en speakers add *-ed*-like *-et* to strong verbs. es, pt-BR and fr speakers expect person endings. Writing *-a* is never wrong and must not be marked so. [I]
- **Teach and prove:** Class tables with frequent members. Items: transform present to past, typed fill-blank, choose-the-form. One productive use = a correctly formed weak past (any official ending) typed or said.
- **Sources:** NRG, weak verbs [I]; forms checked in Bokmålsordboka: *kaste* (kastet/kasta), *spise* (spiste, spist), *leve* (levde, levd), *bo* (bodde, bodd) [V, https://ord.uib.no/bm/article/28932.json, /56144.json, /35002.json, /6740.json, read 2026-12-09].

### `past-tense-strong`
- **Form:** Vowel-change and irregular verbs learnt as triples (infinitive, past, participle): *gå* *gikk* *gått*; *se* *så* *sett*; *komme* *kom* *kommet*; *ta* *tok* *tatt*; *få* *fikk* *fått*; *si* *sa* *sagt*; *gjøre* *gjorde* *gjort*; *gi* *ga*/*gav* *gitt*; *bli* *ble*/*blei* *blitt*; *dra* *dro*/*drog* *dratt*/*dradd*; *ligge* *lå* *ligget*; *sitte* *satt* *sittet*; *legge* *la* *lagt*; *vite* *visste* *visst* [V Bokmålsordboka, https://ord.uib.no/bm/article/21740.json, /50315.json, /30960.json, /59502.json, /18820.json, /51264.json, /20054.json, /19580.json, /6390.json, /10697.json, /35113.json, /51758.json, /34290.json, /68826.json, read 2026-12-09].
- **Use:** Strong pasts are few but among the most frequent verbs; they are ranked by frequency and learnt in sets. [I]
- **Pitfalls:** All learners regularise (*gået*-type forms). en speakers transfer English irregulars that look alike but differ. Forms with two official variants (*ga*/*gav*, *ble*/*blei*) must both be accepted. [I]
- **Teach and prove:** Frequency-ranked sets of five to eight verbs. Items: typed fill-blank, transform, choose-the-form, Say-it narration. One productive use = a correctly formed strong past or participle produced.
- **Sources:** NRG, strong verbs [I]; all forms listed checked in Bokmålsordboka [V, https://ord.uib.no/bm/article/21740.json, /50315.json, /30960.json, /59502.json, /18820.json, /51264.json, /20054.json, /19580.json, /6390.json, /10697.json, /35113.json, /51758.json, /34290.json, /68826.json, read 2026-12-09].

### `present-perfect`
- **Form:** *har* plus perfect participle (*har spist*, *har bodd*, *har gått*; the participles *spist*, *bodd*, *gått* [V Bokmålsordboka, https://ord.uib.no/bm/article/56144.json, /6740.json, /21740.json, read 2026-12-09]). With some verbs of movement and change of state (*komme*, *gå*, *bli*, *reise*) *er* is an alternative auxiliary; *har* is always accepted. [I]
- **Use:** Experience, result relevant now, and continuing states with *siden* or *i* (`time-expressions`). [I]
- **Pitfalls:** fr speakers over-use *er* (from *être* verbs). es and pt-BR speakers choose wrongly between past and perfect (`preterite-vs-perfect`). Participle forms of strong verbs are often regularised. [I]
- **Teach and prove:** Items: transform past to perfect, typed fill-blank, Say-it experience questions. One productive use = a correct auxiliary plus participle produced.
- **Sources:** NRG, perfect tense [I]; participles checked in Bokmålsordboka (as `past-tense-strong`) [V, https://ord.uib.no/bm/article/6390.json, /30960.json, read 2026-12-09].

### `preterite-vs-perfect`
- **Form:** Past (*spiste*) versus perfect (*har spist*). [I]
- **Use:** Past for a finished time (with *i går*, *i fjor*, a date); perfect for experience, present relevance or no time stated; much as in English. [I]
- **Pitfalls:** pt-BR speakers read the perfect as repeated or ongoing action (the Portuguese compound perfect), so they avoid it. es (Peninsular) and fr speakers use the perfect with finished times (the *passé composé* habit). en speakers transfer correctly (positive). zh-Hans speakers mark neither. [I]
- **Teach and prove:** Items: choose past or perfect by time word, typed fill-blank, Say-it. One productive use = the correct tense chosen in a produced clause with a time cue.
- **Sources:** NRG [I]; contrast notes [V-doc: docs/curriculum/nb.md §5].

### `future-expressions`
- **Form:** Present tense plus a time word (default); *skal* plus infinitive (plans, arrangements); *vil* (intention, and prediction in writing); *kommer til å* plus infinitive (prediction). [I]
- **Use:** *skal* is the everyday "going to"; *kommer til å* for what will happen independent of will. [I]
- **Pitfalls:** en speakers use *vil* for every future ("will"). All learners forget *å* after *kommer til*. es and pt-BR speakers calque *ir a* with *går*. [I]
- **Teach and prove:** Items: choose the future form by situation, typed fill-blank, Say-it plans. One productive use = a future expression correctly formed.
- **Sources:** NRG, future reference [I].

### `double-definiteness`
- **Form:** Front article *den* (masculine/feminine), *det* (neuter), *de* (plural), plus adjective in *-e*, plus noun with its definite ending. *liten* becomes *lille* (or *vesle*) in the definite singular and *små* in the plural [V Bokmålsordboka, https://ord.uib.no/bm/article/35408.json, read 2026-12-09]. The front-article pattern itself is [I].
- **Use:** Any definite noun with an adjective. The front article may be dropped in fixed names and some set phrases (recognised). Frequent words break the three-slot pattern: *hele* takes the definite noun with no front article [I]; *neste* and *forrige* take the bare noun (*neste uke*, *forrige uke*: Bokmålsordboka [V, https://ord.uib.no/bm/article/40705.json, read 2026-12-09], [V, https://ord.uib.no/bm/article/16748.json, read 2026-12-09]); *samme* takes either the bare or the definite noun, with or without *den* (Bokmålsordboka [V, https://ord.uib.no/bm/article/49935.json, read 2026-12-09]); *selve* takes the definite noun [I]. The demonstratives *denne*, *dette*, *disse* take the definite noun (`demonstratives-spoken`; Bokmålsordboka [V, https://ord.uib.no/bm/article/9740.json, read 2026-12-09]).
- **Pitfalls:** Learners who know Danish or Swedish drop the noun ending (Danish) or the front article; en, es, pt-BR and fr speakers use only one marker. zh-Hans and hi speakers omit both. Learners drilled on the three slots over-apply them to *hele*, *neste*, *forrige* and *samme* [I].
- **Teach and prove:** Three-slot pattern (article, adjective, noun). Items: transform indefinite to definite with an adjective, typed fill-blank, choose-the-form. One productive use = all three markers correctly produced, or the correct exception pattern after *hele*, *neste*, *forrige*, *samme* or *selve*.
- **Sources:** NRG, definite noun phrases [I]; *liten* definite *lille*/*vesle*, plural *små* in Bokmålsordboka [V, https://ord.uib.no/bm/article/35408.json, read 2026-12-09].

### `comparative-superlative`
- **Form:** *-ere*, *-est* (*billig*, *billigere*, *billigst* [V Bokmålsordboka, https://ord.uib.no/bm/article/5977.json, read 2026-12-09]); *mer*, *mest* with long adjectives and participles [I]; irregulars *god* *bedre* *best*, *gammel* *eldre* *eldst*, *ung* *yngre* *yngst*, *stor* *større* *størst*, *lang* *lengre* *lengst*, *liten* *mindre* *minst*, *mye* *mer* *mest*, *mange* *flere* *flest* [V Bokmålsordboka, https://ord.uib.no/bm/article/20435.json, /18979.json, /64476.json, /57372.json, /33770.json, /35408.json, /39680.json, /36844.json, read 2026-12-09]; *enn* for "than" [I]. Definite superlative adds *-e* (*beste* [V Bokmålsordboka, https://ord.uib.no/bm/article/20435.json, read 2026-12-09]).
- **Use:** Comparing things and people; *som* for equality with *like*. [I]
- **Pitfalls:** en speakers use *mer* with short adjectives. es, pt-BR and fr speakers use *mer* everywhere (from *más*/*mais*/*plus*). Learners use *som* or *enn* the wrong way round. [I]
- **Teach and prove:** Items: transform, typed fill-blank, compare two pictures. One productive use = a correct comparative or superlative form produced.
- **Sources:** NRG, comparison [I]; irregular forms checked in Bokmålsordboka [V, https://ord.uib.no/bm/article/20435.json, /18979.json, /64476.json, /57372.json, /33770.json, /35408.json, /39680.json, /36844.json, /5977.json, read 2026-12-09].

### `subordinate-clause-order`
- **Form:** Subordinators *at*, *fordi*, *hvis*, *når*, *om*, *som*, *da*, *selv om*; subordinate clauses keep subject before verb, with no inversion. A subordinate clause placed first counts as element one, so the main clause inverts. [I]
- **Use:** Reasons, conditions, reported content. [I]
- **Pitfalls:** Learners invert in subordinate clauses after learning V2. en speakers forget main-clause inversion after a fronted subordinate clause. hi speakers put the verb at the end. [I]
- **Teach and prove:** Items: drag-to-order, transform (join two clauses), typed fill-blank. One productive use = a correctly ordered subordinate plus main clause pair.
- **Sources:** NRG, subordinate clauses [I].

### `sentence-adverbial-placement`
- **Form:** Sentence adverbials *ikke*, *alltid*, *aldri*, *også*, *nok*, *ofte*, *bare*: after the finite verb in a main clause; before the finite verb in a subordinate clause. [I]
- **Use:** The subordinate position is the main word-order test of A2. [I]
- **Pitfalls:** en speakers put *ikke* and *alltid* before the verb in main clauses (English adverb position) and after it in subordinate clauses — exactly reversed. es, pt-BR and fr speakers place negation before the verb in all clauses. [I]
- **Teach and prove:** Items: drag-to-order, transform main to subordinate clause, typed fill-blank. One productive use = a correctly placed adverbial in a subordinate clause.
- **Sources:** NRG, adverbial placement [I]; contrast notes [V-doc: docs/curriculum/nb.md §5].

### `particle-verbs`
- **Form:** Verb plus stressed particle (*stå opp*, *finne ut*, *komme inn*, *slå av*, *ta på*). With a noun object the particle usually comes before the object; with an unstressed pronoun object, after it. [I]
- **Use:** Very frequent in speech; the meaning is often not the sum of the parts. [I]
- **Pitfalls:** es, pt-BR, fr, hi and zh-Hans speakers drop the particle or treat it as a preposition. en speakers transfer well (phrasal verbs) but misplace the pronoun. Stress on the particle is a pronunciation cue learners miss. [I]
- **Teach and prove:** Items: choose-the-particle, drag-to-order with pronoun objects, Say-it routines. One productive use = a particle verb correct in meaning and order.
- **Sources:** NRG, particle verbs [I].

### `reflexive-verbs`
- **Form:** Reflexive pronouns *meg*, *deg*, *seg*, *oss*, *dere*, *seg*; *seg* for third person singular and plural. Verbs reflexive in Norwegian: *sette seg*, *glede seg*, *skynde seg*, *føle seg*, *kle på seg*. [I]
- **Use:** The reflexive pronoun follows the finite verb, after an inverted subject. [I]
- **Pitfalls:** en speakers drop the reflexive (no English equivalent). es, pt-BR and fr speakers have reflexives (positive transfer) but put the pronoun before the verb. Using *ham*/*henne* for *seg* is common. [I]
- **Teach and prove:** Items: typed fill-blank, choose the pronoun, Say-it daily routine. One productive use = a correct reflexive pronoun in place.
- **Sources:** NRG, reflexive pronouns [I].

### `reflexive-possessive-sin`
- **Form:** *sin*, *si*, *sitt*, *sine* (agreeing with the thing owned) refer back to a third-person subject of the same clause; *hans*, *hennes*, *deres* refer to someone else. [I]
- **Use:** Distinguishes "his own" from "another man's"; never part of the subject itself. [I]
- **Pitfalls:** en, es, pt-BR and fr speakers use *hans*/*hennes* for both (one possessive in their language). hi speakers have *apnā* (a positive transfer) [I]. zh-Hans speakers drop possessives. Using *sin* inside the subject is a common over-correction.
- **Teach and prove:** Items: choose *sin* or *hans* with a picture, typed fill-blank. One productive use = a correct choice and agreement of *sin/si/sitt/sine*.
- **Sources:** NRG, reflexive possessive [I]; Hindi *apnā* [I].

### `s-verbs`
- **Form:** Verbs always in *-s*: *synes* (also *syns*), *finnes* (also *fins*), *lykkes*, *trives*; reciprocal *møtes*, *sees*; past *syntes*, *fantes*, *lyktes*, *møttes* [V Bokmålsordboka, https://ord.uib.no/bm/article/59064.json, /14771.json, /36242.json, /62329.json, /39922.json, /50315.json, read 2026-12-09].
- **Use:** *synes* for opinion from experience, *tror* for belief or guess, *mener* for a considered position. [I]
- **Pitfalls:** en speakers use *tenker* for "think" (opinion). Learners drop the *-s*. Confusing *synes* and *tror* is common for all. [I]
- **Teach and prove:** Items: choose *synes*/*tror*/*mener*, typed fill-blank, transform tense. One productive use = a correct *s*-verb form in context.
- **Sources:** NRG [I]; forms checked in Bokmålsordboka: *synes*, *finnes*, *lykkes*, *møtes* [V, https://ord.uib.no/bm/article/59064.json, /14771.json, /36242.json, /39922.json, read 2026-12-09]; *trives* [V, https://ord.uib.no/bm/article/62329.json, read 2026-12-09].

### `demonstratives-spoken`
- **Form:** Speech: *den her*, *det her*, *de her* (this/these) and *den der*, *det der*, *de der* (that/those), with a definite noun. Writing: *denne*, *dette*, *disse* with the definite noun (*denne kniven*, *denne gangen* in Bokmålsordboka [V, https://ord.uib.no/bm/article/9740.json, read 2026-12-09]; corrected 9 December 2026, an earlier version said "indefinite-looking"); *den*, *det*, *de* plus definite noun for "that".
- **Use:** Pointing and referring back; the spoken forms are the everyday default. [I]
- **Pitfalls:** All learners forget the definite ending with *den her* and with *denne*; learners who know Danish or written Swedish use the bare noun after *denne* [I]. en speakers map this/that one-to-one and miss the definite ending; zh-Hans speakers (*zhè*/*nà* + classifier) and hi speakers (*yah*/*vah*) have no ending to add [I]. Using the spoken forms in formal writing.
- **Teach and prove:** Items: choose-the-form by register, typed fill-blank. One productive use = a correct demonstrative with the right noun form.
- **Sources:** NRG, demonstratives [I]; spoken usage [I].


### `possession-with-til`
- **Form:** Genitive *-s* added directly to names and nouns, with no apostrophe (an apostrophe only after a final *s*, *x* or *z*) [I]; the noun owned has no definite ending after an *-s* genitive. Spoken pattern: definite noun plus *til* plus owner (noun or pronoun).
- **Use:** The *til* pattern is the everyday spoken possessive with people and pets; the *-s* genitive dominates in writing and with names in all registers. [I]
- **Pitfalls:** en speakers add an apostrophe before *-s* and keep the definite ending after the genitive. es, pt-BR and fr speakers use *av* (calque of *de*) instead of *til*. zh-Hans speakers put the owner first without any marker. [I]
- **Teach and prove:** Items: transform between the *-s* and *til* patterns, typed fill-blank, choose-the-form by register. One productive use = a correct *-s* genitive (no apostrophe, no double definite) or a correct *til* possessive.
- **Sources:** NRG, genitive [I]; Språkrådet apostrophe rule [I]; spoken frequency to verify against NoTa-Oslo [V-doc: docs/curriculum/nb.md §6].

### `man-and-indefinite-pronouns`
- **Form:** *man* (general subject; object form *en*); *noen* (someone, some, any with plurals), *noe* (something, some, any with mass nouns), *ingen*, *ingenting*, *alle*, *alt*. [I]
- **Use:** *man* appears on signs, in instructions and formal writing; speech prefers generic *du*. *noen* and *noe* also serve as "any" in questions and negatives (*ikke noen*, *ikke noe*). [I]
- **Pitfalls:** en speakers confuse *noen* (persons, plurals) and *noe* (things, mass). fr speakers transfer *on* well but use *man* in speech where Norwegians say *vi* or *du*. Using *man* as an object form is a common error for all. [I]
- **Teach and prove:** Items: choose-the-pronoun, typed fill-blank, read-a-sign comprehension. One productive use = a correct indefinite pronoun in a typed or spoken item.
- **Sources:** NRG, indefinite pronouns [I].

### `adverbs-of-motion-and-place`
- **Form:** Pairs with a movement form and a location form: *hjem*/*hjemme*, *ut*/*ute*, *inn*/*inne*, *opp*/*oppe*, *ned*/*nede*, *bort*/*borte*, *fram*/*framme*. [I]
- **Use:** The movement form goes with verbs of motion (going, coming, travelling, running); the location form with being, staying and doing something at a place. [I]
- **Pitfalls:** All learners use one form for both; en speakers confuse *hjem* and *hjemme* because English uses "home" for both. es, pt-BR and fr speakers add a preposition (*til hjemme*-type errors). [I]
- **Teach and prove:** Items: choose the form after a verb (motion or location picture), typed fill-blank. One productive use = the correct member of a pair produced.
- **Sources:** NRG, adverbs of place [I].

### `time-expressions`
- **Form:** *for* period *siden* (ago); *i* plus period (duration: for); *om* plus period (in, ahead); *på* plus period (time taken, and duration with a negation); *siden* plus point in time (since), usually with the perfect. [I]
- **Use:** Locating events relative to now and measuring time. [I]
- **Pitfalls:** en speakers use *for* for duration (calque of "for two years") and *i* for "in two days" (should be *om*). es and pt-BR speakers calque *hace*/*há*. fr speakers confuse *om* and *i* (*dans*/*pendant*/*en*). [I]
- **Teach and prove:** Items: choose-the-preposition with a timeline picture, typed fill-blank. One productive use = a correct time preposition in context.
- **Sources:** NRG, temporal prepositions [I].

### `modal-past-and-polite-forms`
- **Form:** Past modals *kunne*, *ville*, *skulle*, *måtte*, *burde* (same as their infinitives) [V Bokmålsordboka, https://ord.uib.no/bm/article/32751.json, /68339.json, /53801.json, /40055.json, /8158.json, read 2026-12-09]; polite chunks *kunne du*, *kunne jeg få*, and the ordering formula labelled as *skulle* + *gjerne* + perfect infinitive (*hatt*) [I].
- **Use:** Past ability, intention, plans and obligation; the past forms also soften requests in the present. [I]
- **Pitfalls:** en speakers use *vil* for "would". All learners add *å* after the modal. Learners read *skulle* only as "should" and miss its "was going to" meaning. [I]
- **Teach and prove:** Items: typed fill-blank, transform a bare imperative into a polite request, scene target in a shop. One productive use = a polite past-modal request produced.
- **Sources:** NRG, modals [I]; forms in Bokmålsordboka (*kunne* past *kunne*; *burde* present *bør*, past *burde*) [V, https://ord.uib.no/bm/article/32751.json, /8158.json, read 2026-12-09].

### `relative-clauses-som`
- **Form:** *som* for subject and object; omitted when it is the object; a preposition is placed at the end of the relative clause; *hvem som* and *hva som* in indirect questions are recognised at A2 and taught at B1 (`indirect-questions-and-speech`). [I]
- **Use:** Describing people and things; relative clauses have subordinate word order (adverbials before the verb). [I]
- **Pitfalls:** es, pt-BR and fr speakers put the preposition before the relative word (*på som*-type errors). Learners omit subject *som*, which is not allowed. en speakers transfer *who/which* choices as *hvem*/*hva*. zh-Hans speakers put the modifying clause before the noun (with *de*) and must learn the noun-first order [I]; hi speakers use the correlative *jo … vo* pattern and must replace it with one *som* after the noun [I].
- **Teach and prove:** Items: join two clauses, typed fill-blank, choose *som* or nothing. One productive use = a correct relative clause with *som* (or correct omission).
- **Sources:** NRG, relative clauses [I].

### `progressive-and-habitual`
- **Form:** No progressive verb form. Ongoing action: plain present; *holder på med å* plus infinitive; posture verb plus *og* plus verb (*sitter og*, *står og*, *ligger og*), both verbs in the same tense. Habit: *pleier å* (present), *pleide å* (past); the habitual *pleie* has only the past *pleide* (participle *pleid*); the pasts *pleiet*/*pleia* belong to *pleie* "to nurse, care for" and are wrong here (Bokmålsordboka [V, https://ord.uib.no/bm/article/45231.json, read 2026-12-09] and https://ord.uib.no/bm/article/45230.json, read 2026-12-09).
- **Use:** The posture-verb pattern is very frequent in speech and describes what someone is doing at the moment; *pleier å* marks usual behaviour. [I]
- **Pitfalls:** en speakers construct *er* plus verb for "is eating". Learners mix tenses in the posture pattern. es and pt-BR speakers calque *estar* + gerund. zh-Hans speakers handle the aspect idea (*zài*) but not the form. [I]
- **Teach and prove:** Items: describe a picture (scene target), typed fill-blank, transform tense of the pair. One productive use = a correct posture-verb or *holder på med* construction, or *pleier å*.
- **Sources:** NRG, aspect [I]; habitual *pleie* past form in Bokmålsordboka [V, https://ord.uib.no/bm/article/45231.json, read 2026-12-09].

### `posture-verbs-for-location`
- **Form:** *står* (upright), *ligger* (flat, and for towns and buildings), *sitter* (fixed in place, attached), *henger*; also after *det* in existential sentences. [I]
- **Use:** Stating where things are is more natural with posture verbs than with *er*. [I]
- **Pitfalls:** en, es, pt-BR, fr, hi and zh-Hans speakers all use *er* by default (understood but unidiomatic). Confusion with the transitive pairs *legge*, *sette* (`confusable-verbs`, B1). [I]
- **Teach and prove:** Items: describe where things are in a picture, choose-the-verb. One productive use = an apt posture verb chosen for location.
- **Sources:** NRG, posture verbs [I].

### `bare-nouns-without-article`
- **Form:** No article with professions, nationalities and religions after *være* and *bli*, and with possessions or activities named as a type (*har bil*, *tar buss*-type chunks). [I]
- **Use:** The bare noun names a category, not an individual. [I]
- **Pitfalls:** en speakers add *en* (calque of "a teacher"); es, pt-BR and fr speakers drop articles elsewhere where Norwegian needs them (generalising from their own bare-noun rules); zh-Hans and hi speakers omit articles across the board. [I]
- **Teach and prove:** Items: choose article or none, typed fill-blank. One productive use = a correct bare noun (or required article) in context.
- **Sources:** NRG, bare nouns [I].

### `adverbs-from-adjectives`
- **Form:** The neuter *-t* form of an adjective works as an adverb of manner (*godt*, *fint*, *pent*); adjectives in *-ig* stay unchanged; degree words *veldig*, *ganske*, *litt*, *altfor*, *så*; spoken intensifiers (*kjempe-* as a prefix, *skikkelig*) recognised. [I]
- **Use:** Describing how something is done; *godt* versus *bra* (both "well"). [I]
- **Pitfalls:** en speakers look for an *-ly* equivalent and use the base form. Learners add *-t* to *-ig* adjectives. [I]
- **Teach and prove:** Items: transform adjective to adverb, typed fill-blank. One productive use = a correct adverb form.
- **Sources:** NRG, adverbs [I].

### `quantity-words`
- **Form:** *mye*, *lite* with mass nouns; *mange*, *få* with plurals; comparatives *mer*, *flere* (or *fler*), *færre* [V Bokmålsordboka, https://ord.uib.no/bm/article/39680.json, /36844.json, /18819.json, read 2026-12-09]; *litt*; measure phrases without a word for "of" (*en kopp kaffe*, *en kilo epler*). [I]
- **Use:** Shopping, cooking and quantities. [I]
- **Pitfalls:** en speakers confuse *mye*/*mange* and *mer*/*flere*. es, pt-BR and fr speakers insert *av* in measure phrases (calque of *de*). *få* (few) is a homograph of the verb *få*. [I]
- **Teach and prove:** Items: choose-the-word by noun type, typed fill-blank, shopping scene. One productive use = a correct quantity word with the right noun type.
- **Sources:** NRG, quantifiers [I]; *mange* (flere/fler, flest), *få* (færre, færrest), *mye* (mer, mest) in Bokmålsordboka [V, https://ord.uib.no/bm/article/36844.json, /18819.json, /39680.json, read 2026-12-09].

### `necessity-and-trenger-ikke`
- **Form:** *må ikke* = must not (prohibition); *trenger ikke* (*å*) = need not; *være nødt til å*, *ha behov for*; *lov* (allowed) and *ikke lov* on signs and in rules. [I]
- **Use:** Rules, obligations and permission. [I]
- **Pitfalls:** en speakers read *må ikke* as "don't have to" (calque of "must"/"have to"); es and pt-BR speakers use *må ikke* for "no hace falta" / "não precisa". Learners omit *å* after *trenger ikke* or add it after *må*. [I]
- **Teach and prove:** Items: choose *må ikke* or *trenger ikke* from a sign or rule, typed fill-blank. One productive use = the right form for prohibition versus no obligation.
- **Sources:** NRG, modals [I]; *trenge* in Bokmålsordboka [V, https://ord.uib.no/bm/article/62120.json, read 2026-12-09].

### `bli-become`
- **Form:** *bli* (present *blir*, past *ble*, participle *blitt*; Bokmålsordboka [V, https://ord.uib.no/bm/article/6390.json, read 2026-12-09]) as a full verb: change of state (*bli* + adjective or noun), a future state (*blir* + adjective or noun for "will be"), weather and results; adjectives after *bli* agree with the subject as after *være* [I].
- **Use:** *være* states how something is; *bli* says that it changes or will be so. *blir* is the everyday way to say "will be" about a state or event [I]. *bli* is also the passive auxiliary (`bli-passive`, B1) and can be the perfect auxiliary (`present-perfect`); those uses are taught there.
- **Pitfalls:** en speakers use *være* for "get" and "become" and *vil være* for "will be" [I]. es and pt-BR speakers spread one state verb over several Norwegian choices (*ponerse*, *hacerse*, *ficar*, *tornar-se*) and fall back on *være* [I]. fr speakers keep *bli* for lasting change only (*devenir*) and use *være* for a future state [I]. hi speakers (*ho jānā*, *ban-nā*) and zh-Hans speakers (*biàn*, *chéng*, or no verb) often leave the change unmarked [I]. All learners forget agreement after *bli* [I].
- **Teach and prove:** Items: choose *er* or *blir* from a timeline or before-and-after picture, typed fill-blank with agreement, Say-it about tomorrow's weather. One productive use = *bli* or *blir* correctly chosen over *være* for a change or future state, with correct agreement.
- **Sources:** NRG, copula verbs [I]; *bli* forms in Bokmålsordboka [V, https://ord.uib.no/bm/article/6390.json, read 2026-12-09].

### `da-vs-naar`
- **Form:** *da* (when) for a single event or period in the past; *når* (when) for repeated events in any tense and for the present and future. *da* is also an adverb (then) and a modal particle (`modal-particles`). [I]
- **Use:** Temporal clauses; the choice depends on single versus repeated and past versus non-past. [I]
- **Pitfalls:** en speakers (one "when"), es and pt-BR speakers (*cuando*/*quando*), fr speakers (*quand*) and hi speakers (*jab*) all pick one word for both; *når* for a single past event is the typical error. Learners mix up *da* the conjunction and *da* the particle. [I]
- **Teach and prove:** Items: choose *da* or *når* with a timeline cue, typed fill-blank, transform. One productive use = the correct word chosen in a produced time clause.
- **Sources:** NRG, temporal subordinators [I]; re-levelled from B1 to A2 on 9 December 2026 so that it precedes A2 past narration (`telling-what-you-did`) [V-doc: docs/curriculum/reviews/nb.md].

### `shopping-money-vocab`
- **Form:** Shops, quantities, offers (*tilbud*), bottle deposit (*pant*), payment words, receipt (*kvittering*); A2 band (~1,000–2,000 cumulative lemmas). [I]
- **Use:** Supermarkets, kiosks, returning bottles, paying by card or mobile. [I]
- **Pitfalls:** *pant* has no en equivalent; *tilbud* is "offer" not "supply". Quantity words (`quantity-words`). Ads and notices use the s-passive (*selges*, *leies ut*): at A2 a verb in *-s* on a sign or ad is recognised as "is/are …-ed"; the form is taught at B1 (`s-passive`) [I].
- **Teach and prove:** Items: picture choose, receipt reading, shop scene. One productive use = a shopping word used correctly in a transaction.
- **Sources:** CEFR theme [V-doc: docs/curriculum/can-do.md]; *pant* system [I].

### `travel-transport-vocab`
- **Form:** Trains, buses, trams, ferries, planes, tickets in apps, departures (*avgang*), delays (*forsinkelse*), platform (*spor*), announcements; A2 band. [I]
- **Use:** Reading timetables and understanding announcements. [I]
- **Pitfalls:** Prepositions with transport (*med* for means, *på* for some stations). *spor* versus *plattform*. [I]
- **Teach and prove:** Items: timetable reading, listen to an announcement, scene target. One productive use = a transport word used correctly in a question or request.
- **Sources:** CEFR theme [V-doc: docs/curriculum/can-do.md].

### `health-vocab`
- **Form:** Illness, symptoms, the regular GP (*fastlege*), pharmacy (*apotek*), calling in sick (*sykemelding*, *egenmelding*); A2 band. [I]
- **Use:** Describing symptoms, booking a doctor, reporting sick. [I]
- **Pitfalls:** *fastlege* and *egenmelding* have no direct equivalent; learners say *er syk i* for pain (should be *har vondt i*) [I].
- **Teach and prove:** Items: picture choose, scene target at the doctor's. One productive use = a symptom described correctly.
- **Sources:** CEFR theme [V-doc: docs/curriculum/can-do.md]; HK-dir [I]; health system terms [I].

### `daily-routine-vocab`
- **Form:** Routine verbs, many reflexive or particle verbs (*stå opp*, *kle på seg*, *vaske seg*, *legge seg*), meals and times; A2 band. [I]
- **Use:** Describing the day. [I]
- **Pitfalls:** Dropping the reflexive or the particle; *legge seg* versus *ligge*. en speakers drop *seg* where English has no reflexive (*vaske seg*); es, pt-BR and fr speakers, whose routine verbs are also reflexive, transfer *seg* well (positive) but put it in their own position [I].
- **Teach and prove:** Items: picture sequence, typed fill-blank, Say-it routine. One productive use = a routine verb with reflexive or particle correct.
- **Sources:** CEFR theme [V-doc: docs/curriculum/can-do.md].

### `leisure-sports-vocab`
- **Form:** Hobbies, clubs (*lag*, *forening*), skiing (*gå på ski*), hiking (*gå på tur*), the cabin (*hytte*), football, going out; A2 band. [I]
- **Use:** Talking about free time; outdoor life (*friluftsliv*) is central. [I]
- **Pitfalls:** *gå på ski* (ski, not walk); *på tur* versus *reise*. [I]
- **Teach and prove:** Items: picture choose, Say-it about free time. One productive use = a leisure chunk used correctly.
- **Sources:** CEFR theme [V-doc: docs/curriculum/can-do.md]; cultural note [I].

### `describing-people`
- **Form:** Appearance and character adjectives, with indefinite, neuter, plural and definite forms; A2 band. [I]
- **Use:** Describing people in front of and after the noun. [I]
- **Pitfalls:** Agreement and double definiteness errors; *snill* (kind) versus en "nice"; es, pt-BR and fr speakers place descriptive adjectives after the noun [I].
- **Teach and prove:** Items: picture description, typed fill-blank. One productive use = a description with correct adjective forms.
- **Sources:** CEFR theme [V-doc: docs/curriculum/can-do.md].

### `feelings-vocab`
- **Form:** Feelings and moods (*glad*, *lei seg*, *sint*, *redd*, *sliten*), reflexive verbs (*føle seg*, *glede seg*, *kjede seg*); A2 band. [I]
- **Use:** Saying how one feels. [I]
- **Pitfalls:** *glad* versus *lei seg*; dropping *seg*. *lei seg* (sorry, sad) is read by en speakers as a form of "lie"; es, pt-BR and fr speakers use *være* + adjective where Norwegian uses a reflexive verb (*glede seg*, *kjede seg*) [I].
- **Teach and prove:** Items: picture choose, Say-it. One productive use = a feeling expressed correctly.
- **Sources:** CEFR theme [V-doc: docs/curriculum/can-do.md].

### `nature-and-animals-vocab`
- **Form:** Mountains, fjords, forests, coast, weather and animals with plurals; A2 band. [I]
- **Use:** Describing landscape and trips. [I]
- **Pitfalls:** Unchanged neuter plurals; gender guessing. zh-Hans speakers leave nouns unmarked for plural; es, pt-BR and fr speakers carry over their own gender for look-alike words [I].
- **Teach and prove:** Items: picture choose, typed plural. One productive use = a nature word with correct plural.
- **Sources:** CEFR theme [V-doc: docs/curriculum/can-do.md].

### `tonal-accent-patterns`
- **Form:** Broad patterns: accent 1 in most one-syllable words, including many of their definite forms; accent 2 in most native two-syllable words; compounds usually take accent 2; many loans take accent 1 [I]. The realisation differs by dialect.
- **Use:** Sounding less foreign and recognising word pairs separated only by accent; imitation encouraged, never graded. [I]
- **Pitfalls:** zh-Hans speakers over-produce pitch and treat it as lexical tone. en, es, pt-BR, fr and hi speakers flatten both accents (harmless for understanding). [I]
- **Teach and prove:** Recognition only: listen-and-compare, shadowing with non-scored feedback.
- **Sources:** Kristoffersen (2000), tonal accents [I]; never-graded policy [V-doc: docs/curriculum/nb.md §4].

### `thick-l-recognition`
- **Form:** The retroflex flap ("thick l") heard for some *l* and for *rd* in Eastern and Central speech. [I]
- **Use:** Recognising frequent words in clips where it occurs; not taught for production. [I]
- **Pitfalls:** Learners hear it as an *r* and fail to recognise the word; hi speakers, with a retroflex flap in Hindi, recognise it well (positive transfer) [I].
- **Teach and prove:** Recognition only: listen-and-choose the word.
- **Sources:** Kristoffersen (2000) [I].

### `unstressed-e-and-endings`
- **Form:** Unstressed *e* is a weak, central vowel in endings such as *-er*, *-en*, *-et*, *-ene* and *-e*. [I]
- **Use:** These endings carry number, definiteness and tense, so hearing and producing them matters for meaning. [I]
- **Pitfalls:** es and pt-BR speakers give full vowel quality; en speakers swallow the endings so that definiteness and plural are lost; zh-Hans speakers drop final consonants after the weak vowel. [I]
- **Teach and prove:** Items: listen-and-choose the form (singular or plural, indefinite or definite), dictation. Practice by listening and dictation items; feedback only, not counted for level-up (D8).
- **Sources:** Kristoffersen (2000) [I].

### `everyday-connectors`
- **Form:** *og*, *men*, *eller*, *for* (coordinating, no effect on order); *fordi*, *når*, *hvis*, *da* (subordinating, subject before verb and adverbials before the verb); *så* (as "so" it is coordinating; as "then" it is an adverb in first place, so the verb follows directly). [I]
- **Use:** Joining simple sentences in messages and short narratives. [I]
- **Pitfalls:** The double role of *så* trips all learners; en speakers invert after *og*. Learners invert after *fordi*. [I]
- **Teach and prove:** Items: choose-the-connector, drag-to-order, typed join two clauses. One productive use = two clauses joined with the connector's correct word order.
- **Sources:** NRG, conjunctions [I].

### `invitations-and-arrangements`
- **Form:** Chunks with *har du lyst til å*, *skal vi*, *passer det*, accepting (*gjerne*), declining with a reason (*dessverre*), times and places. [I]
- **Use:** Planning ahead is the norm; spontaneous visits are less common [I].
- **Pitfalls:** Declining without a reason sounds blunt; en speakers translate "would you like" with *vil du like*. [I]
- **Teach and prove:** Items: scene target (invite, accept, decline), Say-it. One productive use = an invitation or reply with a time and place.
- **Sources:** CEFR [V-doc: docs/curriculum/can-do.md]; cultural note [I].

### `online-transactions`
- **Form:** Booking, ordering and registering vocabulary (*bestille*, *registrere*, *logge inn*, *bekreftelse*, *kvittering*), login with electronic ID (BankID as a brand) [I].
- **Use:** Online shopping, bookings and public services, where electronic ID is the norm. [I]
- **Pitfalls:** Confusing *bestille* (order, book) and *betale*; misreading confirmation messages. [I]
- **Teach and prove:** Items: form fill, confirmation-message comprehension. One productive use = a booking or registration form completed correctly.
- **Sources:** CEFR (as French D9) [V-doc: docs/curriculum/can-do.md §2]; BankID [I].

### `relaying-the-main-point`
- **Form:** Reporting frames with *at*-clauses after *sier*, *skriver*, *står* (it says) and *forteller*; subordinate word order inside the *at*-clause (adverbials such as *ikke* before the verb); *at* may be left out in speech after verbs of saying [I].
- **Use:** Passing on the main point of a short notice, message or announcement to someone else. [I]
- **Pitfalls:** Main-clause order inside the *at*-clause (all learners, especially after A1 V2 drills). en speakers transfer the omission of "that" correctly but then keep main-clause adverbial order. zh-Hans and hi speakers relay without a reporting frame. [I]
- **Teach and prove:** Items: read or listen, then relay in a typed *at*-clause; choose the correctly ordered relay. One productive use = an accurate relay in a correctly ordered *at*-clause.
- **Sources:** CEFR (as French D9) [V-doc: docs/curriculum/can-do.md §2]; NRG, *at*-clauses [I].

### `group-task-language`
- **Form:** Chunks for asking opinions (*hva synes du*), suggesting (*skal vi*, *vi kan jo*), agreeing (*enig*, *greit*), volunteering (*jeg kan ta*) and dividing work; the voluntary work party (*dugnad*) as the cultural frame. [I]
- **Use:** Simple shared practical tasks with neighbours, colleagues or a club. [I]
- **Pitfalls:** Over-direct imperatives (all learners); learners used to hierarchical task allocation may wait for a leader to assign tasks, while Norwegian practice is consensual [I; behaviour-based, not tied to any nationality]. *dugnad* has no direct equivalent in any of the served languages [I].
- **Teach and prove:** Items: scene target (plan a work party), Say-it suggestions, choose the polite suggestion. One productive use = a suggestion or a division of tasks produced in a fitting form.
- **Sources:** CEFR (as French D9) [V-doc: docs/curriculum/can-do.md §2]; *dugnad* cultural note [I].

### `telling-what-you-did`
- **Form:** Past and perfect forms with time words (*først*, *så*, *etterpå*, *i går*, *i helga*) and inversion after a fronted time word; *da* for a single past "when". [I]
- **Use:** Short accounts of a weekend, a trip or a day at work, in speech and messages. [I]
- **Pitfalls:** Missing inversion after *så* and *etterpå* (en, es, pt-BR, fr speakers); perfect with a finished time (fr and es speakers); no tense marking (zh-Hans speakers). [I]
- **Teach and prove:** Items: picture-sequence narration (Say-it), typed short text, choose the tense. One productive use = two or more past events told with correct forms and inversion.
- **Sources:** CEFR [V-doc: docs/curriculum/can-do.md §1, A2 speaking]; NRG [I].

### `polite-requests`
- **Form:** Past modals (*kunne du*, *kunne jeg få*), *gjerne*, question frames (*har du*, *kan du*) and softeners (*bare*, final *da*) instead of a bare imperative; *vær så snill* exists but is used sparingly [I].
- **Use:** Requests to strangers, in shops and at work; politeness comes from form and tone, not from a please-word. [I]
- **Pitfalls:** en speakers add *vær så snill* to everything, which can sound pleading; es, pt-BR and fr speakers look for a formal pronoun. Bare imperatives to strangers sound blunt. [I]
- **Teach and prove:** Items: transform an imperative into a polite request, choose the most natural request, scene target. One productive use = a polite request with a past modal or question frame.
- **Sources:** CEFR [V-doc: docs/curriculum/can-do.md §2]; usage of *vær så snill* [I].

### `informal-messages`
- **Form:** Openings (*hei*, *heisann*), closings (*klem*, *ha det*, *snakkes*), common chat abbreviations and English loans, emoji conventions; formal *mvh* kept for formal mail [I].
- **Use:** Short chats and thank-you notes to friends and acquaintances. [I]
- **Pitfalls:** Formal closings with friends; *klem* (hug) with people one does not know well. Learners copy dialect spellings from chats into formal writing. Chats drop the subject or auxiliary (recognition at A2; production at C1, `subject-and-verb-ellipsis`), and learners read a verb-first fragment as a question [I].
- **Teach and prove:** Items: write a short message (typed), choose the opening and closing for a relationship. One productive use = an informal message with suitable opening and closing.
- **Sources:** CEFR [V-doc: docs/curriculum/can-do.md §2]; chat conventions [I].

### `softening-with-da-and-bare`
- **Form:** Sentence-final *da* and *bare* placed before the verb phrase or object (in the adverbial slot). [I]
- **Use:** They make requests, invitations, questions and encouragement friendly (*bare* "just", *da* softening or urging); the effect depends on intonation, and with an impatient tone *da* signals irritation. [I]
- **Pitfalls:** All learners read *bare* only as "only" and *da* only as "then". Over-use makes speech sound pushy. zh-Hans speakers may map *da* to the particle *ba* (similar function, a useful bridge) [I].
- **Teach and prove:** Items: listen-and-choose the tone, add *da* or *bare* to a request, Say-it. One productive use = a request softened with *bare* or *da* in the right place.
- **Sources:** NRG, modal particles [I]; placement *(judgement)* [V-doc: docs/curriculum/nb.md §2, A2 placement].

## B1

### `s-passive`
- **Form:** *-s* added to the infinitive (*kastes*, *spises* [V Bokmålsordboka, https://ord.uib.no/bm/article/28932.json, /56144.json, read 2026-12-09]) and used in the present after *-r* is dropped (*kastes* for *kaster*); after modals the infinitive passive (*må kastes*). The past s-passive is rare in speech and mostly restricted to set verbs and formal writing [I].
- **Use:** Rules, instructions, recipes, signs and general statements; the agent is usually not named. [I]
- **Pitfalls:** en, es, pt-BR and fr speakers build every passive with *bli* or with *er* plus participle. Learners confuse passive *-s* with the deponent *s*-verbs (`s-verbs`). [I]
- **Teach and prove:** Items: transform active to passive, read-a-sign comprehension, typed fill-blank. One productive use = a correct s-passive in present or after a modal.
- **Sources:** NRG, passive [I]; passive forms in Bokmålsordboka (*kastes*, *spises*) [V, https://ord.uib.no/bm/article/28932.json, /56144.json, read 2026-12-09].

### `bli-passive`
- **Form:** *bli*/*blir*/*ble* (or *blei*)/*har blitt* [V Bokmålsordboka, https://ord.uib.no/bm/article/6390.json, read 2026-12-09] plus perfect participle; the agent with *av*. [I]
- **Use:** Events and processes, particularly in the past and perfect; news reports. [I]
- **Pitfalls:** es and pt-BR speakers use *er* plus participle (*ser*/*estar* passive), which in Norwegian often means a resulting state. Learners forget the participle form of strong verbs. [I]
- **Teach and prove:** Items: transform active to passive, typed fill-blank, choose *s*-passive or *bli*-passive. One productive use = a correct bli-passive.
- **Sources:** NRG, passive [I]; *bli* forms in Bokmålsordboka [V, https://ord.uib.no/bm/article/6390.json, read 2026-12-09].

### `pluperfect`
- **Form:** *hadde* plus perfect participle (*hadde spist*, *hadde gått*; *hadde*, *spist*, *gått* [V Bokmålsordboka, https://ord.uib.no/bm/article/21804.json, /56144.json, /21740.json, read 2026-12-09]); the participles are those of `present-perfect`. *var* plus participle is an option with the same movement verbs that allow *er* in the perfect; *hadde* is always accepted. [I]
- **Use:** An event before another past event, especially after *etter at* and in stories; also in unreal past conditions (B2). [I]
- **Pitfalls:** zh-Hans and hi speakers mark sequence with time words and omit the pluperfect. es and pt-BR speakers use the plain past where Norwegian narration expects the pluperfect after *etter at*. en speakers transfer well (positive). [I]
- **Teach and prove:** Items: order two events on a timeline and produce the earlier one, typed fill-blank, transform perfect to pluperfect in a past frame. One productive use = a correct *hadde* plus participle in a narrative context.
- **Sources:** NRG, tense system [I]; participles in Bokmålsordboka [V, https://ord.uib.no/bm/article/56144.json, /21740.json, read 2026-12-09].

### `indirect-questions-and-speech`
- **Form:** *om* (whether) introduces reported yes/no questions; question words introduce open ones; both take subordinate word order (subject before verb, *ikke* before the verb). A question word that is the subject adds *som* (*hvem som*, *hva som*). After a past reporting verb the tense usually shifts back (present to past, perfect to pluperfect). [I]
- **Use:** Reporting what someone asked or said, and polite indirect questions to strangers and officials. [I]
- **Pitfalls:** All learners keep direct-question order (verb before subject). en speakers use *hvis* for "if" meaning "whether" (it must be *om*). Missing *som* after a subject question word is very common. es and pt-BR speakers keep the present after a past reporting verb (acceptable in Norwegian when still true, so grade leniently). [I]
- **Teach and prove:** Items: transform direct to indirect, choose *om*/*hvis*, typed fill-blank. One productive use = a correctly ordered indirect question with the right introducer.
- **Sources:** NRG, indirect questions and reported speech [I].

### `hypothetical-conditionals`
- **Form:** *hvis* plus past tense in the condition; main clause with *ville* or *skulle* plus infinitive (or just the past tense); *hvis bare* plus past for wishes. Inverted conditions without *hvis* (verb first) are recognised. [I]
- **Use:** Unreal or unlikely present and future situations, advice (putting oneself in another's place), and wishes. [I]
- **Pitfalls:** es, pt-BR and fr speakers look for a subjunctive or conditional ending and may use the present. en speakers use *vil* in the main clause (calque of "would" via "will"). Learners invert in the *hvis* clause. [I]
- **Teach and prove:** Items: transform a real condition into an unreal one, typed fill-blank, Say-it answering a "what would you do" prompt. One productive use = a correct unreal conditional (past in the condition, *ville*/*skulle* or past in the main clause).
- **Sources:** NRG, conditional clauses [I].

### `temporal-conjunctions`
- **Form:** *før* (before), *etter at* (after), *mens* (while), *til* (until), *siden* (since), *så snart* (as soon as); all subordinating with subordinate word order. [I]
- **Use:** Sequencing events; *etter at* is commonly followed by the pluperfect when the main clause is past. [I]
- **Pitfalls:** Leaving out *at* in *etter at* (from en "after" and es *después de*). *siden* means both "since" (time) and "since" (reason), which learners misread. Inversion in the time clause. [I]
- **Teach and prove:** Items: join two events with the right conjunction, typed fill-blank, sequence a story. One productive use = a correctly formed temporal clause with the right tense sequence.
- **Sources:** NRG, temporal subordinators [I].

### `causal-concessive-result`
- **Form:** *fordi* (because, new reason); *siden* (since, known reason); *selv om* (although, even if); *så* (so, result; coordinating, so no inversion and no subordinate order in the following clause). [I]
- **Use:** Giving reasons, conceding a point, stating a result. [I]
- **Pitfalls:** Inverting after *fordi*; confusing *selv om* and *om*; using *derfor* and *så* interchangeably without changing word order. es and pt-BR speakers calque *porque* in questions as *hvorfor*. [I]
- **Teach and prove:** Items: choose the connector, join two clauses, typed fill-blank. One productive use = a correct connector with its word order.
- **Sources:** NRG, causal and concessive clauses [I].

### `connector-adverbs-and-inversion`
- **Form:** *derfor* (therefore), *likevel* (still, nevertheless), *ellers* (otherwise), *dessuten* (besides), *så* (then); in first place they take the clause's first position, so the finite verb follows directly and the subject comes after it. [I]
- **Use:** Linking sentences in narratives and simple arguments. [I]
- **Pitfalls:** en speakers keep subject-verb order after *derfor* and *så*. es, pt-BR and fr speakers do the same (*por eso*/*por isso*/*donc*). Learners treat *så* (then) like the coordinator *så* (so). [I]
- **Teach and prove:** Items: drag-to-order, transform (move the connector to the front), typed fill-blank. One productive use = correct inversion after a connector adverb.
- **Sources:** NRG, adverbials and V2 [I].

### `infinitive-clauses-and-purpose`
- **Form:** *å* plus infinitive after verbs, adjectives and nouns; *for å* for purpose; *uten å* (without), *i stedet for å* (instead of), *ved å* (by doing) [I].
- **Use:** Purpose, manner and alternatives; very common in instructions and plans. [I]
- **Pitfalls:** en speakers use *å* alone for purpose ("to buy" → *å kjøpe* without *for*). es, pt-BR and fr speakers write *for* without *å* (calque of *para*/*pour*). Learners use a finite verb after *uten*. [I]
- **Teach and prove:** Items: join two clauses with *for å*, typed fill-blank, choose *for å*/*å*. One productive use = a correct infinitive clause with the right introducer.
- **Sources:** NRG, infinitive clauses [I].

### `object-shift`
- **Form:** An unstressed pronoun object moves in front of *ikke* (and other sentence adverbials) when the main verb is the only verb in a main clause; it stays after *ikke* when there is an auxiliary or modal, and in subordinate clauses. Noun objects never shift. [I]
- **Use:** Placing pronoun objects naturally; stressed pronouns may stay after *ikke* for contrast. [I]
- **Pitfalls:** All learners leave the pronoun after *ikke* (understood, but unnatural); learners who have learnt the rule over-apply it to noun objects or to clauses with an auxiliary. en speakers find it entirely new. [I]
- **Teach and prove:** Items: drag-to-order with pronoun and noun objects, transform noun object to pronoun. One productive use = a correctly placed pronoun object with *ikke*.
- **Sources:** NRG, object shift [I].

### `cleft-sentences`
- **Form:** *det er* / *det var* plus the highlighted part plus *som* plus the rest; in questions *er det* / *var det* ... *som*; very frequent in speech. [I]
- **Use:** Highlighting new or contrasted information; questions with a question word plus *er det som* are common in speech. [I]
- **Pitfalls:** fr speakers transfer *c'est ... qui* (positive). en speakers under-use clefts. Learners omit *som* or use main-clause order after it. [I]
- **Teach and prove:** Items: transform a plain sentence into a cleft, listen-and-choose the focus. One productive use = a correctly formed cleft.
- **Sources:** NRG, cleft constructions [I]; spoken frequency [I].

### `dummy-det`
- **Form:** *det* as subject for weather, time and distance; as a placeholder for an *at*-clause or infinitive that follows (*det er viktig å*, *det er bra at* as labels). [I]
- **Use:** Formal subject where Norwegian needs a filled subject slot. [I]
- **Pitfalls:** es, pt-BR and zh-Hans speakers omit *det* (no dummy subject). Learners put the *at*-clause first, which is grammatical but heavy. [I]
- **Teach and prove:** Items: typed fill-blank, transform. One productive use = a correct dummy *det* with a following clause or infinitive.
- **Sources:** NRG, formal subject [I].

### `adjective-irregularities`
- **Form:** *liten*: feminine *lita* (optional), neuter *lite*, definite *lille* (or *vesle*), plural *små*. *annen*: feminine *anna* (optional), neuter *annet*, plural and definite *andre*. *egen*: neuter *eget*, plural and definite *egne*. *gammel*: neuter *gammelt*, plural and definite *gamle* [V Bokmålsordboka, https://ord.uib.no/bm/article/35408.json, /1973.json, /11725.json, /18979.json, read 2026-12-09]. Adjectives in *-sk* and *-ig* take no *-t*. Indeclinable adjectives: *bra*, *gratis*, *moderne*, colour loans *rosa*, *lilla*. [I]
- **Use:** These are among the most frequent adjectives, so their irregular forms matter for accuracy. [I]
- **Pitfalls:** All learners regularise (*små* used in the singular, *liten* in the plural). Adding *-t* to *-ig*/*-sk*. Learners inflect *bra*. [I]
- **Teach and prove:** Items: choose-the-form, typed fill-blank, transform singular to plural or definite. One productive use = an irregular adjective form correctly produced.
- **Sources:** NRG [I]; forms checked in Bokmålsordboka: *liten*, *annen*, *egen*, *gammel*, *norsk*, *billig* [V, https://ord.uib.no/bm/article/35408.json, /1973.json, /11725.json, /18979.json, /41120.json, /5977.json, read 2026-12-09].

### `la-and-faa-constructions`
- **Form:** *la* plus bare infinitive (let, allow, have something done); *få* plus infinitive (manage to, be allowed to), *få* plus object plus infinitive (get someone to do), *få* plus noun (get, receive) and *få* plus participle (get something done). [I]
- **Use:** Permission, causation and achievement; *la oss* for suggestions. [I]
- **Pitfalls:** en speakers translate "let" and "get" one-to-one; fr speakers confuse *la* with *faire*. Learners add *å* after *la* or use *få* for "have to". [I]
- **Teach and prove:** Items: choose *la* or *få*, typed fill-blank. One productive use = a correct *la* or *få* construction.
- **Sources:** NRG, causatives [I]; *få* forms in Bokmålsordboka [V, https://ord.uib.no/bm/article/18820.json, read 2026-12-09].

### `prepositional-verbs-and-adjectives`
- **Form:** The preposition is part of the word and learnt with it: *glad i* ([V, https://ord.uib.no/bm/article/20074.json, read 2026-12-09]), *redd for* ([V, https://ord.uib.no/bm/article/47677.json, read 2026-12-09]), *interessert i* ([V, https://ord.uib.no/bm/article/118255.json, read 2026-12-09]), *flink til* ([V, https://ord.uib.no/bm/article/15398.json, read 2026-12-09]), *enig med* (a person) and *enig i* (a view) ([V, https://ord.uib.no/bm/article/12758.json, read 2026-12-09]); *tenke på*, *vente på*, *høre på*, *se på*, *passe på* [I]. Before a verb the preposition takes *å* + infinitive; before a clause *at* [I].
- **Use:** Feelings, interests, skills and opinions; very frequent from A2 talk upward, taught as a system at B1. [I]
- **Pitfalls:** The choice rarely matches the learner's language [I]: en speakers say *glad for* for "fond of" and *redd av*; es and pt-BR speakers calque *de* and *em*/*en* (*interessert på*, *redd av*); fr speakers calque *de* and *à*; hi speakers transfer postposition meanings (*se*, *par*) one-to-one; zh-Hans speakers leave the preposition out [I]. All learners drop the preposition before *å*.
- **Teach and prove:** Items: choose the preposition, typed fill-blank, match verb or adjective to its preposition, scene target talking about interests. One productive use = a verb or adjective with its correct preposition in a produced sentence.
- **Sources:** NRG, prepositional objects [I]; Bokmålsordboka entries cited in Form.

### `work-and-study-vocab`
- **Form:** Jobs, workplaces, applications (*søknad*, *CV*), unions (*fagforening*), sick leave (*sykemelding*), school types (*barnehage*, *grunnskole*, *videregående*, *universitet*); B1 band (~2,000–3,000 cumulative lemmas). [I]
- **Use:** Job seeking, workplaces and education. [I]
- **Pitfalls:** *videregående* is upper secondary, not "further education"; *barnehage* is kindergarten and nursery. [I]
- **Teach and prove:** Items: reading a job advert, Say-it about one's work. One productive use = a work or study word used correctly.
- **Sources:** CEFR [V-doc: docs/curriculum/can-do.md]; HK-dir [I].

### `technology-internet-vocab`
- **Form:** Devices, apps, accounts and digital services; English loans with Norwegian gender (*en app*, *en PC*, *et nettbrett*); B1 band. [I]
- **Use:** Online life and public digital services. [I]
- **Pitfalls:** Loan genders; en speakers use English plurals (*apper*). [I]
- **Teach and prove:** Items: choose the gender of a loan, reading a login page. One productive use = a tech word with correct gender and plural.
- **Sources:** CEFR [I].

### `housing-vocab`
- **Form:** Renting, buying, cooperatives (*borettslag*), deposits (*depositum*), utilities, viewings (*visning*), neighbours; B1 band. [I]
- **Use:** Renting a flat, reading adverts. [I]
- **Pitfalls:** *leie* means both rent and rent out; *depositum* versus *forskudd*. [I]
- **Teach and prove:** Items: read an advert, scene target (viewing). One productive use = a housing word used correctly.
- **Sources:** CEFR [I].

### `everyday-admin-vocab`
- **Form:** Registering an address, the national identity number (*fødselsnummer*), tax returns (*skattemelding*), the welfare office (*NAV*); B1 band. [I]
- **Use:** Letters and websites from public services. [I]
- **Pitfalls:** Acronyms (*NAV*) read as words; formal letter style. [I]
- **Teach and prove:** Items: read a public letter, form fill. One productive use = an admin term used correctly.
- **Sources:** CEFR [V-doc: docs/curriculum/can-do.md]; HK-dir [I].

### `false-friends`
- **Form:** Words that look like a word in the learner's language but mean something else, listed per native language. For en (and hi speakers who know English): *eventuelt* (possibly, if applicable), *aktuell* (relevant, current), *gift* (married; also poison), *fart* (speed), *rar* (strange), *bra* (good). Seed lists for the other native languages (meanings [I] unless marked; each item is checked against Bokmålsordboka before a lesson uses it):
  - es: *novelle* (short story, not novel), *departement* (government ministry), *aksjon* (campaign, operation), *konsekvent* (consistent), *eksemplar* (copy of a book), *gymnas* (upper-secondary school, dated), *rar* (strange, not rare).
  - pt-BR: *novelle* (short story, not novel or soap opera), *departement* (ministry), *aksjon* (campaign), *konsekvent* (consistent), *eksemplar* (copy), *rar* (strange), *puss* (plaster, polish).
  - fr: *aksjon* (campaign, not share or action in general), *konsekvent* (consistent, not considerable), *departement* (ministry, not an administrative region), *eksemplar* (copy), *rar* (strange, not rare), *aktuell* (relevant, current: positive transfer from *actuel*).
  - zh-Hans and hi (through English loans): the en list above, plus English loans whose Norwegian sense is narrower, such as *mobil* (mobile phone), *PC*, *jobb* (a job, also work in general), *kul* (cool) [I].
- **Use:** Avoiding misunderstandings in reading and in conversation; B1 is where learners start guessing meanings from look-alikes. [I]
- **Pitfalls:** en speakers are the most exposed because of the shared Germanic and borrowed vocabulary. es, pt-BR and fr speakers over-trust Latinate loans. zh-Hans and hi speakers meet false friends mostly through English loans used with a Norwegian meaning. [I]
- **Teach and prove:** Items keyed by the learner's native language: choose the meaning, translate, spot-the-misunderstanding. One productive use = the Norwegian word used in its Norwegian meaning in a typed or spoken item.
- **Sources:** Contrast notes, en list [V-doc: docs/curriculum/nb.md §5]; seed lists for es, pt-BR, fr, zh-Hans and hi [I], to be checked item by item against Bokmålsordboka before use.

### `particle-verb-meanings`
- **Form:** Recurring meanings of *opp* (completion, up), *ut* (out, to the end), *inn*, *ned*, *av* (off), *over*, *til*. [I]
- **Use:** Guessing unknown particle verbs. [I]
- **Pitfalls:** Taking the particle literally. en speakers over-transfer English phrasal-verb meanings; es, pt-BR, fr, hi and zh-Hans speakers look for a single-verb equivalent and miss the stressed particle [I].
- **Teach and prove:** Items: choose the meaning of a new particle verb. One productive use = a particle verb meaning deduced and used.
- **Sources:** NRG [I].

### `confusable-verbs`
- **Form:** *vite* (know a fact: *vet*/*veit*, *visste*), *kjenne* (know a person, feel: *kjente*), *kunne* (know a skill or language); *ligge*/*legge* (*lå*/*la*), *sitte*/*sette* (*satt*/*satte*) [V Bokmålsordboka, https://ord.uib.no/bm/article/68826.json, /29527.json, /35113.json, /34290.json, /51758.json, /51169.json, read 2026-12-09]; *gå* (on foot) versus *kjøre* (drive, by vehicle) and *dra* (leave, go); *låne* (both borrow and lend, as the two definitions of the article [V Bokmålsordboka, https://ord.uib.no/bm/article/34687.json, read 2026-12-09]); *hente* (fetch), *ta med* (bring along), *bringe* (deliver). [I]
- **Use:** These are high-frequency verbs where one en, es, pt-BR, fr, hi or zh-Hans verb covers several Norwegian ones, or the reverse. [I]
- **Pitfalls:** es and pt-BR speakers (*saber*/*conocer*) and fr speakers (*savoir*/*connaître*) distinguish *vite*/*kjenne* already (positive) but miss *kunne*. en speakers confuse *legge* and *ligge* (as with lay/lie), and use *gå* for going by car. es and pt-BR speakers look for separate verbs for borrow and lend. The past forms *la* (legge) and *lå* (ligge), and *satt* (sitte) and *satte* (sette), look alike. [I]
- **Teach and prove:** Items: choose-the-verb from a picture, typed fill-blank with tense, translate. One productive use = the correct verb and form in context.
- **Sources:** NRG [I]; forms checked in Bokmålsordboka (*vite*, *kjenne*, *ligge*, *legge*, *sitte*, *sette*, *dra*) and *låne* defined both as "få noe til bruk en viss tid" and "la noen få bruke noe en viss tid" [V, https://ord.uib.no/bm/article/68826.json, /29527.json, /35113.json, /34290.json, /51758.json, /51169.json, /10697.json, /34687.json, read 2026-12-09].

### `sentence-stress-and-rhythm`
- **Form:** Stress-timed rhythm: stressed syllables come at roughly even intervals and unstressed ones are shortened; the main sentence accent falls on new information; pronouns, auxiliaries and prepositions take weak forms; particles of particle verbs are stressed. [I]
- **Use:** Natural rhythm helps listeners segment speech and shows focus. [I]
- **Pitfalls:** es, pt-BR, fr and hi speakers use syllable-timed rhythm, giving every syllable equal weight. zh-Hans speakers stress every syllable. en speakers transfer stress timing well (positive) but stress verbs instead of particles. [I]
- **Teach and prove:** Items: listen-and-mark the stressed word, shadowing with feedback. Feedback only, not scored; Practice by listening items; feedback only, not counted for level-up (D8).
- **Sources:** Kristoffersen (2000), prosody [I].

### `connected-speech-reductions`
- **Form:** In fast speech endings drop, function words merge with neighbours and short forms replace full ones (*jeg*, *det*, *ikke*, *noe* in reduced forms); retroflexion applies across word boundaries. [I]
- **Use:** Recognising real speech in clips; never required in production. [I]
- **Pitfalls:** All learners fail to segment reduced chains; learners who imitate reductions too early can sound unclear. [I]
- **Teach and prove:** Recognition only: listen-and-choose the full form, dictation of reduced chunks.
- **Sources:** Kristoffersen (2000) [I]; placement *(judgement)* [V-doc: docs/curriculum/nb.md §2].

### `dialect-melodies`
- **Form:** Low-tone word melodies of the East against high-tone word melodies of the West and North (WP-NP [V, secondary, via docs/curriculum/phonology/nb.md]). Eastern phrases end with a phrase-accent rise and little or no final fall (same source); how Western and Northern phrases end is [I] and is not stated in content until checked (map §6).
- **Use:** Not misreading a phrase-final rise in any dialect as a question [I].
- **Pitfalls:** en, es, pt-BR and fr speakers read any rise as a question. zh-Hans speakers hear the pitch differences readily but attach lexical meaning to them. [I]
- **Teach and prove:** Recognition only: listen-and-choose statement or question across dialects.
- **Sources:** Kristoffersen (2000), intonation [I]; WP-NP [V, secondary, via docs/curriculum/phonology/nb.md].

### `spoken-fillers`
- **Form:** Hesitation sounds (*eh*, *ehm*), *altså*, *liksom*, *på en måte*, the tags *ikke sant* and *eller* (at the end of a statement inviting agreement), *ja* inhaled as backchannel [I].
- **Use:** Buying time and inviting agreement; backchanneling. [I]
- **Pitfalls:** Learners read tag *eller* as a real alternative question. es and pt-BR speakers over-use their own *eh*/*né* transfers. [I]
- **Teach and prove:** Items: listen-and-choose the function, Say-it with a filler in a conversation scene. One productive use = a natural filler or tag used appropriately.
- **Sources:** CEFR [V-doc: docs/curriculum/can-do.md]; spoken usage [I].

### `idioms`
- **Form:** High-frequency conversational idioms, taught as fixed units with their register. Inventory rule: every idiom a lesson uses is quoted from a Bokmålsordboka expression sub-entry (word class EXPR), cited by its article URL, and ranked by its frequency in the subtitle list and NB N-grams [V-doc: docs/curriculum/frequency/nb.md]; nothing is taught from memory. Two checked examples: *ha is i magen* ([V, https://ord.uib.no/bm/article/103845.json, read 2026-12-09]), *ta seg vann over hodet* ([V, https://ord.uib.no/bm/article/106192.json, read 2026-12-09]).
- **Use:** Understanding and using common idioms in conversation. [I]
- **Pitfalls:** Literal translation; using informal idioms in formal settings; all learners. [I]
- **Teach and prove:** Items: choose the meaning, match to situation, Say-it. One productive use = an idiom used in a fitting context.
- **Sources:** CEFR [V-doc: docs/curriculum/can-do.md]; Bokmålsordboka expression entries [V, https://ord.uib.no/bm/article/103845.json, read 2026-12-09], [V, https://ord.uib.no/bm/article/106192.json, read 2026-12-09]; selection rule (judgement).

### `sequencing-a-story`
- **Form:** Time clauses and sequencing words (*først*, *så*, *etterpå*, *til slutt*, *etter at*, *mens*, *da*) with pasts and pluperfects. [I]
- **Use:** Telling a story or a film plot in order. [I]
- **Pitfalls:** Missing inversion after *så* and *etterpå*; *når* for single past events. [I]
- **Teach and prove:** Items: order pictures and narrate (scene target), typed short narrative. One productive use = a sequenced narrative with correct order and tenses.
- **Sources:** CEFR [I].

### `expressing-opinion`
- **Form:** *synes* (opinion from experience), *tror* (belief, guess), *mener* (considered position), *etter min mening*; asking *hva synes du*. [I]
- **Use:** Giving and asking for opinions with brief reasons. [I]
- **Pitfalls:** en speakers use *tenker* for "think"; all learners confuse *synes* and *tror*. [I]
- **Teach and prove:** Items: choose the verb, Say-it opinion with a reason. One productive use = an opinion with the right verb and a reason clause.
- **Sources:** CEFR [V-doc: docs/curriculum/can-do.md]; NRG [I].

### `cause-and-consequence`
- **Form:** Reason connectors *fordi*, *siden*, *på grunn av* (plus noun); result connectors *derfor* (inversion), *så* (coordinating, no inversion); each with its own word order. [I]
- **Use:** Explaining reasons and results in speech and simple writing. [I]
- **Pitfalls:** No inversion after *derfor* (en, es, pt-BR, fr); a clause after *på grunn av* instead of a noun (all learners); inversion after *fordi*. [I]
- **Teach and prove:** Items: join two clauses, choose-the-connector, typed short explanation. One productive use = a reason or result with the correct connector and word order.
- **Sources:** CEFR [V-doc: docs/curriculum/can-do.md §2]; NRG [I].

### `complaints-and-problems`
- **Form:** Problem description with the key words *galt*, *feil*, *fungerer* + *ikke* [I]; polite complaint frames with past modals and indirect questions (the verb *lure på* + *om*); requests for a solution with *kunne* + *dere* [I].
- **Use:** Shops, offices and rented flats; calm, factual complaints work best [I].
- **Pitfalls:** Over-direct imperatives; emotional escalation that reads as rude. Direct-question order inside indirect frames. [I]
- **Teach and prove:** Items: scene target (return a faulty item), typed complaint email, choose the most effective phrasing. One productive use = a polite complaint that states the problem and asks for a solution.
- **Sources:** CEFR [V-doc: docs/curriculum/can-do.md §1, B1 interaction]; cultural note [I].

### `hopes-plans-ambitions`
- **Form:** *håper å* / *håper at*, *har lyst til å*, *planlegger å*, *drømmer om å*, *skal*, *kommer til å*, and *hvis* conditionals for wishes. [I]
- **Use:** Talking about hopes, plans and ambitions for work, study and life. [I]
- **Pitfalls:** Missing *å* after *drømmer om*; *vil* used as a plain future (en speakers). [I]
- **Teach and prove:** Items: Say-it about plans, typed short text, typed fill-blank. One productive use = a hope or plan expressed with a correct infinitive or *at*-clause.
- **Sources:** CEFR [V-doc: docs/curriculum/can-do.md §1, B1 speaking]; NRG [I].

### `online-comments-and-replies`
- **Form:** Reaction words, short opinions with *synes*, clarification questions, and informal register. [I]
- **Use:** Commenting on posts and replying about experiences and impressions. [I]
- **Pitfalls:** Register too formal (es, pt-BR, hi speakers) or too blunt; direct translation of English internet slang. [I]
- **Teach and prove:** Items: write a reply to a post (typed), choose the fitting reply. One productive use = a relevant comment in a fitting register.
- **Sources:** CEFR [V-doc: docs/curriculum/can-do.md §1, B1 online].

### `summarising-a-short-text`
- **Form:** Reporting verbs (*handler om*, *skriver at*, *forteller om*), *at*-clauses, connectors. [I]
- **Use:** Passing on the information of a clear short text on a familiar topic. [I]
- **Pitfalls:** Copying whole sentences; main-clause order in *at*-clauses. [I]
- **Teach and prove:** Items: read and write a short summary (typed), choose the best summary. One productive use = an accurate summary in the learner's own words.
- **Sources:** CEFR [V-doc: docs/curriculum/can-do.md §1, B1 mediation].

### `checking-understanding`
- **Form:** Frames built on *mener du at*, *gjenta* (repeat), *unnskyld*, *forstått* (understood), and repeating back with indirect questions (`indirect-questions-and-speech`). [I]
- **Use:** Checking and confirming details in conversation and service calls. [I]
- **Pitfalls:** Direct-question order inside indirect frames; en speakers use bare *hva* (what?) to ask for repetition, which can sound curt [I].
- **Teach and prove:** Items: scene target (confirm an appointment), Say-it. One productive use = a check or confirmation question produced correctly.
- **Sources:** CEFR [V-doc: docs/curriculum/can-do.md §1, B1 mediation].

### `informal-go-between`
- **Form:** Reporting frames (*han sier at*, *hun lurer på om*, *de spør om*) with pronoun and tense shifts. [I]
- **Use:** Relaying what one person says to another in everyday situations. [I]
- **Pitfalls:** Pronoun shifts (I to he or she); direct-question order after *om*. [I]
- **Teach and prove:** Items: listen-and-relay scene, typed relay. One productive use = a correct relay with shifted pronouns.
- **Sources:** CEFR [V-doc: docs/curriculum/can-do.md §1, B1 mediation].

### `modal-particles`
- **Form:** *jo* (as we both know), *vel* (I suppose), *nok* (probably), *da* (softening, insistence), *altså* (emphasis, hesitation), *liksom* (sort of), *bare* (just, softener); placed in the sentence-adverbial slot (except final *da*). [I]
- **Use:** Expressing attitude and shared knowledge. [I]
- **Pitfalls:** Over-use and wrong placement; reading *nok* as "enough" and *vel* as "well". [I]
- **Teach and prove:** Items: listen-and-choose the attitude, insert a particle. One productive use = a particle placed correctly with fitting meaning.
- **Sources:** NRG, modal particles [I].

### `formal-register`
- **Form:** Formal emails and letters: salutations (*Hei* or *Til*), closings (*Med vennlig hilsen*, *mvh*), clear structure; *du* and first names even in official correspondence. [I]
- **Use:** Writing to offices, employers and landlords. [I]
- **Pitfalls:** es, pt-BR, fr and hi speakers use *De* and elaborate formulas, which read as old-fashioned. [I]
- **Teach and prove:** Items: write a formal email (typed), choose the closing. One productive use = a formal email with suitable conventions.
- **Sources:** CEFR [V-doc: docs/curriculum/can-do.md]; Språkrådet klarspråk [I].

### `spoken-vs-written-norwegian`
- **Form:** Norway has no official spoken standard: Bokmål and Nynorsk are written norms, and everyone speaks a dialect or regional variety. Typical gaps between written Bokmål and Eastern speech: pronoun forms (*jeg*, *meg*, *dem* as subject), dropped final consonants, feminine *-a* endings, *-a* past forms, possessive after the noun and *til* possession. [I]
- **Use:** Explains why clips do not match the written page and why Okiri accepts every official written form and every dialect in speech. [I]
- **Pitfalls:** Learners think speech is "wrong" or that Bokmål is pronounced as spelt (es, pt-BR and hi speakers especially, from more phonemic spelling systems). en and fr speakers transfer their own gap between spelling and speech (partial positive transfer). [I]
- **Teach and prove:** Recognition: listen-and-match spoken forms to written ones, notice-the-difference items. Recognition only for the spoken forms; written answers are graded against official Bokmål.
- **Sources:** Språkrådet on the absence of a spoken standard [I]; content policy [V-doc: docs/curriculum/nb.md, Variety and orthography]; *(judgement)*.

### `dialect-recognition`
- **Form:** The main dialect areas (East, West, Trøndelag, North) recognised by a few markers: the word for "I" (*jeg* in the East; *eg* in much of the West; *æ* in Trøndelag and the North) [I], the *r* (tapped in the East and North, uvular in the West and South), the melody (`dialect-melodies`), and feminine and plural endings.
- **Use:** Following dialect speech on national TV, at work and in school, where dialects are normal [I].
- **Pitfalls:** All learners assume dialect speech is incorrect or a different language. Learners who mostly hear Oslo speech freeze at the first Western clip. [I]
- **Teach and prove:** Recognition only: listen-and-choose the area, comprehension questions on tagged clips. No production.
- **Sources:** Språkrådet [I]; Kristoffersen (2000) [I]; dialect use in public life [V-doc: docs/curriculum/nb.md, Variety and orthography].

### `nynorsk-recognition`
- **Form:** Frequent Nynorsk forms that differ from Bokmål: pronouns *eg*, *kva*, *kven*; negation *ikkje*; infinitives in *-a* or *-e*; masculine plural *-ar* and feminine plural *-er*; *ho* for "she"; spellings such as *frå*, *ein*, *eit* [I].
- **Use:** Reading NRK articles, captions and public texts in Nynorsk; Nynorsk is the main written form of about 11% of pupils (11.1% in 2025, SSB [V-doc: docs/curriculum/nb.md, Variety and orthography]); its share of NRK-TV airtime (about 18%) is [I], not given by the SSB source. Never required in production; a Nynorsk form in a Bokmål answer gets a note, not a fail.
- **Pitfalls:** Learners mistake Nynorsk for spelling errors or for Danish. Learners who read much Nynorsk may mix forms into Bokmål writing. [I]
- **Teach and prove:** Recognition only: read-and-match to Bokmål, comprehension questions on tagged texts.
- **Sources:** SSB målformstatistikk via the map [V-doc: docs/curriculum/nb.md, Variety and orthography and §7]; Nynorsk forms [I]; grading policy [V-doc: docs/languages/nb.md §1].

## B2

### `passive-choice`
- **Form:** Two passives. The s-passive adds -s to the infinitive and present (selges, kan selges, må gjøres); its past forms in -s (solgtes) are rare and formal. The bli-passive is blir, ble, har blitt or er blitt plus the past participle (blir solgt, ble solgt, har blitt solgt). After a modal both are possible: kan gjøres and kan bli gjort. The agent, when named, follows av. være plus participle (er stengt) is a state, not an event [I].
- **Use:** The s-passive is the default for rules, instructions, signs, recipes, general and repeated statements and after modals; the bli-passive for a single event, a result and the past. The perfect is har blitt (spoken and written) or er blitt (more formal) [I]. Writers choose the passive to drop an unknown or obvious agent; Språkrådet's plain-language advice prefers active verbs where the agent is known [I].
- **Pitfalls:** English speakers use er plus participle for an event (reading "is sold" as er solgt, which means "has been sold / is in a sold state"). Spanish, Portuguese and French speakers transfer the reflexive passive (se vende, vende-se, se vend) as a reflexive seg, which is wrong; the -s ending is the Norwegian equivalent. Chinese speakers avoid the passive (the bèi passive is often adverse) and Hindi speakers may map the jaana passive onto bli for general rules where the s-passive is usual [I]. Everyone: the past of the s-passive (solgtes) is produced where speech uses ble plus participle.
- **Teach and prove:** Choose-the-form (s-passive vs bli-passive in a sign, a recipe, a news event); transform active to passive and back; typed fill-blank of the participle. One productive use = one correctly formed passive of the right type for the context, typed or spoken.
- **Sources:** NRG, chapter on passive [I]; map row `passive-choice` and prerequisites `s-passive`, `bli-passive` [V-doc docs/curriculum/nb.md]; Språkrådet klarspråk [I for the active-verb advice; page read for its topics only, V https://sprakradet.no/klarsprak/].

### `participles-as-adjectives`
- **Form:** Present participle in -ende, invariable (smilende, sovende, voksende). Past participle before a noun takes adjective endings: weak -et verbs keep -et in the indefinite singular and add -ede in the definite and plural (kastet, kastede); -t verbs add -e (kjøpt, kjøpte); strong participles in -et change to -ne (skrevet, skrevne; stjålet, stjålne) [I]. Double definiteness applies (den, det, de before the adjective and the suffix on the noun).
- **Use:** Compact description in writing and news (closed, stolen, growing, the stated reason). Present participles describe ongoing properties; they are not a progressive tense and not a gerund. In speech, a relative clause with som is more common than a long participle [I].
- **Pitfalls:** English speakers use -ende where Norwegian needs an infinitive or a noun (a gerund subject, "swimming is fun") and Portuguese and Spanish speakers map -ndo the same way [I]. All learners add -e to -ende (*-endee) or forget the -ne / -ede plural forms; French speakers over-agree the present participle by analogy with adjectives in -ant. Chinese speakers omit the adjective endings altogether.
- **Teach and prove:** Choose-the-form (kastet / kastede, skrevet / skrevne) in indefinite, definite and plural frames; transform a som-clause into a participle and back. One productive use = one correctly inflected participle before a noun in a typed answer.
- **Sources:** NRG, adjectives and participles [I]; map row `participles-as-adjectives` [V-doc docs/curriculum/nb.md].

### `past-conditional`
- **Form:** Condition: hvis (or dersom) plus hadde plus past participle. Result: ville ha plus participle, often shortened in speech to ville'a [I]. Spoken shortcut: hadde in both halves (hadde ... hadde). A fronted condition makes the main clause start with its verb (inversion), sometimes after så [I].
- **Use:** Unreal conditions about the past: regret, reproach, speculation about what would have happened. The double-hadde pattern is the normal spoken one and is accepted in writing [I]; ville ha is more explicit and more written.
- **Pitfalls:** English speakers put "would have" into the hvis clause (*hvis jeg ville ha visst). Chinese speakers omit hadde because tense is not marked; Hindi speakers transfer the agar ... hota pattern and lose the auxiliary [I]. Spanish, Portuguese and French speakers know the pattern (pluperfect in the condition) but forget the inversion after the fronted clause. Learners also read hadde ... hadde as two real past events.
- **Teach and prove:** Choose-the-form (hadde vs ville ha in each half); transform a real past event into an unreal condition; typed fill-blank of the participle; Say-it with a regret scene. One productive use = one complete unreal past condition with correct auxiliaries and word order.
- **Sources:** NRG, conditional clauses [I]; spoken-usage note [I]; map row `past-conditional` [V-doc docs/curriculum/nb.md].

### `verb-first-conditionals`
- **Form:** The conditional clause has no hvis; the finite verb comes first: hadde, var, skulle, kunne, or a present verb (blir, får, regner) [I]. The main clause that follows starts with så or with its own verb (inversion). Labels: "finite verb + subject + rest, then (så) + verb".
- **Use:** Formal speech and writing, news and set phrases; the past forms (hadde, var, skulle) are the most frequent [I]. It is the Norwegian counterpart of English "had I known", but it also works with the present tense, which English does not allow.
- **Pitfalls:** Learners read the clause as a yes/no question (the order is the same); this is the main error for Chinese, Hindi and Spanish speakers, whose languages do not mark conditions by verb order [I]. English speakers know only the past type and miss present-tense ones. French and Portuguese speakers produce it without the inverted main clause.
- **Teach and prove:** Mainly recognition: choose the meaning (question or condition) in reading; transform hvis-clauses to verb-first in writing. One productive use = one verb-first condition with correct main-clause inversion in a typed writing item.
- **Sources:** NRG, conditional clauses and word order [I]; map row `verb-first-conditionals` [V-doc docs/curriculum/nb.md].

### `nominalisation`
- **Form:** -ing (vurdering, behandling; en or ei), -else (forståelse, opplevelse; mostly en), -het (frihet, sikkerhet; en), -sjon in loans (situasjon; en), -ning (åpning), -nad (søknad), -skap (vennskap; mostly et), and bare verb stems as neuter nouns (et kjøp, et løp) [I]. Nominal style stacks such nouns with prepositions (av, for, om, til).
- **Use:** News, reports and official letters, where processes become nouns. Plain-language advice (klarspråk) recommends verbs instead of long noun chains [I], so the learner reads the nominal style and writes it sparingly.
- **Pitfalls:** Gender of the derived noun: -ing nouns are feminine or masculine (ei/en vurdering), -het and -else masculine, -skap usually neuter; Spanish, Portuguese and French speakers guess gender from their own suffixes (-ción, -ção, -tion are feminine) [I]. English speakers use the infinitive or -ende where a noun is needed. Chinese and Hindi speakers find stacked prepositional phrases hard to parse.
- **Teach and prove:** Word-formation items (verb or adjective to noun, with gender); transform a verb clause into a noun phrase and back (the plain-language rewrite). One productive use = one correctly derived noun with correct gender and article in a typed answer.
- **Sources:** NRG, word formation [I]; Språkrådet klarspråk [I for the advice]; map row `nominalisation` [V-doc docs/curriculum/nb.md].

### `modal-perfect-hearsay`
- **Form:** Modal plus ha plus participle: skal ha (reportedly, it is said), må ha (must have, inference), kan ha (may have), kan ikke ha (cannot have). Present hearsay: skal plus være or another infinitive. Past forms: skulle ha (should have, or reportedly, by context), burde ha (ought to have) [I]. Companion adverbs: visstnok, angivelig, ifølge [I].
- **Use:** News and gossip use skal ha to report a claim without vouching for it; må ha marks the speaker's inference; kan ha a possibility. The same skal ha can also mean future perfect (`future-perfect`), resolved by context [I].
- **Pitfalls:** English speakers read skal ha as future or obligation ("shall have") and miss the hearsay. French speakers express hearsay with the conditional (aurait) and look for a Norwegian conditional; Spanish and Portuguese use "según" or a conditional similarly [I]. Chinese speakers use a single adverb (jùshuō) and omit the modal. Hindi speakers mix up må ha (inference) and måtte (had to).
- **Teach and prove:** Choose the meaning (report, inference, possibility) in news listening; choose-the-form (skal ha / må ha / kan ha) for a given stance; transform a direct claim into a hedged report. One productive use = one modal perfect with the intended stance in a typed or spoken answer.
- **Sources:** NRG, modal verbs [I]; map row `modal-perfect-hearsay` [V-doc docs/curriculum/nb.md].

### `advanced-relatives`
- **Form:** hvis (whose; formal, mostly written, invariable); noe som (referring to a whole clause, English "which"); hvor and der for place, da for time after a time noun; preposition plus hvilken / hvilket / hvilke or plus hvem in formal writing (i hvilken) against the everyday som with the preposition at the end; det som (what, that which) [I].
- **Use:** Formal and written texts; speech prefers som with a stranded preposition and avoids hvis by rephrasing [I]. noe som is frequent in both registers.
- **Pitfalls:** English speakers use hva for "which" referring to a clause (*hva er bra) instead of noe som; Spanish and Portuguese speakers translate lo que / o que as hva in the same place [I]. French speakers map dont onto hvis even where dont is not possessive. Hindi speakers, with correlative jo ... vo, front the relative. Everyone: hvis means both "if" and "whose"; learners misread one as the other.
- **Teach and prove:** Choose-the-form (som, noe som, hvis, hvor, da, preposition + hvilken); transform stranded-preposition relatives into formal ones and back. One productive use = one correct noe som or hvis relative in a typed answer.
- **Sources:** NRG, relative clauses [I]; map row `advanced-relatives` [V-doc docs/curriculum/nb.md].

### `group-genitive`
- **Form:** The -s attaches to the last word of the whole possessor phrase, not to the head noun (the textbook label: kongen av Norges) [I]. No apostrophe, except after a name ending in -s, -x or -z (Lars') [I]. The possessed noun after a genitive is indefinite (no suffix). Alternatives: definite noun plus til or av, or preposition phrases (på, i) for things.
- **Use:** Written and formal style; in speech, long possessors are almost always replaced by til plus the owner [I]. The group genitive appears in news, titles and set names.
- **Pitfalls:** English speakers add an apostrophe (*Olas' or *Ola's) [I]. English, Spanish, Portuguese and French speakers add the definite suffix after the genitive (*Olas bilen). Chinese and Hindi speakers, whose possessive markers (de, kaa/kii/ke) follow the whole phrase, transfer the position well but may add -s twice [I].
- **Teach and prove:** Choose-the-form (where the -s goes; with or without suffix); transform til-phrases into genitives and back. One productive use = one correct group or ordinary genitive in a typed written answer.
- **Sources:** NRG, genitive [I]; map row `group-genitive` and prerequisite `possession-with-til` [V-doc docs/curriculum/nb.md].

### `particle-vs-prefix-verbs`
- **Form:** Pairs of a particle verb (verb + stressed particle) and a prefixed verb with the same parts: bryte av / avbryte, gi ut / utgi, se over / overse, kjøre over / overkjøre, ta opp / oppta, holde opp / oppholde (seg) [I]. Attributive participles of particle verbs normally take the prefixed form (lagt ned → nedlagt; gitt ut → utgitt) [I].
- **Use:** The particle verb is usually literal and everyday; the prefixed verb is figurative, formal or has drifted in meaning (overse = overlook, se over = check through) [I]. Writers choose the prefixed form in formal texts and participles.
- **Pitfalls:** Learners of all backgrounds assume the two forms mean the same; English speakers mistake overse for "oversee" (a false friend) [I]. Chinese and Hindi speakers find the stressed particle hard to hear. Spanish, Portuguese and French speakers prefer the prefixed (Latinate-feeling) form in speech, which sounds stiff.
- **Teach and prove:** Choose-the-form between the two members of a pair in a frame; match each to its meaning; transform a particle verb to its participle form. One productive use = one correctly chosen member of a pair in a typed answer.
- **Sources:** NRG, particle verbs and prefixed verbs [I]; map row `particle-vs-prefix-verbs` [V-doc docs/curriculum/nb.md].

### `topicalisation-and-fronting`
- **Form:** The field model: first position (forfelt) holds exactly one constituent, then the finite verb (V2), then the middle field (subject if not first, sentence adverbs, objects), then the end field. Anything can be fronted: an object (often det, den, dette, sånt), an adverbial, a subordinate clause; the subject then follows the verb [I].
- **Use:** The first position links to the previous sentence (det, da, derfor), sets contrast or topic, and frames time and place. Fronting the object det is very frequent in speech [I]. It shapes cohesion at B2 and C1 (`written-cohesion`).
- **Pitfalls:** English, Spanish, Portuguese and French speakers keep subject before verb after a fronted element (verb third) [I]. Hindi speakers move the verb to the end; Chinese speakers, whose language is topic-prominent, front naturally but without the verb-second order. Learners also front two constituents at once.
- **Teach and prove:** Reorder-the-words items starting from a given element; choose which element should go first given the previous sentence; Say-it with contrast. One productive use = one non-subject fronted with correct V2 in a typed or spoken answer.
- **Sources:** NRG, word order and the field model [I]; map rows `topicalisation-and-fronting`, `connector-adverbs-and-inversion`, `object-shift` [V-doc docs/curriculum/nb.md].

### `bokmaal-optional-forms`
- **Form:** Official choices within Bokmål: feminine or masculine forms of feminine nouns (ei bok / boka against en bok / boken); -a or -et in the past tense and past participle of the kaste group (kasta / kastet); spelling pairs such as frem / fram, bro / bru, syv / sju [I]. The 2005 reform allowed syv again but not tyve, per SNL [V https://snl.no/riksmål]. Forms not allowed in today's Bokmål (older or Danish forms) are a separate matter (`older-norms-and-riksmaal`).
- **Use:** Every official form is accepted in grading (map policy); Okiri content uses a moderate set (feminine everyday nouns, -et past) [V-doc docs/curriculum/nb.md header]. A writer should be consistent within one text; mixing boka and boken in one text reads as careless [I].
- **Pitfalls:** All learners mix forms within a text. Learners who also know Danish or Swedish bring in non-Bokmål forms; AI-generated text has the same risk (Danish contamination) [V-doc docs/languages/nb.md §7]. English speakers assume one "correct" spelling and mark others wrong in peer review; Spanish, Portuguese and French speakers over-apply feminine forms after learning ei [I].
- **Teach and prove:** Spot-the-inconsistency items in a short text; choose a consistent set; typed rewrite into one chosen style. One productive use = a typed text of several sentences with consistent optional forms (any official set).
- **Sources:** Norsk Ordbank (CC BY 4.0) [V-doc docs/curriculum/nb.md, licence read 8 December 2026]; Språkrådet 2005 norm [I]; SNL "riksmål" on the 2005 reform [V https://snl.no/riksmål, read 9 December 2026].

### `future-perfect`
- **Form:** vil ha, skal ha or kommer til å ha plus past participle; in speech, the present perfect with a time word (innen, til da, før) is the usual choice [I].
- **Use:** What will be completed by a future point: deadlines, plans, predictions. vil ha is neutral-formal, skal ha planned, kommer til å ha predictive [I].
- **Pitfalls:** vil ha plus a noun means "want" (want to have), so learners misread or produce ambiguity; English speakers translate "will have" literally everywhere. skal ha also means hearsay (`modal-perfect-hearsay`). Spanish, Portuguese and French speakers overuse the compound future where Norwegian prefers the present perfect plus time word; Chinese speakers omit the perfect (using yǐjīng only) [I].
- **Teach and prove:** Choose-the-form (present perfect + time word vs vil ha + participle) by register; choose the meaning (want, hearsay, future perfect). One productive use = one correct future-perfect or present-perfect-with-deadline answer, typed or spoken.
- **Sources:** NRG, tense and modal verbs [I]; map row `future-perfect` [V-doc docs/curriculum/nb.md].

### `aspectual-periphrases`
- **Form:** *være i ferd med å* + infinitive (in the process of, about to); *holde på å* + infinitive (nearly, about to) against *holde på med å* (busy doing, `progressive-and-habitual`); *bli* + present participle for staying in a position (*bli sittende*, *bli stående*); *komme* + present participle of a motion verb for the manner of arriving (*komme gående*, *komme kjørende*) [I]. The participles are present participles in *-ende* (`participles-as-adjectives`) [I].
- **Use:** News, narrative and careful speech; *holde på å* is frequent in speech for near-misses [I]. Recognition first (B2 reading and listening), production after.
- **Pitfalls:** Learners confuse *holde på å* (nearly) with *holde på med å* (busy doing) [I]. en speakers read *kom gående* word by word; es and pt-BR speakers use their gerund (*venir andando*, *vir andando*) as a model, which helps, but pick the wrong participle form [I]; fr speakers have no participle pattern for this [I]; hi and zh-Hans speakers express manner with a separate verb [I].
- **Teach and prove:** Items: choose the meaning (nearly, busy, in progress), match the periphrasis to a picture, typed fill-blank. One productive use = one correct periphrasis in a typed or spoken item after the recognition items are passed.
- **Sources:** NRG, aspect and phase verbs [I]; map coverage row g-aspectual-periphrases [V-doc: docs/curriculum/nb.md].

### `news-and-media-vocab`
- **Form:** Broadcast and press words: nyheter, nyhetssending, kringkasting, redaksjon, journalist, kilde, pressemelding, overskrift, ingress, sak, ifølge, NRK (Norsk rikskringkasting) [I]. Frequency band about ranks 3,000–5,000 of the Okiri list (B2 target ~5,000 cumulative lemmas) [V-doc docs/curriculum/nb.md §3].
- **Use:** Following TV and radio news and reading news sites; the wording of reports (opplyser, bekrefter, melder).
- **Pitfalls:** False friends: aktuell (topical, relevant; not "actual"), eventuelt (possibly), sak (case, story, matter) for English speakers; Spanish and Portuguese speakers map aktuell to actual/atual (current) correctly but over-use it [I]. Gender of compounds follows the last part.
- **Teach and prove:** Match word to meaning; listen-and-choose from a headline; typed fill-blank. One productive use = the word used correctly in a typed summary sentence of a news item.
- **Sources:** CEFR Companion Volume via `can-do.md` [V-doc: docs/curriculum/can-do.md]; word list [I]; frequency band [V-doc docs/curriculum/nb.md §3].

### `society-politics-vocab`
- **Form:** Stortinget, regjeringen, statsminister, departement, fylke, kommune, stortingsvalg, kommunevalg, parti, velferdsstaten, NAV, Sametinget [I]. Band about ranks 3,000–5,000 [V-doc docs/curriculum/nb.md §3].
- **Use:** News, civic life, letters from public bodies. Sámi institutions are named respectfully and accurately (sensitivity notes) [V-doc docs/languages/nb.md §6].
- **Pitfalls:** departement means ministry, not a region (French département, Spanish departamento are false friends) [I]; kommune is a municipality, not a commune in the French sense. English speakers translate Storting as parliament and miss the definite form Stortinget used as a name.
- **Teach and prove:** Match institution to role; typed fill-blank; choose-the-word in a news frame. One productive use = correct use in a typed explanation of a civic process.
- **Sources:** CEFR via `can-do.md` [V-doc: docs/curriculum/can-do.md]; institutional facts [I]; sensitivity notes [V-doc docs/languages/nb.md §6].

### `business-and-economy-vocab`
- **Form:** selskap, bedrift, firma, aksje, børs, arbeidsmarkedet, arbeidsledighet, lønnsoppgjør, fagforening, oljefondet (officially Statens pensjonsfond utland), eksport, handel [I]. Band about ranks 3,000–5,000 [V-doc docs/curriculum/nb.md §3].
- **Use:** Economic news, the workplace, wage talks; the oil fund is a frequent and contested topic, handled with balanced sources [V-doc docs/languages/nb.md §6].
- **Pitfalls:** selskap means both company and party or social gathering; konkurs (bankruptcy) against konkurranse (competition); French speakers equate aksje with action correctly but may misuse aksjon (campaign, police action) [I].
- **Teach and prove:** Match word to meaning; typed fill-blank in a market report frame. One productive use = correct use in a typed answer about work or the economy.
- **Sources:** CEFR via `can-do.md` [V-doc: docs/curriculum/can-do.md]; word list and fund name [I].

### `science-environment-vocab`
- **Form:** klima, klimaendringer, utslipp, fornybar, vannkraft, strøm, elbil, fiskeri, oppdrett, havbruk, forskning, helse [I]. Band about ranks 3,000–5,000 [V-doc docs/curriculum/nb.md §3].
- **Use:** Environment and research news; hydropower and electric cars are distinctively Norwegian topics [I].
- **Pitfalls:** strøm means both electricity and current; miljø means both environment and milieu (arbeidsmiljø); long compounds must be split for reading (klimagassutslipp) [I]. Chinese and Hindi speakers find compound decoding hardest.
- **Teach and prove:** Compound-splitting items; match word to meaning; typed fill-blank. One productive use = correct use in a typed summary of an environment item.
- **Sources:** CEFR via `can-do.md` [V-doc: docs/curriculum/can-do.md]; word list [I].

### `arts-culture-vocab`
- **Form:** roman, novelle, dikt, forfatter, forestilling, utstilling, anmeldelse, anmelder, terningkast (the die-score used in press reviews), serie, film, konsert [I]. Band about ranks 3,000–5,000 [V-doc docs/curriculum/nb.md §3].
- **Use:** Reviews, recommendations and talk about books, film and music.
- **Pitfalls:** novelle means short story, not novel (English novel, Spanish novela, Portuguese novela are false friends; roman is the novel) [I]. English speakers confuse anmeldelse (review) with a police report (anmeldelse also means a report to the police) [I].
- **Teach and prove:** Match word to meaning; typed fill-blank in a review frame. One productive use = correct use in a typed short review.
- **Sources:** CEFR via `can-do.md` [V-doc: docs/curriculum/can-do.md]; word list and terningkast convention [I].

### `word-building`
- **Form:** Prefixes u- (negation), mis-, van- (bad), gjen- (again), sam- (together), for- (several meanings); suffixes -lig, -som, -bar, -løs, -fri, -messig, -aktig, -er (agent), -inne (dated feminine agent), plus the noun suffixes of `nominalisation`. Multi-part compounds with linking -s- or -e- [I].
- **Use:** Guessing unknown words in reading and forming new ones; Norwegian coins compounds freely, so word-building multiplies the learner's vocabulary [I].
- **Pitfalls:** Writing compounds apart (særskriving), which changes or breaks the meaning: English speakers above all, also Spanish, Portuguese and French speakers who use noun-preposition-noun [I]. Chinese speakers handle compounding well but miss the linking -s-. Everyone over-applies u- to words that do not take it.
- **Teach and prove:** Word-formation items (build the word from a definition); compound-splitting; spot the særskriving error. One productive use = one correctly formed derived word or compound in a typed answer.
- **Sources:** NRG, word formation [I]; map rows `word-building`, `compound-nouns` [V-doc docs/curriculum/nb.md].

### `contrastive-focus-accent`
- **Form:** The main sentence stress moves to the word that is contrasted or corrected; the word keeps its own tonal accent, and the focus is realised with an extra pitch movement on it [I].
- **Use:** Correcting, contrasting and emphasising in speech without changing word order; also combined with fronting (`topicalisation-and-fronting`).
- **Pitfalls:** French speakers keep the stress at the end of the phrase; Spanish and Portuguese speakers mark contrast by word order alone; Hindi speakers use focus particles instead of stress; Chinese speakers may treat the pitch movement as a lexical tone and over-do it [I].
- **Teach and prove:** Listen-and-choose which word carries contrast; Say-it with a correction scene, feedback only. Pronunciation concepts are not counted for level-up (D8); recognition is the proof.
- **Sources:** Kristoffersen (2000), prosody [I]; map row `contrastive-focus-accent` [V-doc docs/curriculum/nb.md].

### `tonal-accent-in-production`
- **Form:** Accent 1 and accent 2 in frequent words, as in the minimal pairs tanken (the tank / the thought) and bønder / bønner (farmers / beans) [I]. Typical patterns: monosyllables plus the definite suffix keep accent 1; most native two-syllable words, infinitives in -e and many plurals in -er take accent 2 [I].
- **Use:** Sounding natural; the accents seldom distinguish meaning in context, and their melodies differ by dialect, so they are feedback-only and never marked wrong [V-doc docs/curriculum/nb.md §4].
- **Pitfalls:** English, Spanish, Portuguese, French and Hindi speakers produce one melody for all words. Chinese speakers hear pitch readily but may impose a tone on every syllable or over-weight the contrast [V-doc docs/curriculum/nb.md §5, itself I].
- **Teach and prove:** Imitation with feedback; listen-and-choose accent 1 or 2. Feedback only; no mastery credit (D8).
- **Sources:** Kristoffersen (2000), tonal accents [I]; map §4 and row `tonal-accent-in-production` [V-doc docs/curriculum/nb.md].

### `argument-connectors`
- **Form:** Adverbs that take the first position and cause inversion: dessuten, i tillegg, derimot, likevel, imidlertid, derfor, altså, dermed, kort sagt, for det første, til slutt; coordinating conjunctions without inversion: og, men, for, så, eller; subordinators with subordinate order: fordi, selv om, siden [I].
- **Use:** Adding, contrasting, conceding and concluding in argument texts and discussion. imidlertid is formal and often sits after the verb rather than first [I]; for (because) is written-formal.
- **Pitfalls:** English, Spanish, Portuguese and French speakers forget inversion after an adverb connector (verb third); learners invert after og or men, which do not trigger inversion. Hindi speakers put the verb last after fordi correctly but also after adverbs. Chinese speakers pair connectors (fordi ... så) as in yīnwèi ... suǒyǐ, which is redundant [I].
- **Teach and prove:** Choose-the-connector; reorder-the-words after a connector; typed paragraph joining. One productive use = one adverb connector with correct inversion in a typed text.
- **Sources:** NRG, conjunctions and adverbs [I]; CEFR via `can-do.md` [V-doc: docs/curriculum/can-do.md].

### `concession-and-opposition`
- **Form:** selv om (clause), til tross for (noun phrase; til tross for at + clause), riktignok ... men, likevel, uansett, på den ene siden / på den andre siden, derimot, tvert imot [I].
- **Use:** Granting a point and then countering it in debate and essays.
- **Pitfalls:** selv alone means "even" or "self"; learners drop om. til tross for directly before a clause (without at) is a frequent error. Spanish, Portuguese and French speakers look for a subjunctive after selv om; English speakers confuse derimot (on the other hand, in contrast) with tvert imot (on the contrary) [I].
- **Teach and prove:** Choose-the-form (selv om / til tross for / til tross for at); typed transform joining two claims. One productive use = one correct concessive structure in a typed or spoken answer.
- **Sources:** NRG, concessive clauses [I]; CEFR via `can-do.md` [V-doc: docs/curriculum/can-do.md].

### `facilitating-a-discussion`
- **Form:** Lexical items and short chunks: innspill (input), tanker, enig, uenig, bygge videre på, hva med, noen flere, runde (a round of comments) [I].
- **Use:** Inviting others, linking to their ideas and keeping a group discussion going at school, work and in voluntary groups.
- **Pitfalls:** Direct imperatives to invite people sound bossy; learners used to honorific invitations may sound overly formal, while direct naming of people can sound pushy [I; behaviour-based, not tied to any nationality].
- **Teach and prove:** Scene target in a group discussion; choose the fitting move. One productive use = one appropriate facilitating move in a scene.
- **Sources:** CEFR Companion Volume, mediation scales, via `can-do.md` [V-doc: docs/curriculum/can-do.md]; chunks [I].

### `hedging-and-nuance`
- **Form:** nok (probably, after the finite verb), vel (I suppose, seeking agreement), kanskje, sannsynligvis, trolig, antakelig, muligens, visstnok; modals kan, må, skal ha (`modal-perfect-hearsay`); virke, se ut til [I].
- **Use:** Softening claims in discussion and writing; Norwegian discussion style values cautious claims [I].
- **Pitfalls:** nok as an adverb (probably) against nok as a quantity (enough): position decides. English speakers put kanskje before the verb in main clauses (verb third). Learners from all backgrounds over-hedge, stacking several adverbs. Chinese and Hindi speakers miss the attitude of vel [I].
- **Teach and prove:** Choose the hedge for a level of certainty; place nok and vel correctly in reorder items. One productive use = one correctly placed hedge in a typed or spoken answer.
- **Sources:** NRG, sentence adverbs and modal particles [I]; CEFR via `can-do.md` [V-doc: docs/curriculum/can-do.md].

### `online-collaboration`
- **Form:** Items of shared online work: innspill, kommentar, tråd, delt dokument, endring, forslag, legge til, enig med [I].
- **Use:** Linking one's contribution to others' in shared documents and chats, and handling disagreement in writing.
- **Pitfalls:** Over-formal comments (letter style) sound distant; very short comments can sound curt. English loans (deadline, update) are common but learners over-use them [I].
- **Teach and prove:** Scene target (reply in a shared-document thread); choose the fitting reply. One productive use = one appropriate written contribution in a scene.
- **Sources:** CEFR Companion Volume, online interaction scales, via `can-do.md` [V-doc: docs/curriculum/can-do.md]; items [I].

### `polite-disagreement`
- **Form:** Single words and labels: *enig* with *ikke helt*, the hesitation *tja*, the downtoner *litt*, *annerledes* (differently), *sikker* in a checking question, *men* after a concession; *jo* as the contradicting answer to a negative question [I].
- **Use:** Disagreeing in a consensus-minded culture: direct about facts, careful about people, often through a question [V-doc docs/curriculum/nb.md row, itself I]. Norwegian workplace hierarchy is flat; disagreeing with a manager is normal if polite [I].
- **Pitfalls:** Learners used to indirect disagreement may find the directness about facts blunt and avoid disagreeing; learners used to animated, overlapping debate can sound aggressive [I; behaviour-based, not tied to any nationality]. Using ja instead of jo after a negative question is a grammar error for everyone.
- **Teach and prove:** Scene target (disagree with a colleague); choose-the-response; jo vs ja items. One productive use = one appropriate disagreement move in a scene.
- **Sources:** CEFR via `can-do.md` [V-doc: docs/curriculum/can-do.md]; cultural note [I].

### `reformulating`
- **Form:** altså, det vil si (dvs.), med andre ord, jeg mener, eller rettere sagt, sagt på en annen måte [I].
- **Use:** Clarifying, correcting oneself and rephrasing for a listener.
- **Pitfalls:** altså has several uses (so, that is, I mean); learners use it only as "therefore". English speakers translate "I mean" literally in every position [I].
- **Teach and prove:** Choose-the-marker; Say-it with a rephrase scene. One productive use = one reformulation with a fitting marker in a spoken or typed scene.
- **Sources:** CEFR via `can-do.md` [V-doc: docs/curriculum/can-do.md]; markers [I].

### `relaying-detailed-arguments`
- **Form:** Reporting verbs hevde, påstå, mene, understreke, peke på, argumentere for, mene at; ifølge; at-clauses with subordinate word order (sentence adverb before the verb); optional tense backshift [I].
- **Use:** Passing on arguments from a text or meeting in one's field, attributing each claim.
- **Pitfalls:** påstå implies doubt about the claim, unlike neutral hevde or mene; English speakers use påstå for "state" [I]. Main-clause order inside at-clauses (ikke after the verb) for English, Spanish, Portuguese and French speakers.
- **Teach and prove:** Mediation task: summarise a text with attributions; choose the reporting verb by stance. One productive use = one correctly attributed claim with correct at-clause order.
- **Sources:** CEFR Companion Volume, mediation scales, via `can-do.md` [V-doc: docs/curriculum/can-do.md]; verbs [I].

### `structuring-an-argument`
- **Form:** for det første, dernest, deretter, på den ene siden, på den andre siden, for og imot, avslutningsvis, konklusjon, drøfte (the essay verb: to discuss) [I].
- **Use:** Argument texts and spoken presentations; the B1–B2 Norskprøven writing task asks for an opinion text [I].
- **Pitfalls:** Learners list arguments without signposts, or use English-style signposts translated literally. Inversion after fronted signposts (`argument-connectors`) [I].
- **Teach and prove:** Order the paragraph parts; typed argument text with a frame. One productive use = a typed argument with introduction, two weighed points and conclusion.
- **Sources:** CEFR via `can-do.md` [V-doc: docs/curriculum/can-do.md]; Norskprøven B1–B2 writing task [I].

### `verb-noun-collocations`
- **Form:** ta en beslutning / avgjørelse, fatte et vedtak, ta hensyn til, legge vekt på, stille et spørsmål, holde et foredrag, ta kontakt, ta ansvar, gjøre en innsats [I].
- **Use:** Fixed verb-noun pairs of everyday and written Norwegian; the verb cannot be swapped.
- **Pitfalls:** English speakers say *lage en beslutning (make a decision) and *gi et foredrag; French speakers transfer faire and say *gjøre et spørsmål for stille et spørsmål; Spanish and Portuguese speakers transfer tomar as ta, which often works (ta en beslutning) and sometimes does not [I]. Chinese and Hindi speakers use a general verb (gjøre, ha) for all pairs.
- **Teach and prove:** Choose the verb for a noun; typed fill-blank. One productive use = one correct collocation in a typed answer.
- **Sources:** CEFR via `can-do.md` [V-doc: docs/curriculum/can-do.md]; collocations [I].

### `professional-writing-register`
- **Form:** Work emails with Hei plus first name, closings Vennlig hilsen or Med vennlig hilsen (mvh), du throughout; applications (søknad) and CVs; reports in plain style [I]. The language act requires public bodies to communicate "på eit klart og korrekt språk som er tilpassa målgruppa" (§ 9) [V lovdata].
- **Use:** Work emails, job applications and short reports; the plain, friendly style recommended by Språkrådet's klarspråk work [I].
- **Pitfalls:** Over-formality is the main error: letter formulas from English (Dear Sir), French, Spanish, Portuguese, Hindi or Chinese business writing, De as a polite form, and long nominal sentences [I]. Too-casual chat style is the opposite error.
- **Teach and prove:** Typed email or application paragraph in a scene; choose the fitting opening and closing. One productive use = one typed work email with appropriate register.
- **Sources:** Språklova § 9 [V https://lovdata.no/dokument/NL/lov/2021-05-21-42, read 9 December 2026]; Språkrådet klarspråk [V page exists, https://sprakradet.no/klarsprak/; content I].

### `everyday-colloquial-norwegian`
- **Form:** Eastern spoken forms: a or hu for hun, n for han, dem as subject for de, sånn for slik, veldig, kjempe- as a prefix; chat spellings that follow speech (e for er, d for det, ka for hva in Western spelling); everyday swear words faen, helvete, jævla, dritt [I].
- **Use:** Understanding series, conversation and chat; light use in informal speech. Writing in dialect is normal in private messages [I].
- **Pitfalls:** Producing chat spellings or dem as subject in formal writing; judging the strength of swear words by their translation (religious swear words are common and milder than their English equivalents feel, sexual ones less used) [I]. Learners from all backgrounds.
- **Teach and prove:** Recognition: match colloquial form to standard form; informal chat scene for production. One productive use = one appropriate colloquial form in an informal scene (swearing never required).
- **Sources:** *(judgement)*; forms [I]; map row `everyday-colloquial-norwegian` [V-doc docs/curriculum/nb.md].

### `english-in-norwegian`
- **Form:** English loans integrated with Norwegian endings (jobben, chillet), mostly masculine gender [I]; some with Norwegianised spellings (kul) [I]; code-mixing in work, tech and youth speech.
- **Use:** Recognising loans and their pronunciation; knowing that Norwegians often switch to English with learners, and asking to keep Norwegian [I].
- **Pitfalls:** English speakers rely on English and accept the switch; learners assume an English word has English gender-free use (*en / et choice), or use English plural -s where Norwegian uses -er or zero. Hindi, Spanish, Portuguese and French speakers who know English pronounce loans the English way where Norwegians adapt them [I].
- **Teach and prove:** Recognition of loans in clips; choose the Norwegian form (gender, plural); scene target asking to continue in Norwegian. One productive use = one correctly inflected loan or the keep-Norwegian request in a scene.
- **Sources:** [I] general knowledge; map row `english-in-norwegian` [V-doc docs/curriculum/nb.md].

## C1

### `participial-constructions`
- **Form:** Long attributive participle phrases between the determiner and the noun (pattern: den + av-phrase or adverbial + participle + noun), compressed non-finite clauses with etter å ha plus participle and ved å plus infinitive, and the present participle with a complement (stadig voksende) [I].
- **Use:** Formal writing, law, reports and quality journalism; speech unpacks them into som-clauses [I]. Plain-language guidance advises against long ones [I].
- **Pitfalls:** Readers lose the head noun at the end of a long phrase: Chinese speakers handle prenominal modifiers well (positive transfer), English, Spanish, Portuguese, French and Hindi speakers less so [I]. In production, learners build such phrases in speech, which sounds stilted.
- **Teach and prove:** Mainly recognition: find the noun and paraphrase the phrase as a som-clause; transform som-clauses to participle phrases in a writing task. One productive use = one correct etter å ha / ved å construction or short participle phrase in a typed formal text.
- **Sources:** NRG, participles and non-finite constructions [I]; map row `participial-constructions` [V-doc docs/curriculum/nb.md].

### `subject-and-verb-ellipsis`
- **Form:** Dropped subject pronouns (often jeg or det) and dropped auxiliaries at the start of casual utterances and messages: verb-first fragments such as vet ikke, skal bare, ble sittende [I]. The omitted element is the first-position one, so the rest keeps V2 order [I].
- **Use:** Casual speech, chat, diary and notes; not in formal writing [I].
- **Pitfalls:** Spanish, Portuguese and Hindi speakers, whose languages drop subjects freely, overgeneralise the drop to formal writing and to non-initial positions; English speakers misread the fragment as an imperative or a question [I]. Chinese speakers also drop subjects freely and transfer the habit to formal texts.
- **Teach and prove:** Recognition: restore the missing subject or auxiliary; informal chat scene for production. One productive use = one appropriate subject drop in an informal chat item (never in formal tasks).
- **Sources:** NRG, ellipsis [I]; map row `subject-and-verb-ellipsis` [V-doc docs/curriculum/nb.md].

### `fixed-subjunctive-forms`
- **Form:** Old present subjunctives, identical to the infinitive without -r, surviving in fixed formulas: leve (in cheers to the king or the country), bevare (in a blessing with Gud), skje (in the Lord's Prayer), være (in Gud være lovet), and det være seg (be it, whether) in formal writing; måtte for wishes [I].
- **Use:** Set phrases, toasts, religious language, formal and legal text; not productive [I].
- **Pitfalls:** Learners read the form as an infinitive or an error; English speakers know "long live", which helps; Spanish, Portuguese and French speakers try to extend the subjunctive to new verbs, which Norwegian does not allow [I]. Chinese and Hindi speakers have no model.
- **Teach and prove:** Recognition: choose the meaning of the formula; production limited to the whole fixed formula. Recognition-weighted; one productive use = one fixed formula used correctly in its scene (a toast, a 17 May cheer).
- **Sources:** NRG, mood [I]; map row `fixed-subjunctive-forms` [V-doc docs/curriculum/nb.md].

### `complex-sentence-architecture`
- **Form:** The field model applied to long sentences: heavy clauses go to the end field, extraposition with det (det er viktig at, det er klart at), one constituent in the first position, short middle field; chains of som- and at-clauses [I].
- **Use:** Readable long written sentences in reports and essays; Språkrådet advises short sentences and the main point first [I].
- **Pitfalls:** Hindi speakers put verbs at the end of long clauses; French, Spanish and Portuguese speakers build long sentences with stacked relatives and participles that Norwegian style finds heavy; English speakers misplace sentence adverbs in embedded clauses [I].
- **Teach and prove:** Rewrite a heavy sentence into a readable one; reorder clauses; typed formal paragraph. One productive use = one typed complex sentence with at least two subordinate clauses, correct word order in each.
- **Sources:** NRG, the field model [I]; Språkrådet klarspråk [I]; map row `complex-sentence-architecture` [V-doc docs/curriculum/nb.md].

### `academic-lexicon`
- **Form:** General academic words: undersøkelse, drøfte, hypotese, forutsetning, sammenheng, vesentlig, følgelig, påvirke, kilde, metode, funn, konklusjon [I]. Band about ranks 5,000–8,000 (C1 target ~8,000+ cumulative lemmas) [V-doc docs/curriculum/nb.md §3].
- **Use:** Reports, essays, lectures and the Norskprøven C1 test [I].
- **Pitfalls:** False friends: konsekvent (consistent, not "consequently"), eventuelt (possibly, if applicable), aktuell (relevant), kritikk (also review); drøfte (discuss pros and cons, not "drift") [I]. Latin-root transfer helps Spanish, Portuguese and French speakers but leads to calques.
- **Teach and prove:** Match word to meaning; choose by register; typed fill-blank in an academic frame. One productive use = correct use in a typed academic paragraph.
- **Sources:** CEFR via `can-do.md` [V-doc: docs/curriculum/can-do.md]; Norskprøven C1 [I]; word list [I].

### `proverbs-and-references`
- **Form:** Common proverbs and references named as labels: Asbjørnsen and Moe's folk tales (Askeladden, De tre bukkene Bruse), Ibsen, Prøysen's Teskjekjerringa, Egner's Kardemomme by [V-doc docs/content-sources/by-language/germanic-nordic.md §5.1], Janteloven (from Sandemose, 1933) [I], dugnad, 17. mai [I]. Proverbs themselves are quoted only from a cited source in content.
- **Use:** Recognising what natives allude to in conversation, media and humour.
- **Pitfalls:** Translating a reference literally and missing the allusion; presenting Janteloven or koselig as national character rather than as ideas Norwegians discuss [V-doc docs/languages/nb.md §6]. All learner backgrounds.
- **Teach and prove:** Recognition: match the reference to its source and meaning; explain it in a mediation item. One productive use = one reference correctly explained or used in a scene.
- **Sources:** CEFR via `can-do.md` [V-doc: docs/curriculum/can-do.md]; references [V-doc germanic-nordic.md §5.1; docs/languages/nb.md §6]; Janteloven date [I].

### `synonym-precision`
- **Form:** Near-synonym sets: viktig / vesentlig / avgjørende; øke / stige / vokse; begynne / starte / innlede; slutte / stoppe / avslutte; mene / synes / tro; forskjell / ulikhet [I]. Band about ranks 5,000–8,000 [V-doc docs/curriculum/nb.md §3].
- **Use:** Choosing the word with the right meaning, register and collocation (stige for prices and water, vokse for living things and economies) [I].
- **Pitfalls:** mene, synes and tro for opinion: synes for personal experience, tro for belief or guess, mene for a considered view; English "think" maps to all three [I]. Spanish, Portuguese and French speakers choose the Latinate member (starte, avslutte) everywhere.
- **Teach and prove:** Choose-the-word in a frame; explain the difference. One productive use = one correctly chosen near-synonym in a typed answer.
- **Sources:** CEFR via `can-do.md` [V-doc: docs/curriculum/can-do.md]; sets [I].

### `colloquial-lexicon`
- **Form:** Informal words: digg, teit, kjip, sykt and drit- as intensifiers, fett (cool, Eastern youth), kos and koselig, chille [I]. Generational and regional colouring. Drawn from bands 5–7 of the subtitle ranking where the written profile is much lower (spoken-only words) [V-doc: docs/curriculum/frequency/nb.md, Lessons and feed]; the Okiri clip pool re-ranks them later.
- **Use:** Films, series, youth speech and chat; mostly recognition.
- **Pitfalls:** Using dated slang or slang in formal contexts; reading drit- and sykt literally (dirt, sick) instead of as intensifiers. English speakers misread sykt as illness [I].
- **Teach and prove:** Recognition: match word to meaning and register; informal scene for optional production. One productive use = one appropriate colloquial word in an informal scene.
- **Sources:** CEFR via `can-do.md` [V-doc: docs/curriculum/can-do.md]; words [I].

### `expressive-intonation`
- **Form:** Pitch range, timing and final movement for surprise, irony, impatience and emphasis, layered on the dialect's own melody and the tonal accents [I].
- **Use:** Understanding attitude in speech, especially with particles (`modal-particle-combinations`) and irony.
- **Pitfalls:** Learners read a Western or Northern rising end as a question or surprise (`dialect-melodies`); Spanish, Portuguese and French speakers bring wider pitch ranges that sound over-excited; Chinese speakers may suppress intonation to protect tones; Hindi speakers transfer their question rise [I].
- **Teach and prove:** Listen-and-choose the attitude; imitation with feedback. Pronunciation: feedback only, not counted for level-up (D8).
- **Sources:** Kristoffersen (2000), intonation [I]; map row `expressive-intonation` [V-doc docs/curriculum/nb.md].

### `regional-pronunciation`
- **Form:** Main dialect features: dropped final vowels (apocope) in Trøndelag (kast for kaste); palatalised consonants (ll, nn, dd, tt) in the North and Trøndelag; uvular r in the West and South; dialect forms of jeg (eg, æ, je) and ikke (ikkje, itj) [I].
- **Use:** Following the main dialects at natural speed in media; dialects are normal on TV and at work [V-doc docs/languages/nb.md §0, itself I].
- **Pitfalls:** Learners take dialect forms for errors or for another language; French speakers recognise the uvular r (positive) [V-doc docs/curriculum/nb.md §5, itself I]. All learners struggle with apocope and palatalisation at speed.
- **Teach and prove:** Listen-and-choose the dialect area; match dialect form to Bokmål form. Recognition only (pronunciation, D8).
- **Sources:** Kristoffersen (2000), dialect variation [I]; map row `regional-pronunciation` [V-doc docs/curriculum/nb.md].

### `modal-particle-combinations`
- **Form:** Combinations and stressed uses: jo vel, nok vel, vel da, bare da, jo da (jada / jodå), ja vel (javel), jaså; stressed against unstressed da and jo [I].
- **Use:** Fine attitudes: reassurance, mild protest, resignation, irony, surprise. jada can be friendly agreement or dismissive, by intonation [I].
- **Pitfalls:** Learners use single particles but freeze on combinations, or produce them in the wrong order; English, Spanish, Portuguese and Hindi speakers have no equivalent system; French speakers map donc and quand même partly; Chinese speakers map sentence-final particles (ba, ne) and over-use them [I].
- **Teach and prove:** Listen-and-choose the attitude; choose-the-combination in a dialogue frame. One productive use = one combination used appropriately in a spoken or typed scene.
- **Sources:** NRG, modal particles [I]; map row `modal-particle-combinations` [V-doc docs/curriculum/nb.md].

### `debate-and-persuasion`
- **Form:** nettopp, tvert imot, poenget er, motargument, imøtegå, svekke, styrke, rhetorical questions [I].
- **Use:** Arguing a case at length, anticipating objections; Norwegian public debate values factual tone over rhetoric [I].
- **Pitfalls:** Overstatement reads as aggressive; long rhetorical build-ups read as evasive. Tendencies across all backgrounds, sharper for learners from debate cultures that value rhetoric [I].
- **Teach and prove:** Scene target (debate a proposal); typed persuasive text. One productive use = an argued position that anticipates one objection, spoken or typed.
- **Sources:** CEFR via `can-do.md` [V-doc: docs/curriculum/can-do.md]; items [I].

### `explaining-cultural-references`
- **Form:** Reference items: dugnad, friluftsliv, allemannsretten, koselig, matpakke, hytte, 17. mai, russ, Janteloven [I]; defining structures (en type, det vil si, som betyr).
- **Use:** Explaining Norwegian culture to outsiders, and outsiders' culture to Norwegians.
- **Pitfalls:** Turning positive ideas into clichés or national character [V-doc docs/languages/nb.md §6]; translating instead of explaining. All backgrounds.
- **Teach and prove:** Mediation task: explain a reference to a named audience. One productive use = one accurate explanation in a typed or spoken mediation item.
- **Sources:** CEFR mediation scales via `can-do.md` [V-doc: docs/curriculum/can-do.md]; sensitivity notes [V-doc docs/languages/nb.md §6]; items [I].

### `idiomatic-fluency`
- **Form:** Idioms and fixed expressions as units, quoted only from a Bokmålsordboka expression entry, for example *ha is i magen* (stay calm; [V, https://ord.uib.no/bm/article/103845.json, read 2026-12-09]) and *ta seg vann over hodet* (take on more than one can manage; [V, https://ord.uib.no/bm/article/106192.json, read 2026-12-09]); particle verbs and particles in natural use.
- **Use:** Natural speech without searching for words; idioms carry register.
- **Pitfalls:** Literal translation of own-language idioms (English, Spanish, Portuguese, French, Hindi and Chinese calques alike); mixing two idioms; using a dated idiom [I].
- **Teach and prove:** Choose the idiom for a situation; complete the idiom; Say-it. One productive use = one idiom used correctly in context.
- **Sources:** CEFR via `can-do.md` [V-doc: docs/curriculum/can-do.md]; idioms [I].

### `irony-and-understatement`
- **Form:** Understatement as praise: ikke så verst, ikke dumt, greit nok, helt ok; irony with sikkert, jaså, ja da; a flat tone carries the irony [I].
- **Use:** Dry irony and understatement are common in Norwegian talk and media [I].
- **Pitfalls:** Taking understatement literally (ikke så verst heard as lukewarm); learners used to explicit praise may miss it, while learners used to understatement find it familiar [I; behaviour-based, not tied to any nationality]. Overdoing irony in writing.
- **Teach and prove:** Listen-and-choose the real meaning; online comment items. One productive use = one appropriate understatement in a scene.
- **Sources:** CEFR via `can-do.md` [V-doc: docs/curriculum/can-do.md]; forms [I].

### `steering-a-discussion`
- **Form:** Meeting items: ordstyrer, referent, dagsorden, sak, eventuelt (the any-other-business item), oppsummere, gå videre, taletid [I].
- **Use:** Chairing meetings in workplaces, associations and housing cooperatives, which follow a common meeting format [I].
- **Pitfalls:** eventuelt as an agenda item is unknown to learners; over-direct steering sounds authoritarian in a flat-hierarchy setting [I]. All backgrounds.
- **Teach and prove:** Scene target (chair a meeting item); choose the steering move. One productive use = one appropriate steering move in a scene.
- **Sources:** CEFR mediation scales via `can-do.md` [V-doc: docs/curriculum/can-do.md]; meeting items [I].

### `storytelling-and-anecdote`
- **Form:** Historic present in narration, plutselig, og så, liksom and bare as quotatives, direct speech with sa han / sa hun after the quote [I].
- **Use:** Vivid anecdotes with timing and listener involvement.
- **Pitfalls:** Switching tense unintentionally; quotative liksom over-used; English speakers translate "like" directly [I]. Chinese speakers omit tense entirely.
- **Teach and prove:** Spoken scene (tell an anecdote); order story parts. One productive use = a spoken anecdote with consistent tense and one quotative.
- **Sources:** CEFR via `can-do.md` [V-doc: docs/curriculum/can-do.md]; forms [I].

### `synthesis-of-sources`
- **Form:** ifølge, viser til, henviser til, derimot hevder, både ... og, mens, reporting verbs (`relaying-detailed-arguments`), citation conventions [I].
- **Use:** Combining several sources into one account with each claim attributed, as in study and work reports.
- **Pitfalls:** Losing attribution (plagiarism risk); overusing ifølge; at-clause word order [I]. All backgrounds.
- **Teach and prove:** Mediation task: two short texts into one summary with attributions. One productive use = one typed synthesis with every claim attributed.
- **Sources:** CEFR mediation scales via `can-do.md` [V-doc: docs/curriculum/can-do.md]; items [I].

### `wordplay-and-humour`
- **Form:** Puns on compounds and homographs, dialect humour, satire formats on NRK and TV 2 [I].
- **Use:** Recognising jokes in media and conversation; humour about dialects is never at the speaker's expense in Okiri's own voice [V-doc docs/languages/nb.md §6].
- **Pitfalls:** Missing the pun because a compound is read one way; taking satire literally; dialect jokes misread as mockery. All backgrounds [I].
- **Teach and prove:** Recognition: explain why it is funny; match pun to the two meanings. Recognition-weighted; one productive use = one explained pun.
- **Sources:** CEFR via `can-do.md` [V-doc: docs/curriculum/can-do.md]; sensitivity notes [V-doc docs/languages/nb.md §6]; formats [I].

### `written-cohesion`
- **Form:** Reference words dette, denne, det, slik, førstnevnte / sistnevnte, henholdsvis; connectors (`argument-connectors`); the first position of each sentence as the link to the previous one [I].
- **Use:** Long texts that read smoothly; new information late, known information first [I].
- **Pitfalls:** det against dette for referring back to a whole clause; repeated nouns instead of reference words; always starting with the subject (English, Spanish, Portuguese and French habit) [I]. Chinese and Hindi speakers repeat nouns.
- **Teach and prove:** Fix cohesion in a paragraph; choose the reference word. One productive use = one typed paragraph with correct reference words and varied first positions.
- **Sources:** NRG, text structure [I]; map row `written-cohesion` [V-doc docs/curriculum/nb.md].

### `register-switching`
- **Form:** Markers that shift register: slik / sånn, ikke sant, kjempe-, dem / de, written-like nominal style against spoken verbs, De (formal, recognition only) [V-doc docs/curriculum/nb.md header; forms I].
- **Use:** Moving between formal, neutral and informal Norwegian as the situation changes; in Norway the neutral register covers most situations [I].
- **Pitfalls:** Learners stay in one register; using De sounds old-fashioned or ironic; mixing spoken dem into writing [I]. All backgrounds, especially Hindi, Chinese, Spanish, Portuguese and French speakers used to marked formal address.
- **Teach and prove:** Rewrite a text for another audience; choose the register. One productive use = one appropriate register shift in a scene pair.
- **Sources:** CEFR via `can-do.md` [V-doc: docs/curriculum/can-do.md]; map header (De recognition only) [V-doc docs/curriculum/nb.md].

### `online-tone-and-register`
- **Form:** Dialect spellings in informal writing (ka, ikkje, kke), emoji, hehe, mvh in emails, capitals as shouting [I].
- **Use:** Adapting tone to platform and audience; written dialect is normal in informal online writing [I].
- **Pitfalls:** Copying dialect spellings into formal texts; misreading short replies as rude [I]. All backgrounds.
- **Teach and prove:** Choose the reply for a platform; rewrite a message. One productive use = one platform-appropriate message.
- **Sources:** CEFR online scales via `can-do.md` [V-doc: docs/curriculum/can-do.md]; items [I].

### `strong-language-awareness`
- **Form:** Swear words and their rough strength: dritt, faen, jævla, helvete, satan, and stronger insults; most common Norwegian swear words come from religion (the devil, hell) [I].
- **Use:** Understanding the strength of what is heard in series and conversation; recognition only, never required in production.
- **Pitfalls:** English speakers translate faen as a stronger word than its common use; learners from all backgrounds use swear words in the wrong company [I].
- **Teach and prove:** Recognition: rank by strength, match to situation. Recognition only.
- **Sources:** CEFR via `can-do.md` [V-doc: docs/curriculum/can-do.md]; items [I].

### `literary-and-journalistic-register`
- **Form:** Preterite narration, inverted quotation tags (sa han), ingress (lead) and nominal headlines, ifølge; literature in both written standards (Jon Fosse writes Nynorsk) [I].
- **Use:** Reading literary prose and quality journalism.
- **Pitfalls:** Reading headline ellipsis as an error; not recognising Nynorsk in literature [I]. All backgrounds.
- **Teach and prove:** Recognition: identify text type and features; summarise. Recognition-weighted; one productive use = one typed summary of a feature or article.
- **Sources:** CEFR via `can-do.md` [V-doc: docs/curriculum/can-do.md]; items [I].

### `multiethnolect-awareness`
- **Form:** Features of the urban multiethnolect of younger Oslo speakers: loanwords such as wolla, jalla, sjofe; non-V2 order after a fronted adverbial; generalised en [I]. Described as a variety, not an error; the popular pejorative label is not used in Okiri's voice [V-doc docs/languages/nb.md §6].
- **Use:** Recognising it in series, music and street speech, and knowing the public debate around it.
- **Pitfalls:** Learners copy it as "real Norwegian" or treat it as wrong; both miss its social meaning [I].
- **Teach and prove:** Recognition only: identify features and register. Never produced or graded.
- **Sources:** Sociolinguistic literature [I]; sensitivity notes [V-doc docs/languages/nb.md §6].

### `scandinavian-neighbour-languages`
- **Form:** Swedish (spoken close to Norwegian, easy to hear) and Danish (written close to Bokmål, hard to hear); false friends: rolig (no: calm / sv: fun), glass (sv: ice cream), frokost (da: lunch), rar (sv: sweet) [I].
- **Use:** Following Swedish and Danish media and colleagues as Norwegians do; mutual intelligibility is a social norm in Scandinavia [I].
- **Pitfalls:** Learners assume they must speak the neighbour language, or learn Danish forms into their Bokmål (contamination) [I]. All backgrounds.
- **Teach and prove:** Recognition: match neighbour words to Norwegian; listening items. Recognition only (map header).
- **Sources:** [I]; map header (recognition only) [V-doc docs/curriculum/nb.md].

### `officialese-and-plain-language`
- **Form:** Letters from NAV, Skatteetaten and municipalities: vedtak, klage, frist, innvilget, avslått, i henhold til, jf., vedrørende [I]. Public bodies must communicate clearly and adapted to the audience (språklova § 9) [V lovdata].
- **Use:** Reading official letters and contracts and explaining them in plain Norwegian.
- **Pitfalls:** klage means both complaint and appeal; missing a frist (deadline) or reading avslått wrongly; all backgrounds, especially learners from systems with very formal letters [I].
- **Teach and prove:** Mediation task: explain a letter in plain words; find the decision and deadline. One productive use = one typed plain-language explanation.
- **Sources:** Språklova § 9 [V https://lovdata.no/dokument/NL/lov/2021-05-21-42, read 9 December 2026]; items [I].

### `nynorsk-reading-fluency`
- **Form:** Nynorsk forms: eg, ikkje, kva, korleis, kven, frå, berre, noko, mykje, dei, ho, vere; masculine plurals -ar / -ane (bilar, bilane); infinitive in -e or -a [I]. Bokmål and Nynorsk are "likeverdige språk" (språklova § 4) [V lovdata]; central state bodies use at least 25 percent of each (§ 13) [V lovdata]; about 11% of pupils have Nynorsk as their main standard [V-doc docs/curriculum/nb.md header].
- **Use:** Reading Nynorsk news, literature and official texts at Bokmål speed; never required in production.
- **Pitfalls:** Reading Nynorsk forms as errors or as Danish; the language-form question is sensitive, so both standards are presented as equally legitimate [V-doc docs/languages/nb.md §6]. All backgrounds.
- **Teach and prove:** Recognition only: timed reading with comprehension; match Nynorsk to Bokmål forms.
- **Sources:** Språklova §§ 4, 13 [V https://lovdata.no/dokument/NL/lov/2021-05-21-42, read 9 December 2026]; SSB figure [V-doc docs/curriculum/nb.md]; forms [I].

## C2

### `older-norms-and-riksmaal`
- **Form:** Riksmål today is a conservative variant of Bokmål with no official status, normed privately by Det Norske Akademi for Språk og Litteratur since 1953 [V snl.no]. Key dates: the 1907 spelling reform [I, not on the SNL page]; the 1917 reform, 1929 renaming of riksmål and landsmål to bokmål and nynorsk, 1938 reform, 1981 reform admitting many riksmål forms as optional, 2005 reform [V snl.no, for 1917 to 2005 and the 1953 Akademi fact]. Older Dano-Norwegian features as labels: capitalised nouns, aa for å, soft consonant spellings (b, d, g after vowels), forms such as efter, nu, sne [I].
- **Use:** Reading older literature (Ibsen, the original folk-tale texts), conservative newspapers and writers, and understanding why spellings vary [V-doc docs/content-sources/by-language/germanic-nordic.md §5.1].
- **Pitfalls:** Learners copy older forms into their own Bokmål, or think modern Bokmål is "wrong" against riksmål; learners who know Danish confuse Dano-Norwegian with modern Danish [I]. All backgrounds.
- **Teach and prove:** Recognition only: match older forms to modern Bokmål; date a text by its spelling.
- **Sources:** Store norske leksikon, "riksmål" [V https://snl.no/riksmål, read 9 December 2026]; older-text features [I].

### `stylistic-word-order`
- **Form:** Marked orders for rhythm and emphasis: fronted objects and predicates, heavy constituents moved to the end field, extraposition with det, clefts with det er ... som, right dislocation with a pronoun first and the noun at the end in speech [I].
- **Use:** Controlling information structure across long sentences and texts; clefts are very frequent in Norwegian speech [I].
- **Pitfalls:** Overusing clefts in writing; English speakers under-use fronting; Spanish, Portuguese and French speakers transfer their dislocation patterns without V2; Hindi and Chinese speakers transfer topic-first order without inversion [I].
- **Teach and prove:** Rewrite for a given emphasis; choose the order that fits the context. One productive use = one typed marked order chosen correctly for a stated focus.
- **Sources:** NRG, word order and information structure [I]; map row `stylistic-word-order` [V-doc docs/curriculum/nb.md].

### `connotation-and-nuance`
- **Form:** Near-synonyms with different connotations, including loaded words in public debate (on immigration, climate, oil) and in the language-form debate (sidemål, målstrid) [I]. Band beyond ~8,000 lemmas (C2 target ~12,000+) [V-doc docs/curriculum/nb.md §3].
- **Use:** Choosing words that carry the intended stance; recognising slant in others' words.
- **Pitfalls:** Using a loaded word unaware of its charge; all backgrounds. Sensitive topics need balanced framing [V-doc docs/languages/nb.md §6].
- **Teach and prove:** Rank words by connotation; rewrite neutrally. One productive use = one neutral rewrite of a loaded phrase in a typed item.
- **Sources:** CEFR via `can-do.md` [V-doc: docs/curriculum/can-do.md]; examples [I]; sensitivity notes [V-doc docs/languages/nb.md §6].

### `rare-and-literary-lexicon`
- **Form:** Literary and dated words: ei as a negation (not), hin (that, yonder), thi (for, because), sedvane, anselig [I]. Beyond ~8,000 lemmas [V-doc docs/curriculum/nb.md §3].
- **Use:** Reading literature, essays and older texts.
- **Pitfalls:** Taking ei for the feminine article; using dated words in modern writing [I]. All backgrounds.
- **Teach and prove:** Recognition: match to modern equivalent. Recognition-weighted; one productive use = one correct paraphrase into modern Bokmål.
- **Sources:** CEFR via `can-do.md` [V-doc: docs/curriculum/can-do.md]; words [I].

### `prosody-for-precision`
- **Form:** Control of stress, tonal accent, rhythm and intonation together to signal fine distinctions (contrast, irony, scope of negation) [I].
- **Use:** Precise spoken expression at C2.
- **Pitfalls:** Residual first-language prosody: French phrase-final stress, Spanish and Portuguese syllable timing, Chinese tone transfer, Hindi question rise, English vowel reduction [I].
- **Teach and prove:** Imitation and Say-it with feedback only; not counted for level-up (D8).
- **Sources:** Kristoffersen (2000), prosody [I]; map row `prosody-for-precision` [V-doc docs/curriculum/nb.md].

### `regional-accents`
- **Form:** Strongly local dialects (inner valleys, coast, the far North), the multiethnolect and regional standard speech, at natural speed [I].
- **Use:** Following any Norwegian speaker; dialects are used everywhere in public life [V-doc docs/languages/nb.md §0, itself I].
- **Pitfalls:** Treating unfamiliar dialects as errors or as another language; all backgrounds [I].
- **Teach and prove:** Recognition only: listening items tagged by dialect area. Not scored for production (D8).
- **Sources:** CEFR via `can-do.md` [V-doc: docs/curriculum/can-do.md]; dialect notes [I].

### `allusion-and-wordplay`
- **Form:** Allusions to folk tales, literature, songs, advertising and political quotes; wordplay on compounds, dialect forms and Bokmål/Nynorsk pairs [I].
- **Use:** Understanding and making sophisticated allusions in conversation and writing.
- **Pitfalls:** Missing an allusion; forcing wordplay into formal texts [I]. All backgrounds.
- **Teach and prove:** Explain the allusion; recognition items. One productive use = one explained allusion or one apt allusion in a scene.
- **Sources:** CEFR via `can-do.md` [V-doc: docs/curriculum/can-do.md]; [I].

### `building-consensus`
- **Form:** forankring (anchoring a decision), medvirkning, felles løsning, kompromiss, enighet, dugnad as a frame [I].
- **Use:** Guiding complex discussions to agreement, central to Norwegian meeting culture [V-doc docs/curriculum/nb.md row, itself I].
- **Pitfalls:** Pushing a decision too fast reads as disrespectful; never voting or deciding reads as weak. All backgrounds [I].
- **Teach and prove:** Scene target (reach agreement in a meeting). One productive use = one consensus move that integrates two positions.
- **Sources:** CEFR mediation scales via `can-do.md` [V-doc: docs/curriculum/can-do.md]; cultural note [I].

### `explaining-how-a-text-works`
- **Form:** vinkling (news angle), framstilling, kilde, underforstått, ironisk, retorikk, slagside [I].
- **Use:** Explaining how a text presents facts and arguments, including slant, understatement and irony.
- **Pitfalls:** Summarising content instead of analysing technique; missing understatement [I]. All backgrounds.
- **Teach and prove:** Mediation task: explain a text's angle. One productive use = one typed analysis naming one technique with evidence.
- **Sources:** CEFR mediation scales via `can-do.md` [V-doc: docs/curriculum/can-do.md]; [I].

### `fine-modification`
- **Form:** Degree words nokså, ganske, temmelig, litt, rimelig (colloquial "fairly"), relativt, særdeles, kjempe-; ikke helt, ikke akkurat; particles (`modal-particle-combinations`) [I].
- **Use:** Conveying fine shades of meaning and stance.
- **Pitfalls:** ganske can mean "quite" (fairly) or, in some uses, "completely"; English speakers misread it [I]. Spanish, Portuguese and French speakers overuse veldig.
- **Teach and prove:** Rank degree words; choose for a precise meaning. One productive use = one precise modifier chosen correctly in a typed or spoken item.
- **Sources:** CEFR via `can-do.md` [V-doc: docs/curriculum/can-do.md]; [I].

### `genre-conventions`
- **Form:** Report (sammendrag, innledning, drøfting, konklusjon), review (terningkast in the press), kronikk and debattinnlegg (op-eds), søknad, formal complex letters [I].
- **Use:** Writing and reading the main genres to their conventions.
- **Pitfalls:** Transferring first-language genre structure (long formal openings; English-style cover letters) [I]. All backgrounds.
- **Teach and prove:** Order genre parts; typed text in a genre. One productive use = one typed text that follows its genre's structure.
- **Sources:** CEFR via `can-do.md` [V-doc: docs/curriculum/can-do.md]; [I].

### `managing-online-friction`
- **Form:** Softening and repair items as single forms: *misforstå*, *beklager*, *ment* (meant), *sånn*, emoji as tone markers [I].
- **Use:** Anticipating and defusing misunderstandings and emotional reactions online.
- **Pitfalls:** Over-apologising or escalating; misreading terse Norwegian messages as hostile [I]. All backgrounds.
- **Teach and prove:** Scene target (defuse a thread). One productive use = one de-escalating reply.
- **Sources:** CEFR online scales via `can-do.md` [V-doc: docs/curriculum/can-do.md]; [I].

### `self-repair-and-restructuring`
- **Form:** Repair markers as single words and labels: *altså*, *eller*, *nei* + *vent*, *mener* in a "what I mean" frame, *rettere* (more precisely) [I].
- **Use:** Restructuring around a difficulty so smoothly that listeners hardly notice.
- **Pitfalls:** Restarting from the beginning; repairing in English. All backgrounds [I].
- **Teach and prove:** Spoken scene with a planned gap. One productive use = one smooth self-repair in speech.
- **Sources:** CEFR via `can-do.md` [V-doc: docs/curriculum/can-do.md]; [I].

### `social-meaning-of-variation`
- **Form:** What dialect, written standard (Bokmål, Nynorsk, riksmål) and sociolect signal; dialect loyalty; the legal equality of the two standards (språklova § 4) [V lovdata].
- **Use:** Understanding and explaining variation in Norway; using one's own speech without apology [I].
- **Pitfalls:** Ranking dialects; calling one standard better; all backgrounds [V-doc docs/languages/nb.md §6].
- **Teach and prove:** Mediation task: explain a variation choice. One productive use = one accurate explanation.
- **Sources:** Språklova § 4 [V https://lovdata.no/dokument/NL/lov/2021-05-21-42, read 9 December 2026]; [I].

### `institutional-and-diplomatic-register`
- **Form:** Court and parliament items: tiltalte, dom, tingrett, lagmannsrett, Høyesterett, representant, Stortingets president; formal speech conventions [I].
- **Use:** Understanding and producing the register of institutions and formal public speech.
- **Pitfalls:** Mixing court levels; using everyday words in formal speech. All backgrounds [I].
- **Teach and prove:** Rewrite into institutional register; recognition items. One productive use = one typed formal text in institutional register.
- **Sources:** CEFR via `can-do.md` [V-doc: docs/curriculum/can-do.md]; [I].

### `cross-cultural-mediation`
- **Form:** Items for norms: likhet, likestilling, Janteloven, dugnad, uformell, beskjeden [I].
- **Use:** Mediating between Norwegian and other communities, explaining norms of equality, informality and modesty.
- **Pitfalls:** Stereotyping either side; presenting Norway as monoethnic (Sámi and national minorities) [V-doc docs/languages/nb.md §6].
- **Teach and prove:** Mediation scene. One productive use = one balanced explanation of a norm.
- **Sources:** CEFR mediation scales via `can-do.md` [V-doc: docs/curriculum/can-do.md]; sensitivity notes [V-doc docs/languages/nb.md §6].
