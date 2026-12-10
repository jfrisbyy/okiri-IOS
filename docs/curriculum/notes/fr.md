# French (fr): grammar and usage notes

```gate
language: fr
concepts: 234
written_by: workflow notes agents, 2026-12-09
```

This file holds one grammar and usage entry per concept of the French map (`docs/curriculum/fr.md`), in map order and grouped by level, in the format of `docs/languages/STANDARD.md` §2.2: Form, Use, Pitfalls (with the native languages en, es, zh-Hans, hi and pt-BR in mind), Teach and prove, and Sources. It was written by AI notes agents on 9 December 2026 and has not been checked by a native speaker; [I] claims should be reviewed before they are treated as settled. Every factual claim carries an evidence tag: [V] verified today with the source named, [V-doc] taken from an Okiri doc, [V-att] attested in a named corpus, [I] the writer's own knowledge, not verified. In the A1-B1 entries, [V] means read on 9 December 2026 at https://en.wikipedia.org/wiki/French_grammar (the section is named; only the points listed under that source were found there); [V-doc FC `id`] is the authored teaching card of that skill in `ios/Okiri/Resources/FoundationContent.json` (Okiri content; its rules are Okiri's, not an external grammar); [V-doc map] is the concept's description in `ConceptTaxonomy.swift` / `docs/curriculum/fr.md`; [V-doc contrast] is the map's "Contrast notes per native language" (itself [I]). In the B2-C2 entries, the reference grammars (Grevisse and Goosse, *Le Bon Usage*; Riegel, Pellat and Rioul, *Grammaire méthodique du français*; Bescherelle; Hawkins and Towell) are cited from the writers' knowledge ([I]). Pronunciation concepts are outside level-up until phoneme scoring exists (D8, `curriculum-map.md` §4); their "productive use" is practice evidence only. Target-language material is limited to labels, morphemes, function words and single forms; there are no invented example sentences.

## A1

### `definite-articles`
- **Form:** le (masculine singular), la (feminine singular), les (all plurals); le and la elide to l' before a vowel or mute h (l'eau, l'homme), but not before an aspirated h (le héros). The s of les is silent except in liaison before a vowel. Fusion with à and de (au, aux, du, des) belongs to `contractions-au-du`.
- **Use:** marks a specific, known noun, and also nouns taken in general (after aimer, adorer, détester, préférer), languages (le français, often dropped right after parler), and habitual days (le lundi = on Mondays). French uses the article in many places where English has none.
- **Pitfalls:** dropping the article in general statements (en, zh-Hans, hi; Mandarin and Hindi have no articles at all); choosing le/la by the referent's sex or by the English word rather than the noun's gender (all); es and pt-BR speakers transfer their own noun's gender (la leche vs le lait, a viagem vs le voyage).
- **Teach and prove:** choose-the-form (le/la/l'/les for a noun given with its gender cue), typed fill-blank of the article, translate generic statements where English has no article. One productive use = a correct article typed or said in a free noun phrase whose gender has been taught.
- **Sources:** [V-doc FC `definite-articles`]; two genders [V] §Nouns (Gender); generic use after aimer/préférer, languages and habitual days [I] (§Articles and determiners does not cover them); aspirated h [I]; learner errors [V-doc contrast] and [I].

### `indefinite-articles`
- **Form:** un (masculine), une (feminine), des (plural, any gender). Un is also the numeral one. No a/an-style alternation: before a vowel un links with an audible n (liaison), une simply runs on. After a negative all three reduce to de (taught in `negation` and `de-after-negation`), except after être.
- **Use:** introduces an unspecified countable noun; des is compulsory for an indefinite plural where English says nothing or "some". With c'est it identifies (c'est un…), contrasted with il est + bare job noun (`c-est-il-y-a`, `jobs-vocab`).
- **Pitfalls:** leaving out des with a plural (en, zh-Hans, hi, and pt-BR/es, whose bare plurals are normal); adding un after être with a profession (en; es/pt-BR rarely do since their languages also drop it); keeping un after pas (all).
- **Teach and prove:** choose-the-form (un/une/des), typed fill-blank, transform singular to plural (un → des), translate bare English plurals. Productive use = correct article in a typed or spoken noun phrase not copied from the prompt.
- **Sources:** [V-doc FC `indefinite-articles`]; indefinite article system [V] §Articles and determiners; transfer errors [I].

### `noun-gender`
- **Form:** two genders, masculine and feminine, carried by the determiner and agreement rather than by the noun itself. Useful ending cues: feminine -tion, -sion, -té, -ure, -ette, -ence/-ance (with exceptions such as le silence); masculine -age (but la page, la plage, l'image), -ment, -eau (but l'eau, la peau), -isme. Final -e is not a reliable feminine cue (le problème, le musée).
- **Use:** every noun's gender decides its article, its adjectives, its pronoun (il/elle for things) and, later, participle agreement. Gender is lexical, so nouns are learnt with their article.
- **Pitfalls:** en and zh-Hans speakers have no gender to transfer and drop or randomise it; hi speakers have two genders but individual nouns differ (and Hindi gender often shows on the verb, a different habit); es and pt-BR speakers transfer cognate genders that differ (la leche / le lait, el viaje / le voyage, a árvore / l'arbre m., el problema and le problème agree).
- **Teach and prove:** choose-the-gender with article, sort by ending cue, typed noun-with-article recall. Productive use = a typed or spoken new noun with the correct article, from a list the learner has seen.
- **Sources:** two-gender system [V] §Nouns (Gender); ending cues [V-doc FC `noun-gender`] and [I]; cross-language gender mismatches [I]; [V-doc contrast].

### `subject-pronouns`
- **Form:** je (j' before a vowel), tu, il, elle, on, nous, vous, ils, elles. Ils covers any group with one masculine member; elles only all-feminine groups. Il/elle also mean "it" by the noun's gender.
- **Use:** French requires an overt subject with every finite verb (no pro-drop); the pronoun is often the only spoken cue to the person, because the -e/-es/-ent endings sound the same. Vous is both plural and polite singular (`tu-vs-vous`); on is everyday "we" (`on-pronoun`).
- **Pitfalls:** es and pt-BR speakers drop the pronoun as in their languages (the single most frequent transfer, [V-doc contrast]); en speakers use il for every "it" and ils for every "they"; zh-Hans speakers may omit subjects recoverable from context.
- **Teach and prove:** choose-the-pronoun for a pictured person or noun, typed fill-blank, transform name → pronoun; Say-it practice slice for /y/–/u/ (tu against tout), since A1 needs it before `vowel-contrasts` (A2) is reached (practice only, D8; map judgement call 4) *(judgement)*. Productive use = a typed or spoken clause with a correct, present subject pronoun.
- **Sources:** pronoun inventory and required subject [V-doc FC `subject-pronouns`]; pro-drop transfer [V-doc contrast] (es, pt-BR); other points [I].

### `present-er-verbs`
- **Form:** stem + -e, -es, -e, -ons, -ez, -ent (parl- → parle, parles, parle, parlons, parlez, parlent). Four forms (je, tu, il, ils) are pronounced alike; -ent is silent. Spelling-change subgroups to flag as labels: -ger (mangeons), -cer (commençons), -eler/-eter and -e-er/-é-er stems (appelle, achète, préfère), -ayer: paie or paye (both accepted); -oyer/-uyer: y → i before silent e (nettoie, essuie) [I]. Aller is the one irregular -er verb.
- **Use:** the present covers simple present and progressive (English "I speak" and "I am speaking"), plus near-future with a time word. -er is the largest and only fully productive class (new verbs join it).
- **Pitfalls:** pronouncing -ent and -es (en, es, pt-BR, all of whom read letters aloud); building a progressive with être (en); zh-Hans and hi speakers forgetting person endings in writing because the spoken form is invariant for four persons; es/pt-BR speakers mapping -amos/-áis onto -ons/-ez correctly but dropping the subject.
- **Teach and prove:** typed fill-blank of the ending, choose-the-form, Say-it for nous and vous forms (audibly distinct), transform person. Productive use = a correctly spelled -er form in a typed clause with a subject other than the prompt's.
- **Sources:** endings and silent -ent [V-doc FC `present-er-verbs`]; spelling-change subgroups [I]; productive class [I].

### `present-irregular`
- **Form:** être (suis, es, est, sommes, êtes, sont), avoir (ai, as, a, avons, avez, ont), aller (vais, vas, va, allons, allez, vont), faire (fais, fais, fait, faisons, faites, font). Note the three -tes/-ont patterns: êtes, faites and (dites, later) as vous forms; sont, ont, vont, font as ils forms.
- **Use:** the four most frequent verbs; être and avoir are also the auxiliaries of compound tenses, aller builds the near future, faire the weather and many activity expressions (faire du sport).
- **Pitfalls:** ils sont vs ils ont confusion in listening ([s] vs liaison [z]) (all); *vous faisez by analogy (all); être where French uses avoir for age and hunger (en, es partially: es tener matches avoir, so es/pt-BR speakers usually get this right; en and hi speakers do not); zh-Hans speakers may omit the copula before adjectives.
- **Teach and prove:** choose-the-form, typed full paradigm drill, listening discrimination sont/ont, Say-it. Productive use = a correct form of one of the four verbs in a typed or spoken free answer.
- **Sources:** paradigms [V-doc FC `present-irregular`]; sont/ont listening pair and transfer notes [I].

### `basic-prepositions`
- **Form:** à, de, dans, sur, sous, avec, pour, chez (chez + a person or a business). À and de fuse with le/les (`contractions-au-du`); de elides to d'. Prepositions always precede their noun; no stranding.
- **Use:** à for location and destination with towns and many places, de for origin and possession (le livre de…), dans for physical inside, sur/sous on/under, avec/pour with/for, chez for "at someone's place".
- **Pitfalls:** stranding the preposition at the end, English-style (en); hi speakers transfer postposition order (`basic-prepositions` is flagged in [V-doc contrast]); es/pt-BR speakers use en/em for "in" generally (en → en Paris instead of à Paris); "at home" rendered without chez (all).
- **Teach and prove:** choose-the-preposition with a picture, typed fill-blank, translate short phrases. Productive use = a correct preposition in a typed or spoken answer about location.
- **Sources:** [V-doc FC `basic-prepositions`]; [V-doc contrast] (hi); prepositions are placed in front of the noun [V, resolver, read 2026-12-09: https://en.wikipedia.org/w/index.php?title=French_grammar&action=raw §Prepositions]; es/pt-BR transfer [I].

### `plurals`
- **Form:** add -s (silent); -eau, -eu, -au often take -x (gâteaux, jeux), except bleus, pneus (and landaus, sarraus) [I]; most -al → -aux (animal/animaux; exceptions festivals, bals); seven -ou nouns take -x (bijoux, cailloux, choux, genoux, hiboux, joujoux, poux); nouns in -s, -x, -z are invariable; irregular œil/yeux; some -ail → -aux (travail/travaux).
- **Use:** in speech, number is mostly heard on the determiner (le/les, un/des) and through liaison, not on the noun.
- **Pitfalls:** pronouncing the plural -s (en, es, pt-BR); zh-Hans and hi speakers omitting plural marking where context makes it clear; over-applying -aux (all).
- **Teach and prove:** transform singular to plural (typed, with spelling), choose-the-form for -eau/-al nouns, listening: singular or plural from the article. Productive use = a correctly spelled plural noun phrase in a typed answer.
- **Sources:** -s, -x after -au/-eu/-ou, -al → -aux [V] §Nouns (Number); exception list of -ou and -ail nouns [I]; silent -s [V-doc FC `plurals`].

### `negation`
- **Form:** ne (n' before a vowel) before the conjugated verb + pas after it. With a near future or modal, ne… pas surrounds the conjugated verb. pas de is learnt as a chunk here; the rule that un/une/des and partitives become de is owned by `de-after-negation` (A2). ne… jamais and ne… plus are recognition only at A1; jamais, plus, rien, personne and aucun are produced and proved in `negation-beyond-pas` (B1) *(judgement)*.
- **Use:** written French always keeps both parts; speech often drops ne (`dropped-ne-in-speech`), which the learner recognises but does not write.
- **Pitfalls:** es, pt-BR, hi and zh-Hans have a single pre-verbal negator (no, não, nahīṁ, 不/没), so learners write only ne or only pas, or put pas before the verb (es, pt-BR, zh-Hans); en speakers add a do-support equivalent; keeping un after pas (all).
- **Teach and prove:** transform affirmative to negative (typed), choose-the-position, translate. Productive use = a typed negative with both ne and pas correctly placed around a conjugated verb; only ne… pas counts for this concept.
- **Sources:** two-part negation, the negative words, ne dropped in colloquial speech [V] §Negation; de after negation and the être exception [V-doc FC `negation`]; native-language negators [V-doc contrast] (es) and [I].

### `questions`
- **Form:** three yes/no patterns: rising intonation on a statement; est-ce que + statement; subject-verb inversion with a hyphen (with -t- inserted between a vowel-final verb and il/elle/on: a-t-il). Question words: qui, que/quoi, où, quand, comment, pourquoi, combien, quel/quelle/quels/quelles. In speech the question word can stay in place at the end. Tag question n'est-ce pas (recognition label) [V, resolver, read 2026-12-09: https://en.wikipedia.org/w/index.php?title=French_grammar&action=raw §Question formation]. Answers: oui, non, and si to contradict a negative question [I].
- **Use:** intonation is everyday speech, est-ce que neutral, inversion formal or written (and fixed in some set phrases). Quel agrees with the noun. A space precedes ? in typeset French.
- **Pitfalls:** inventing a do-support word (en); inverting a noun subject directly in yes/no questions and after pourquoi, where complex inversion (noun + pronoun copy) is required; after où/quand/comment/que simple inversion of a noun subject is possible when the verb has no direct object (en, es, pt-BR; es allows free inversion) [I]; answering oui to a negative question where French uses the contradicting si (en, es sí, pt-BR sim: all use their ordinary yes) [I]; zh-Hans speakers adding a sentence-final particle equivalent and not rising; hi speakers placing the question word mid-sentence by SOV habit, which French speech tolerates only for in-situ patterns; forgetting -t- (all).
- **Teach and prove:** transform statement to question in each of the three patterns, choose-the-question-word, Say-it with rising intonation, scene target (ask a question). Choose-the-answer item: oui / si / non after a negative question. Productive use = a typed or spoken question that is grammatical in any of the three patterns, or the correct oui/si/non to a negative question.
- **Sources:** intonation, est-ce que, inversion, question words at beginning or end [V] §Question formation; -t- insertion and the formality attached to each yes/no pattern [V WP French grammar, en.wikipedia.org/wiki/French_grammar §Question formation, read 2026-12-09]; [V-doc FC `questions`].

### `possessive-adjectives`
- **Form:** mon/ma/mes, ton/ta/tes, son/sa/ses, notre/nos, votre/vos, leur/leurs. Before a feminine noun beginning with a vowel sound, mon/ton/son replace ma/ta/sa (mon amie).
- **Use:** agreement is with the possessed noun, not with the owner; son/sa/ses therefore mean his, her or its, disambiguated by context (or à lui / à elle). Body parts often take the definite article instead (see `body-vocab`).
- **Pitfalls:** choosing son vs sa by the owner's sex (en); hi has a helpful overlap, since merā/merī already agree with the possessed noun; es speakers expect one form su for his/her/their/your and pt-BR speakers reach for dele/dela (owner-marked) patterns; ma amie for mon amie (all).
- **Teach and prove:** choose-the-form given owner and noun gender, typed fill-blank, translate his/her pairs. Productive use = a correct possessive in a typed or spoken noun phrase about the learner's own family or things.
- **Sources:** [V-doc FC `possessive-adjectives`]; native-language comparisons [I].

### `c-est-il-y-a`
- **Form:** c'est / ce sont (plural; c'est is common in speech for plurals too); il y a (invariable, existential), negative il n'y a pas de. Contrast: il est / elle est + bare adjective or bare job/nationality noun vs c'est + determiner + noun.
- **Use:** c'est identifies or comments (c'est + noun phrase, name or adjective of general comment); il y a states existence or location ("there is/are") and also "ago" with a time (taught at A2 in `depuis-pendant-il-y-a`).
- **Pitfalls:** il est for il y a, and c'est + adjective for weather where French says il fait (en, es, pt-BR) [I]; es speakers mapping hay correctly but using es/está patterns for identification; pt-BR speakers transferring tem (colloquial existential) as il a; il est un… for identification (en, es, pt-BR).
- **Teach and prove:** choose c'est / il est / il y a for a picture prompt, typed fill-blank, scene target (describe a room). Productive use = a typed or spoken answer using c'est or il y a correctly in a free description.
- **Sources:** [V-doc FC `c-est-il-y-a`]; il y a invariable in the 3rd person singular, also "ago", reduced to [ja] in informal speech [V, resolver, read 2026-12-09: https://en.wikipedia.org/w/index.php?title=French_grammar&action=raw §Existential clauses]; transfer notes [I].

### `everyday-vocab`
- **Form:** the core nouns of daily life (home, food, people, time, money, work: pain, maison, eau, argent, temps, travail…) from frequency bands 1–2 (top 1,000 lemmas), pinned lists first [V-doc frequency/fr.md §Lessons and feed]; learnt with article and gender.
- **Use:** survival talk in the house, shop and street; many occur in fixed phrases (à la maison, au travail) that are learnt whole.
- **Pitfalls:** gender traps on vowel-initial nouns where l' hides gender (l'eau f., l'argent m.); es/pt-BR cognates with a different gender or meaning; dropping the article inside set phrases (en, zh-Hans, hi).
- **Teach and prove:** picture-to-word choose, typed recall with article, listening match. Productive use = the word with its correct article typed or said in context.
- **Sources:** [V-doc FC `everyday-vocab`]; A1 receptive target ~1,000 lemmas [V-doc curriculum-map.md §7 A1]; frequency band [I] until `docs/curriculum/frequency/fr.md` fixes the list.

### `numbers-time`
- **Form:** 0–100 with the irregular French-standard system: 70 soixante-dix, 80 quatre-vingts, 90 quatre-vingt-dix; et in 21, 31, …, 71 (vingt et un, soixante et onze) but not 81, 91; quatre-vingts and multiplied cent take -s only when final; mille invariable; cent and mille without un. Time: il est + heure(s), et quart, et demie, moins le quart, midi, minuit; 24-hour clock in schedules. Dates: le + cardinal + month, except le premier. Ordinals: premier/première, then cardinal + -ième (deuxième, troisième; cinquième with u, neuvième with v; vingt et unième), deuxième or second; abbreviated 1er/1re, 2e; used for floors (au premier étage), arrondissements and centuries (le vingt et unième siècle, written XXIe) [I].
- **Use:** prices, times, phone numbers (given in pairs of digits in France), dates. Belgian and Swiss septante/nonante are recognised only (`french-varieties`, C1).
- **Pitfalls:** saying un cent, un mille (en); 70-99 arithmetic errors in listening (all); final consonant changes: six, dix and huit are pronounced differently before a consonant, a vowel, or at a pause (all); date order day/month (jj/mm) against the en-US month/day habit (en) [I]; ordinals: -ième on the cardinal (with spelling changes such as cinquième, neuvième), premier/première irregular, deuxième vs second, abbreviations 1er/1re and 2e (not 2ème in careful typography) [I].
- **Teach and prove:** listening-to-digits, typed number words, Say-it times and prices, scene target (ask a time). Ordinals: typed transform cardinal → ordinal, listening item (floor or century heard → digit); content writes 1er/2e out in full for TTS (phonology speech-technology notes). Productive use = a correct spoken or typed number above 69, a full time expression, or a correctly formed ordinal.
- **Sources:** [V-doc FC `numbers-time`]; et/no-et rule, phone number pairing and six/dix/huit variation [I]; Belgian/Swiss forms out of the taught variety [V-doc fr.md, Variety].

### `family-vocab`
- **Form:** paired nouns père/mère, frère/sœur, fils/fille, grand-père/grand-mère, oncle/tante, cousin/cousine, mari/femme, enfant (both genders), parents (parents, also relatives). Frequency bands 1–3 (ranks to 2,000), a topic word beyond rank 2,000 only as a survival word [V-doc frequency/fr.md §Lessons and feed].
- **Use:** introductions and descriptions; nearly always with a possessive. Fille = daughter or girl, femme = wife or woman; parents = parents or relatives.
- **Pitfalls:** possessive agreement with the owner (mon mère) (en); pronouncing the s of fils wrongly (the l is silent, the s is heard) (all); zh-Hans speakers expecting finer distinctions (older/younger sibling, paternal/maternal) that French does not lexicalise; hi speakers likewise (bhaiyā, chāchā/māmā).
- **Teach and prove:** family-tree choose, typed recall with possessive, Say-it. Productive use = a correct noun with the right possessive in a typed or spoken description of a family.
- **Sources:** [V-doc FC `family-vocab`]; fils pronunciation and kinship contrasts [I].

### `food-drink-vocab`
- **Form:** common foods, drinks and meals (pain, fromage, viande, légumes, fruits, eau, café, vin; petit déjeuner, déjeuner, dîner); verbs manger and boire (bois, boit, buvons, buvez, boivent). Frequency bands 1–3 (ranks to 2,000), a topic word beyond rank 2,000 only as a survival word [V-doc frequency/fr.md §Lessons and feed].
- **Use:** ordering and talking about meals; partitive du/de la/des for "some", definite article for likes in general.
- **Pitfalls:** no article before food (en, zh-Hans, hi); partitive missing (es, pt-BR, which have none, [V-doc contrast]); déjeuner meaning lunch in France but breakfast in Belgium/Québec (recognition only); pain/bread vs English "pain" (en).
- **Teach and prove:** picture choose, typed recall with partitive, scene target (café order). Productive use = a typed or spoken food noun with the correct partitive or definite article.
- **Sources:** [V-doc FC `food-drink-vocab`]; regional meal names [I].

### `home-vocab`
- **Form:** rooms and furniture (la cuisine, la chambre, le salon, la salle de bains, les toilettes, la table, le lit, la chaise, la porte, la fenêtre); frequency bands 1–3 (ranks to 2,000), a topic word beyond rank 2,000 only as a survival word [V-doc frequency/fr.md §Lessons and feed].
- **Use:** describing a home, location of objects with dans/sur/sous; à + room for going.
- **Pitfalls:** la salle de bains vs les toilettes (en, es baño covers both); gender traps (la chambre, le lit; es la cama vs le lit); chambre is a bedroom, not any chamber (en).
- **Teach and prove:** picture choose, typed recall with article, scene target (describe your home). Productive use = a room or object noun with article and a location preposition, typed or spoken.
- **Sources:** [V-doc FC `home-vocab`]; transfer notes [I].

### `colors-vocab`
- **Form:** rouge, bleu, vert, jaune, noir, blanc (f. blanche), gris, rose, violet (f. violette), orange and marron (invariable), plus clair/foncé (compound colours are invariable). Frequency bands 1–3 (ranks to 2,000), a topic word beyond rank 2,000 only as a survival word [V-doc frequency/fr.md §Lessons and feed].
- **Use:** describing objects and clothes; colours follow the noun and agree (except invariable ones).
- **Pitfalls:** placing the colour before the noun (en, zh-Hans, hi); agreeing orange/marron (all); blanc/blanche irregular feminine (all); marron vs brun for hair (brun/châtain) (all).
- **Teach and prove:** choose-the-form with agreement, typed fill-blank, picture description. Productive use = a colour adjective placed after the noun and agreeing, in a typed or spoken phrase.
- **Sources:** [V-doc FC `colors-vocab`]; postposed adjectives [V] §Adjectives; hair colour terms [I].

### `body-vocab`
- **Form:** la tête, le bras, la main, la jambe, le pied, le dos, le ventre, la gorge, les dents, l'œil/les yeux, le nez, la bouche, l'oreille; avoir mal à + article. Frequency bands 1–3 (ranks to 2,000), a topic word beyond rank 2,000 only as a survival word [V-doc frequency/fr.md §Lessons and feed].
- **Use:** describing pain and appearance; French uses the definite article, not a possessive, with body parts when the owner is clear (reflexive verbs: se laver les mains).
- **Pitfalls:** possessive with body parts (en; es and pt-BR already use the article, a helpful overlap); a possessive + faire mal calque of "my head hurts" for avoir mal à (en) [I]; œil/yeux irregular (all).
- **Teach and prove:** picture choose, typed recall, transform (body part → avoir mal à + au/à la/aux). Productive use = a correct avoir mal à phrase typed or spoken.
- **Sources:** [V-doc FC `body-vocab`]; es/pt-BR article overlap [I].

### `clothing-vocab`
- **Form:** le pantalon (singular), la chemise, le pull, la robe, la jupe, le manteau, la veste, les chaussures, les chaussettes, le chapeau; verbs porter, mettre, enlever. Frequency bands 1–3 (ranks to 2,000), a topic word beyond rank 2,000 only as a survival word [V-doc frequency/fr.md §Lessons and feed].
- **Use:** saying what someone wears, shopping for clothes.
- **Pitfalls:** pluralising pantalon (en, trousers); veste is a jacket, not a vest (en); es/pt-BR camisa = shirt matches la chemise, but la camisole differs; avoir for wearing (en, zh-Hans).
- **Teach and prove:** picture choose, typed recall with article, scene target (describe an outfit). Productive use = porter + a clothing noun with agreeing colour, typed or spoken.
- **Sources:** [V-doc FC `clothing-vocab`]; false-friend notes [I].

### `weather-vocab`
- **Form:** il fait + adjective (beau, chaud, froid, mauvais, gris) or + noun (du vent, du soleil also with il y a); il pleut, il neige (impersonal verbs); la pluie, la neige, le nuage, l'orage; question quel temps fait-il.
- **Use:** small talk and forecasts; impersonal il stands for nobody.
- **Pitfalls:** c'est chaud / il est chaud for weather (en); je suis froid for feeling cold (en; es/pt-BR use tener/estar com, so tengo frío → j'ai froid is natural for es); es hace calor maps cleanly onto il fait chaud (helpful overlap).
- **Teach and prove:** picture choose, typed fill-blank, Say-it a forecast item. Productive use = a correct il fait / il pleut / il y a expression for a pictured weather.
- **Sources:** [V-doc FC `weather-vocab`]; es overlap [I].

### `places-town-vocab`
- **Form:** la gare, la banque, la poste, le marché, la pharmacie, la boulangerie, le supermarché, l'école, l'hôpital, le musée, la mairie; frequency bands 1–3 (ranks to 2,000), a topic word beyond rank 2,000 only as a survival word [V-doc frequency/fr.md §Lessons and feed]; à + article for "to/at".
- **Use:** naming destinations; the article's gender shows in au / à la / à l'.
- **Pitfalls:** à le for au (all); dropping the article (en); la librairie is a bookshop (en, and es librería matches, so es is safe here).
- **Teach and prove:** picture choose, typed à + place, scene target (say where you are going). Productive use = a place noun with correct à-form, typed or spoken.
- **Sources:** [V-doc FC `places-town-vocab`]; false friend [I].

### `directions-vocab`
- **Form:** à droite, à gauche, tout droit, tournez, continuez, traversez, prenez la première/deuxième rue; position phrases with de: à côté de, en face de, près de, loin de.
- **Use:** asking and following directions; imperative forms are learnt as chunks here (form study is `imperative`, A2).
- **Pitfalls:** à droite vs tout droit (all, frequent); dropping de after position words (en); de + le not fused (all).
- **Teach and prove:** map-based choose, listening to a route, Say-it, scene target (ask the way). Productive use = a correct direction chunk or position phrase with de in a spoken or typed answer.
- **Sources:** [V-doc FC `directions-vocab`]; [V-doc curriculum-map.md §5, "Considered and kept" (imperative chunks)].

### `jobs-vocab`
- **Form:** professions with gender pairs: -eur/-euse (serveur), -eur/-rice (acteur), -er/-ère (boulanger), -ien/-ienne (pharmacien); epicene or recently feminised forms (médecin, professeur/professeure, auteur/autrice). Frequency bands 1–3 (ranks to 2,000), a topic word beyond rank 2,000 only as a survival word [V-doc frequency/fr.md §Lessons and feed].
- **Use:** être + bare job noun (no article); c'est un/une + job when qualified or identifying.
- **Pitfalls:** je suis un + job (en); es and pt-BR already omit the article, a helpful overlap; feminine forms vary by country and over time (all); hi speakers may use the masculine for all.
- **Teach and prove:** choose-the-form (masculine/feminine), typed être + job, Say-it. Productive use = a correct "être + job" without article about the learner or a person shown.
- **Sources:** [V-doc FC `jobs-vocab`]; feminisation of job titles [I].

### `days-months-seasons`
- **Form:** lundi to dimanche, janvier to décembre (lower case), le printemps, l'été, l'automne, l'hiver; en + month/season except au printemps; le lundi = every Monday, lundi = this Monday; tous les + plural day (tous les lundis) and the chunks tous les jours, toute la journée as wholes (pronoun and adverb tout in `indefinite-pronouns`, B2) [I].
- **Use:** dates, schedules, habits.
- **Pitfalls:** capitalising (en, and hi/zh-Hans learners copying English); sur lundi / à lundi for "on Monday" (en); es/pt-BR el lunes / na segunda mean the habitual-or-specific day, close to French but with the article differently distributed.
- **Teach and prove:** typed recall, choose en/au, transform specific to habitual. Productive use = a correct day or month expression in a typed or spoken plan.
- **Sources:** [V-doc FC `days-months-seasons`]; es/pt-BR comparison [I].

### `common-adjectives`
- **Form:** high-frequency adjectives (grand, petit, bon, mauvais, beau, joli, nouveau, vieux, jeune, gros, long, facile, difficile, content, cher…); frequency bands 1–2 (top 1,000), pinned lists first [V-doc frequency/fr.md §Lessons and feed]. Beau/nouveau/vieux have prevocalic masculine forms bel/nouvel/vieil.
- **Use:** describing things and people; a small set precedes the noun (`adjective-placement`, A2), the rest follow; all agree.
- **Pitfalls:** placing all adjectives before the noun (en, zh-Hans, hi); bel/nouvel/vieil forms (all); bon vs bien (all; formal split in `irregular-comparatives`).
- **Teach and prove:** picture choose, typed recall with agreement, antonym pairs. Productive use = a correctly agreeing adjective in a typed or spoken description.
- **Sources:** [V-doc FC `common-adjectives`]; position and BAGS group [V] §Adjectives; *beau*/*bel* [V WP French grammar, en.wikipedia.org/wiki/French_grammar §Adjectives, read 2026-12-09]; nouvel/vieil [I].

### `common-verbs`
- **Form:** the most frequent verbs beyond être/avoir/aller/faire: dire, pouvoir, vouloir, savoir, voir, venir, prendre, mettre, devoir, parler, aimer, manger, partir, sortir, lire, écrire; frequency bands 1–2 (top 1,000), pinned lists first [V-doc frequency/fr.md §Lessons and feed]. Learnt with infinitive and je form.
- **Use:** core of all A1 talk; after modal verbs the second verb stays infinitive.
- **Pitfalls:** être + infinitive for a progressive (en); es/pt-BR cognate verbs with different meaning (es quedar / rester partly); zh-Hans/hi speakers leaving verbs unconjugated.
- **Teach and prove:** choose-the-form, typed je-form recall, Say-it. Productive use = one of these verbs used correctly in a free typed or spoken answer as an infinitive after a modal or aller (`modal-verbs`, `near-future`), or in its je/il form learnt as a chunk with the word. Full present paradigms of dire, voir, venir, prendre, mettre, partir, sortir, lire, écrire are taught and proved in `present-ir-re-verbs` (A2), not here.
- **Sources:** [V-doc FC `common-verbs`]; frequency ranking [I] until the frequency file exists.

### `guttural-r`
- **Form:** the standard r is a uvular fricative or approximant [ʁ] (voiceless after voiceless stops, as in quatre); tongue tip stays down. A trilled uvular or apical r is regional or old-fashioned.
- **Use:** every r in standard European French, including final r of infinitives in -ir and of words like finir, mer; the r of -er infinitives is silent (that is the -er ending, not the r sound).
- **Pitfalls:** en speakers use an approximant [ɹ]; es and hi speakers use a tap or trill (Spanish/Hindi r); pt-BR speakers may use their own guttural [h]/[x] which is too weak or voiceless where [ʁ] is voiced; zh-Hans speakers substitute the retroflex r or an l.
- **Teach and prove:** Say-it minimal sets (rat, rue, Paris), listening discrimination; transcript-match practice only. Recognition and practice; not counted for level-up (D8).
- **Sources:** [V-doc FC `guttural-r`]; [V-doc contrast] (en, hi, zh-Hans); phonetic values [I] (full notes in `docs/curriculum/phonology/fr.md`).

### `nasal-vowels`
- **Form:** standard European French has three robust nasal vowels: [ɑ̃] (an, en, am, em), [ɔ̃] (on, om), [ɛ̃] (in, ain, ein, im, yn, and un for most Parisian-based speakers); [œ̃] (un) survives for some speakers. The n/m is not pronounced as a consonant; before a vowel or double n/m the vowel is oral (bon / bonne).
- **Use:** distinguishes many words (vin / vent / vont); needed for liaison patterns (bon ami with denasalisation).
- **Pitfalls:** adding [n] or [ŋ] after the vowel (en, es, zh-Hans: Mandarin -n/-ng finals); pt-BR speakers substitute Portuguese nasal vowels and diphthongs (ão); hi speakers have nasal vowels but different qualities ([V-doc contrast]); confusing [ɑ̃] and [ɔ̃] (all).
- **Model:** the Accent page (`ResourcesData.swift`) shows *un* with /œ̃/, the conservative value; lessons model /ɛ̃/ (D12 taught standard); both are accepted until the owner picks one model (map judgement call 12) [V-doc ResourcesData.swift; I for the policy].
- **Teach and prove:** listening discrimination triples, Say-it; practice only (D8).
- **Sources:** [V-doc FC `nasal-vowels`]; [V-doc fr.md, Pronunciation inventory notes] (three or four nasals, merger); [V-doc contrast]; phonetic detail [I].

### `greetings-politeness`
- **Form:** bonjour, bonsoir, salut, au revoir, à bientôt, à demain, merci, de rien / je vous en prie, s'il vous plaît / s'il te plaît, pardon, excusez-moi; ça va, comment allez-vous.
- **Use:** bonjour is obligatory on entering a shop or addressing a stranger before any request; s'il vous plaît vs s'il te plaît follow tu/vous; salut and ça va are informal. Bonsoir from early evening.
- **Pitfalls:** skipping bonjour (en, zh-Hans: perceived as rude in France); using salut with strangers (all); hi speakers transferring namaste-style formality levels onto bonjour/salut imperfectly.
- **Teach and prove:** scene target (enter a shop), choose-the-greeting by situation, Say-it. Productive use = an appropriate greeting and closing in a scene or typed dialogue.
- **Sources:** [V-doc FC `greetings-politeness`]; cultural expectations [I].

### `silent-final-consonants`
- **Form:** final consonants are usually silent (t, d, s, x, z, p, g; and the r of -er infinitives, of -ier words (papier, premier) and of most polysyllabic -er nouns and adjectives (boulanger, léger); r is pronounced in monosyllables and some others (mer, fer, cher, hier, hiver) [I]). Usually pronounced: c, r, f, l ("CaReFuL"), with exceptions (blanc, clef, gentil, tabac). Plural -s and verb -ent silent. A following feminine -e makes the consonant heard (petit / petite).
- **Use:** core reading rule; interacts with liaison and with masculine/feminine contrasts heard only through the final consonant.
- **Pitfalls:** pronouncing every written letter (en, es, pt-BR: Spanish spelling is near-phonemic, [V-doc contrast]); dropping c/r/f/l (all once the rule is overlearnt); zh-Hans speakers adding a vowel after pronounced finals.
- **Teach and prove:** listening choose (sounded or silent), Say-it word lists, read-aloud. Practice only (D8).
- **Sources:** [V-doc FC `silent-final-consonants`]; exceptions list [I]; [V-doc contrast] (es).

### `accent-marks`
- **Form:** accent aigu (é), grave (è, à, ù), circonflexe (â, ê, î, ô, û), tréma (ë, ï), cédille (ç). Sound effects: é close [e], è/ê open [ɛ], ç = [s] before a, o, u; on à, ù and most î/û the accent distinguishes spelling only (a/à, ou/où, du/dû).
- **Use:** part of spelling; a missing accent is a spelling error and can change the word. Capital letters keep accents in careful French typography.
- **Pitfalls:** treating accents as optional (en, zh-Hans); es speakers reading é as stress (Spanish acute marks stress); pt-BR speakers reading ê/ô as close vowels by Portuguese values (ê in French is open); garçon read with [k] (all).
- **Teach and prove:** choose-the-spelling, listening to é vs è, typed spelling with accents (the grader must require accents when the accent changes meaning). Practice only (D8).
- **Sources:** [V-doc FC `accent-marks`]; Spanish/Portuguese accent values [I].

### `elision`
- **Form:** je, me, te, se, le, la, ne, de, que, ce (before être) lose their vowel before a vowel or mute h: j', m', t', s', l', n', d', qu', c'. Si → s' only before il/ils. Lorsque, puisque, quoique elide before il/elle/on/un/une. Not before aspirated h (le héros) or before onze, oui.
- **Use:** compulsory in writing and speech; the two words form one syllable group.
- **Pitfalls:** keeping both vowels (all, especially en); s'elle (all); eliding before aspirated h (all); hi and zh-Hans speakers inserting a glottal stop.
- **Teach and prove:** choose-the-form, typed fill-blank, Say-it; h aspiré item: choose le/la or l' before a short list of h aspiré words plus onze, huit (le huit) and oui (labels in phonology §Sound and spelling). Practice only (D8); typed elision errors are also graded as spelling in grammar items.
- **Sources:** [V-doc FC `elision`]; aspirated h and onze/oui [I]; `h-aspire` gap noted in [V-doc fr.md, Judgement calls 4].

### `avoir-expressions`
- **Form:** avoir + bare noun: avoir faim, soif, chaud, froid, peur, sommeil, raison, tort, besoin de, envie de, mal à; age: avoir + number + ans.
- **Use:** physical states, age, being right or wrong, needing and wanting. The noun does not agree (it is not an adjective).
- **Pitfalls:** être + adjective (en, hi, zh-Hans); agreeing the noun after avoir as if it were an adjective (*froide) (all); dropping ans (all); es and pt-BR have tener/ter equivalents (tener hambre, ter fome), a helpful overlap, though tener calor vs il fait chaud distinctions still trip them.
- **Teach and prove:** choose avoir/être, typed fill-blank, translate, Say-it (age). Productive use = a correct avoir expression in a typed or spoken answer about oneself.
- **Sources:** [V-doc FC `avoir-expressions`]; es/pt-BR overlap [I].

### `tu-vs-vous`
- **Form:** tu (singular, familiar) with -s verb forms and te/toi/ton; vous (singular formal, or any plural) with -ez forms and vous/votre. Verbs: tutoyer, vouvoyer.
- **Use:** vous with strangers, older people, service and work contexts, and any group; tu with friends, family, children, peers of one's own age in informal settings; switching to tu is offered, typically by the older or higher-status person. Online and in some workplaces tu is common.
- **Pitfalls:** en speakers default to tu; es speakers over-use tú (Spain uses tú widely) and pt-BR speakers map você (neutral) onto tu, [V-doc contrast]; hi speakers have three levels (tū, tum, āp) that do not map one-to-one; zh-Hans 您/你 is close but 您 is rarer in speech than vous.
- **Teach and prove:** choose tu/vous for a pictured situation, transform tu ↔ vous form (verb and possessive), scene target. Productive use = consistent tu or vous with matching verb and possessive forms in a scene.
- **Sources:** [V-doc FC `tu-vs-vous`]; [V-doc contrast] (en, hi, pt-BR); social norms [I].

### `adjective-agreement`
- **Form:** feminine -e (petit/petite), plural -s (-x after -eau, -x invariable in plural), feminine plural -es. Masculine in -e unchanged. Irregular feminines: -eux/-euse, -if/-ive, -er/-ère, -en/-enne, -on/-onne, -el/-elle, blanc/blanche, long/longue, frais/fraîche, gentil/gentille. A mixed group takes the masculine plural.
- **Use:** applies attributively and after être/devenir/paraître. Adding -e often makes a silent final consonant audible, so agreement is partly heard.
- **Pitfalls:** no agreement at all (en, zh-Hans; [V-doc contrast]); es/pt-BR speakers agree well but transfer -o/-a ideas (pronouncing feminine e); hi speakers familiar with agreement in -ā/-ī adjectives but not with invariable ones.
- **Teach and prove:** choose-the-form, typed fill-blank, transform masculine → feminine/plural, Say-it pairs (petit/petite). Productive use = a correctly agreeing adjective in a typed sentence with a feminine or plural noun.
- **Sources:** [V-doc FC `adjective-agreement`]; irregular feminines [I]; [V-doc contrast].

### `partitive-articles`
- **Form:** du (masc.), de la (fem.), de l' (before vowel), des (plural). Reduced to de after a negative (except after être) and after quantity words (`quantity-expressions`).
- **Use:** an unspecified amount of a mass noun (or an indefinite plural); contrasted with le/la for the substance in general (aimer le fromage vs manger du fromage) and un/une for one countable unit.
- **Pitfalls:** no article (en, zh-Hans, hi); es and pt-BR have no partitive ([V-doc contrast]) and use bare nouns; using du after a negative (all).
- **Teach and prove:** choose du/de la/de l'/des vs le/la, typed fill-blank, scene target (order food). Productive use = a correct partitive in a typed or spoken order or description.
- **Sources:** partitive as indefinite for uncountable nouns [V] §Articles and determiners; forms and reductions [V-doc FC `partitive-articles`]; [V-doc contrast] (en, es, pt-BR, zh-Hans, hi).

### `near-future`
- **Form:** aller (present) + infinitive; negative ne… pas around aller; object pronoun before the infinitive (aller + pronoun + infinitive).
- **Use:** the everyday future of speech, for plans and imminent events; contrasted with futur simple at A2 (`futur-simple`).
- **Pitfalls:** conjugating both verbs (all); es ir a + infinitive maps closely but es speakers insert à between aller and the infinitive, from ir a [I]; pt-BR ir + infinitive maps closely (helpful); zh-Hans speakers use the bare present with a time word.
- **Teach and prove:** transform present → near future, typed fill-blank, scene target (say a weekend plan). Productive use = aller + infinitive typed or spoken in a free plan.
- **Sources:** [V-doc FC `near-future`]; es/pt-BR comparison [I].

### `liaison`
- **Form:** a normally silent final consonant is pronounced before a vowel-initial word in close syntactic groups: s/x/z → [z], d → [t], n → [n] (with nasal vowel kept or denasalised: mon ami, bon ami), t → [t], p in trop/beaucoup in careful speech. A1 scope: compulsory liaisons after determiners and pronouns (les, des, un, mon, nous, vous, ils, on).
- **Use:** marks plural and grouping in speech; obligatory cases are not optional style.
- **Pitfalls:** no liaison (en, zh-Hans); es speakers linking with an [s] instead of [z] (pt-BR already voices word-final s before a vowel, a helpful transfer) [I]; pt-BR speakers palatalising a liaison [t] or [d] before /i/ to [tʃ dʒ] [I]; liaison after et or before aspirated h (all, once taught: `liaison-rules`, B1).
- **Teach and prove:** listening (liaison or not), Say-it pairs (les amis), read-aloud; enchaînement recognition slice: a listening item segmenting a two-word phrase where a pronounced final consonant links to the next vowel (`linking-and-enchainement` owns the full rule at B2); h aspiré item: choose liaison or no liaison before a short list of h aspiré words plus huit and onze (labels in phonology §Sound and spelling). Practice only (D8).
- **Sources:** [V-doc FC `liaison`]; [V-doc curriculum-map.md §5, M7] (compulsory liaisons at A1); value of linking consonants [I].

### `modal-verbs`
- **Form:** pouvoir (peux, peux, peut, pouvons, pouvez, peuvent), vouloir (veux, veux, veut, voulons, voulez, veulent), devoir (dois, dois, doit, devons, devez, doivent), each + bare infinitive. Je voudrais (conditional) is learnt as a chunk.
- **Use:** ability and permission (pouvoir), wish (vouloir), obligation or probability (devoir). Savoir + infinitive is learnt skill (contrast with pouvoir: `savoir-vs-connaitre`).
- **Pitfalls:** inserting de/à (all; es speakers transfer deber de, pt-BR dever de is rarer); conjugating the second verb (all); pouvoir vs savoir for skills (en: "can swim").
- **Teach and prove:** choose-the-form, typed fill-blank, transform statement → request, Say-it. Productive use = a modal + infinitive typed or spoken in a free answer.
- **Sources:** [V-doc FC `modal-verbs`]; [V-doc curriculum-map.md §5, M14]; es/pt-BR notes [I].

### `on-pronoun`
- **Form:** on + third-person singular verb form (on est, on a, on va); agreement of adjectives with on-as-we may be plural or feminine in practice. Before a vowel: on [ɔ̃n] with liaison.
- **Use:** in speech on replaces nous for "we"; also generic "people/you" and indefinite "someone". Nous, on… for emphasis is common in speech.
- **Pitfalls:** nous verb form with on (*on sommes) (all); pt-BR a gente parallels it closely, a helpful overlap ([V-doc contrast]); es speakers have uno/se, which map partly onto generic on; zh-Hans speakers may use 人们 calques (les gens).
- **Teach and prove:** transform nous → on, choose-the-verb-form, listening (meaning of on in context). Productive use = on with correct verb form typed or spoken meaning "we".
- **Sources:** [V-doc FC `on-pronoun`]; [V-doc contrast] (pt-BR); [V-doc curriculum-map.md §5, M16].

### `stressed-pronouns`
- **Form:** moi, toi, lui, elle, nous, vous, eux, elles; -même compounds (moi-même) recognised.
- **Use:** after prepositions (avec moi, chez toi), after c'est, in short answers (moi aussi, pas moi), after que in comparisons, and for emphasis or contrast before the subject.
- **Pitfalls:** subject forms in those positions (all; en avec je calques "with I" less often but "me too" → je aussi); es and pt-BR have prepositional forms (mí, mim) and transfer reasonably; eux vs ils (all).
- **Teach and prove:** choose-the-form, typed fill-blank after a preposition, Say-it short answers. Productive use = a correct stressed pronoun after a preposition or c'est in a typed or spoken answer.
- **Sources:** [V-doc FC `stressed-pronouns`]; [V-doc curriculum-map.md §5, M15].

### `contractions-au-du`
- **Form:** à + le = au, à + les = aux, de + le = du, de + les = des; no fusion with la or l' (à la, à l', de la, de l'). Before vowel or mute h l' blocks fusion.
- **Use:** compulsory wherever à or de meets le/les: places, verbs with à/de, dish names, time phrases. The fused des (de + les) is homonymous with the indefinite plural des.
- **Pitfalls:** à le / de le (en, zh-Hans, hi); es has al/del (a+el, de+el) only for singular masculine, so es speakers forget aux/des; pt-BR has many contractions (ao, do, na, no) and may over-contract (*au hôpital); confusion of des (de + les) with des (indefinite) (all).
- **Teach and prove:** choose-the-form, typed fill-blank, transform with noun change. Productive use = a correct fused form in a typed or spoken phrase.
- **Sources:** [V-doc FC `contractions-au-du`]; es/pt-BR contractions [I]; [V-doc curriculum-map.md §5, M1].

### `countries-prepositions`
- **Form:** en + feminine country, continent, or vowel-initial masculine country (en France, en Iran); au + consonant-initial masculine (au Japon); aux + plural (aux États-Unis); à + city (au if the city name has le). From: de/d' for feminine and vowel-initial masculine countries (d'Iran), du for consonant-initial masculine, des for plurals [I]. Islands vary (à Cuba).
- **Use:** saying where one lives, comes from, and travels to.
- **Pitfalls:** en for all countries (all; es/pt-BR transfer en/em); keeping the article after de with feminine countries (de la France) (all); dans for cities (en).
- **Teach and prove:** choose-the-preposition, typed fill-blank, scene target (introduce yourself: country). Productive use = a correct country/city preposition typed or spoken in an answer about the learner.
- **Sources:** [V-doc FC `countries-prepositions`]; [V-doc curriculum-map.md §5, M3]; the description's "the choice follows the place's gender" omits the vowel-initial masculine case [I].

### `everyday-transactions`
- **Form:** fixed lines: je voudrais, je vais prendre, c'est combien, ça fait combien, c'est tout, l'addition s'il vous plaît, sur place ou à emporter, par carte, en espèces, un aller simple, un aller-retour.
- **Use:** café, shop and ticket-window exchanges; the learner must recognise the staff's lines as well as produce their own.
- **Pitfalls:** omitting bonjour (en, zh-Hans); waiting for the bill (en); je veux for requests (en, es quiero transfer); pt-BR speakers saying eu quero calques.
- **Teach and prove:** scene target (order in a café), listening comprehension of staff lines, Say-it. Productive use = a successful exchange in a scene with a polite request form.
- **Sources:** [V-doc FC `everyday-transactions`]; [V-doc curriculum-map.md §5, M6].

### `introducing-yourself`
- **Form:** je m'appelle (chunk), je suis + nationality adjective (agreeing, lower case: français/française), j'ai + age + ans, j'habite à/en/au, je viens de, je parle + language (often without article after parler), je suis + job.
- **Use:** the central A1 exchange, with tu or vous; also answering comment tu t'appelles / vous vous appelez comment.
- **Pitfalls:** capitalised nationalities (en: English capitalises nationality words); je suis + age (en, hi); wrong country preposition (all); reflexive appeler used without me (en: je appelle).
- **Teach and prove:** scene target (meet someone), typed self-description with slot items, Say-it. Productive use = a spoken or typed self-introduction with at least three correct elements (name, age, place) in a scene.
- **Sources:** scope [V-doc map]; [V-doc curriculum-map.md §6, D3]; reflexive chunk handled here [V-doc curriculum-map.md §5, "Considered and kept"]; forms [I]; no authored FC card exists for this id today.

### `likes-and-dislikes`
- **Form:** aimer, adorer, détester, préférer (préfère), aimer bien, aimer beaucoup, ne pas aimer + definite article + noun, or + infinitive.
- **Use:** stating preferences; the noun takes the definite (generic) article, never the partitive. Aimer bien is weaker than aimer for people.
- **Pitfalls:** dropping the article (en, zh-Hans, hi); partitive after aimer (all, once partitives are learnt); es/pt-BR gustar/gostar de structures (gostar de → *aimer de) (pt-BR, es); hi speakers transferring the dative-experiencer pattern.
- **Teach and prove:** choose the article after aimer, typed answers about preferences, scene target. Productive use = a typed or spoken preference with the correct definite article.
- **Sources:** scope [V-doc map]; [V-doc FC `definite-articles`] (generic article after aimer); transfer notes [I]; no authored FC card for this id today.

### `alphabet-and-spelling-aloud`
- **Form:** letter names (a, bé, cé, dé, e [ə], èf, gé [ʒe], ache, i, ji [ʒi], ka, èl, èm, èn, o, pé, ku [ky], èr, ès, té, u [y], vé, double vé, iks, i grec, zèd); accents named after the letter (e accent aigu, c cédille); double letters (deux l); symbols arobase (@), point, tiret, tiret bas.
- **Use:** spelling names, emails, addresses on the phone or at a desk.
- **Pitfalls:** e/i confusion (en: French i = English e sound); g/j swapped (en, es: es ge/jota values differ); pt-BR speakers close but with different e/é values; zh-Hans speakers using Pinyin or English letter names ([V-doc contrast]).
- **Teach and prove:** listening to spelled words (type what you hear), Say-it spelling the learner's name. Practice only (D8); the listening half can be graded as recall.
- **Sources:** [V-doc FC `alphabet-and-spelling-aloud`]; letter names and symbols [I]; [V-doc contrast] (zh-Hans).

### `sound-spelling-patterns`
- **Form:** ou [u], oi [wa], au/eau [o], ai [ɛ] (often [e] word-finally in verb forms like -ai), eu [ø]/[œ], ch [ʃ], gn [ɲ], qu [k], vowel + ill [j] (abeille, travail); consonant + ill [ij] (fille, famille), except ville, mille, tranquille and derivatives with [il] [I], ph [f], th [t], silent h, s between vowels [z], c/g soft before e/i/y; -ent of third-person plural verbs silent (but not in nouns/adjectives like le moment).
- **Use:** reading new words aloud correctly; the silent -ent vs pronounced -ent (nouns) distinction.
- **Pitfalls:** English values (ou as "ow", ch as "tch") (en); es speakers reading ch as [tʃ] and s between vowels as [s]; pt-BR speakers mostly right on ch/nh-like gn but voicing patterns differ; zh-Hans Pinyin transfer (ou as Pinyin ou [oʊ]); pronounced -ent on verbs (all).
- **Teach and prove:** read-aloud Say-it, listening-to-spelling choose. Practice only (D8).
- **Sources:** [V-doc FC `sound-spelling-patterns`]; additional patterns [I]; [V-doc contrast] (zh-Hans Pinyin).

### `question-intonation`
- **Form:** yes/no question by a final rise on the last syllable of the utterance; wh-questions typically start high and fall.
- **Use:** in everyday speech intonation alone makes a yes/no question; the only difference from a statement is the melody (and ? in writing).
- **Pitfalls:** flat or falling statement melody (en, used to auxiliaries); zh-Hans speakers rely on 吗 and lexical tone, so the phrase-final rise is new ([V-doc contrast]); hi speakers use kyā and may not rise; es/pt-BR rise is similar (helpful overlap).
- **Teach and prove:** listening choose (question or statement), Say-it with pitch tracked where available. Practice only (D8).
- **Sources:** rising intonation as the informal yes/no question [V] §Question formation (Yes/no questions); [V-doc FC `question-intonation`]; [V-doc contrast].

### `simple-online-posts`
- **Form:** short past-tense and liking chunks met as fixed units (passé composé forms of aimer/visiter recognised), reactions (super, génial, trop bien, bravo, merci), emoji and hashtags; form fields: nom, prénom, date de naissance, adresse, code postal, ville, pays, courriel/e-mail.
- **Use:** posting a short message about an outing or a like, reacting to a post, filling in personal details online. Prénom (first name) vs nom (surname) is the key form trap.
- **Pitfalls:** putting the first name in nom (en, zh-Hans: Chinese order is surname first, so zh-Hans learners may swap fields); date format jj/mm/aaaa (en: US speakers swap day and month); reactions too formal or slangy (all).
- **Teach and prove:** online-format item: fill a mock form, write a 1–2 line reply to a post (typed), choose the fitting reaction. Productive use = a correctly filled form or a short typed post using taught chunks.
- **Sources:** scope [V-doc map]; [V-doc curriculum-map.md §6, D9 online]; field labels and date format [I]; no FC card today.

### `relaying-simple-information`
- **Form:** c'est, il y a, à + time, ça coûte, c'est à + place; numbers, times, prices; il/elle dit que is not yet needed (simple relaying with c'est/il y a and noun phrases).
- **Use:** passing on a name, time, price or place from a sign, notice or another person (CEFR mediation at A1).
- **Pitfalls:** number and time errors in transfer (all); hi and zh-Hans speakers may keep the source word order; translating word for word from an English notice (en) if English sources are used (open owner question).
- **Teach and prove:** mediation task format (step 0g): a source notice or speech, then a typed or spoken relay to a third person. Productive use = a relay that carries the key fact (time, price, place) correctly.
- **Sources:** scope [V-doc map]; [V-doc curriculum-map.md §6, D9 mediation] (including the open question on English sources); form choices [I]; no FC card today.

## A2

### `adjective-placement`
- **Form:** most adjectives follow the noun (colours, nationalities, shapes, participles, long adjectives); a short frequent set precedes it ("BAGS": beau, joli; jeune, vieux, nouveau; bon, mauvais; grand, petit, gros, plus autre, même, premier, dernier in some uses). Beau/nouveau/vieux take bel/nouvel/vieil before a vowel. Plural des becomes de before a preposed adjective in careful written French.
- **Use:** position is mostly fixed; a few adjectives change meaning with position (ancien, cher, propre, grand with a person, dernier/prochain with time), taught here as labels and extended at B2.
- **Pitfalls:** all adjectives before the noun (en, zh-Hans, hi: modifiers precede in Mandarin and Hindi, [V-doc contrast]); es and pt-BR speakers already postpose most adjectives (helpful) but transfer their own preposed set (gran, bom); bel/nouvel/vieil missing (all).
- **Teach and prove:** choose-the-position, typed noun phrase build, transform (add an adjective). Productive use = a typed or spoken noun phrase with a correctly placed and agreeing adjective not given in the prompt.
- **Sources:** postposition by default and the BAGS group [V] §Adjectives; [V-doc FC `adjective-placement`]; meaning-by-position list and des → de [I].

### `reflexive-verbs`
- **Form:** reflexive pronoun matching the subject: me, te, se, nous, vous, se (m', t', s' before a vowel), placed before the verb; negative ne + pronoun + verb + pas; in the imperative affirmative, -toi/-nous/-vous after the verb (taught at B1 `imperative-with-pronouns`). Compound tenses take être (`passe-compose-etre`).
- **Use:** actions on oneself and many daily-routine verbs that are not reflexive in English (se lever, se réveiller, se coucher, se dépêcher, s'appeler).
- **Pitfalls:** dropping the pronoun (en, zh-Hans, hi); non-matching pronoun (*je se lave) (all); es and pt-BR have reflexive verbs (levantarse, levantar-se), a helpful overlap, but the lists differ (es acordarse / French se souvenir is reflexive too, but es casarse vs se marier match; pt-BR colloquially drops the clitic: eu levanto, which may transfer).
- **Teach and prove:** choose-the-pronoun, typed fill-blank, transform person, scene target (describe a morning). Productive use = a reflexive verb with the matching pronoun typed or spoken in a free description.
- **Sources:** [V-doc FC `reflexive-verbs`]; reflexive verbs take être [V] §Verbs; pt-BR clitic dropping [I].

### `passe-compose-avoir`
- **Form:** present of avoir + past participle: -er → -é, regular -ir → -i, -re → -u; irregular participles to learn as forms: été, eu, fait, dit, pris, mis, vu, lu, bu, su, pu, voulu, dû, ouvert, écrit, compris. Negation surrounds the auxiliary.
- **Use:** completed past events in speech and most writing; it covers English simple past and present perfect.
- **Pitfalls:** omitting the auxiliary (en: "je mangé"); zh-Hans speakers using a bare verb with a time word (aspect marker 了 transfer, [V-doc contrast]); es and pt-BR speakers prefer a simple past where French uses passé composé (pt-BR pretérito perfeito vs composto has different meaning, [V-doc contrast]); hi speakers with ergative -ne habits may agree the participle with the object (an over-application later relevant to B1).
- **Teach and prove:** typed fill-blank (auxiliary + participle), transform present → past, Say-it, scene target (what did you do yesterday). Productive use = a correctly formed passé composé with avoir in a free typed or spoken answer.
- **Sources:** compound past with avoir as default auxiliary [V] §Verbs; participle endings and irregulars [V-doc FC `passe-compose-avoir`] and [I]; [V-doc contrast] (zh-Hans, pt-BR, es).

### `passe-compose-etre`
- **Form:** être + participle agreeing with the subject (-e, -s, -es) for a closed list of intransitive verbs of motion or change of state (aller, venir, arriver, partir, entrer, sortir, monter, descendre, rester, tomber, naître, mourir, devenir, retourner, passer in its intransitive sense, and the re- compounds) and all pronominal verbs. Monter, descendre, sortir, rentrer, passer, retourner take avoir when transitive (with a direct object).
- **Use:** same meaning as with avoir; the auxiliary is lexical. Agreement is mostly silent but visible in writing (and audible in a few: morte).
- **Pitfalls:** avoir with all verbs (en, es, pt-BR: haber/ter for everything, [V-doc contrast]); missing agreement (all); using être with transitive monter/sortir (all, once learnt).
- **Teach and prove:** choose avoir/être, typed fill-blank with agreement, transform with a feminine or plural subject. Productive use = a typed passé composé with être and correct agreement, or a spoken one with the correct auxiliary.
- **Sources:** être for reflexive and certain intransitive verbs [V] §Verbs; the verb list and the transitive switch [V-doc FC `passe-compose-etre`] and [I]; [V-doc contrast] (en, es).

### `prepositions-place-time`
- **Form:** place: à + city, en/au/aux + country (revision of `countries-prepositions`), chez + person, dans (inside), sur/sous, devant/derrière, entre, à côté de, en face de, près de, loin de. Time: à + clock time, en + month/year/season, au + printemps/century, le + date, pendant, avant, après, dans + duration (= in, from now), en + duration (= within, time taken), vers (about), jusqu'à, dès.
- **Use:** precise location and time reference; dans vs en with durations is a meaning contrast (in two hours from now vs done in two hours).
- **Pitfalls:** dans for every "in" (en); es en / pt-BR em for both time and place (all-purpose transfer); dans vs en with durations (all); hi postposition order.
- **Teach and prove:** choose-the-preposition, typed fill-blank, scene target (arrange a meeting). Productive use = correct place or time preposition typed or spoken in a free answer.
- **Sources:** [V-doc FC `prepositions-place-time`]; dans/en duration contrast [I]; [V-doc contrast] (hi).

### `everyday-connectors`
- **Form:** et, ou, mais, parce que (parce qu'), donc, alors, aussi (in its "also" sense), puis, ensuite, d'abord, enfin, quand, comme (as a cause at the start of a sentence, recognition at A2).
- **Use:** joining clauses into short connected texts; donc and alors for result (alors is also "then" in narration and a filler in speech); parce que answers pourquoi.
- **Pitfalls:** ou vs où (all, in writing); parce que il without elision (all); pt-BR por que / porque are homophones and es por qué / porque differ only by stress, so learners may write pourquoi for parce que (es, pt-BR) [I]; zh-Hans speakers pairing connectors (因为…所以 → parce que… donc in one sentence).
- **Teach and prove:** choose-the-connector, typed joining of two clauses (given as labels/cues), short writing task. Productive use = a correctly used connector in a typed or spoken multi-clause answer.
- **Sources:** [V-doc FC `everyday-connectors`]; es/pt-BR and zh-Hans transfer [I].

### `present-ir-re-verbs`
- **Form:** regular -ir (finir type): -is, -is, -it, -issons, -issez, -issent; -re (vendre type): -s, -s, -(nothing), -ons, -ez, -ent. Common irregular -ir verbs of the partir/sortir/dormir type (-s, -s, -t, -ons, -ez, -ent with stem loss: pars, partons) and -ir verbs conjugated like -er (ouvrir: ouvre) are flagged as separate patterns; prendre (prends, prenons, prennent) is a key irregular.
- **Use:** completes present-tense morphology; the -iss- infix marks the finir group.
- **Pitfalls:** dropping -iss- (all); applying finir endings to partir (*partissons) (all); pronouncing final -d of vend (all, it is silent except in inversion where it is [t]); es/pt-BR -ir verbs mislead about group membership.
- **Teach and prove:** typed fill-blank, choose-the-form, transform person. Productive use = a correctly spelled -ir or -re form typed in a free sentence.
- **Sources:** [V-doc FC `present-ir-re-verbs`]; partir/ouvrir subgroups and inversion [t] [I].

### `imperative`
- **Form:** three persons, from the present without subject: tu, nous, vous. -er verbs (and aller, ouvrir-type verbs) drop the -s of the tu form (regarde, va), restored before y and en (vas-y). Irregular: être (sois, soyons, soyez), avoir (aie, ayons, ayez), savoir (sache…), vouloir (veuillez in formal writing). Negative ne… pas around the verb.
- **Use:** instructions, advice, invitations (nous form = let's); the vous form is the polite and plural command; requests are usually softened (`polite-requests`).
- **Pitfalls:** keeping -s on -er tu forms (all); keeping the subject (all); es speakers expecting a distinct negative imperative form (Spanish uses the subjunctive in negatives: no hables) and building one; pt-BR colloquial imperative from the indicative (fala) transfers acceptably; blunt imperatives with strangers (en, zh-Hans).
- **Teach and prove:** transform statement → command, typed fill-blank, Say-it, scene target (give directions or instructions). Productive use = a correct imperative typed or spoken in a scene.
- **Sources:** imperative forms similar to present indicative [V] §Verbs; -s rule and irregulars [V-doc FC `imperative`] and [I]; es negative imperative contrast [I].

### `il-faut-necessity`
- **Form:** il faut + infinitive; il faut + noun; il me/te/lui faut + noun; negative il ne faut pas (prohibition); other tenses il fallait, il a fallu, il faudra, il faudrait. Il faut que + subjunctive is B1 (`subjunctive-intro`).
- **Use:** impersonal necessity; English chooses the subject (we/you/one) from context. Il ne faut pas = must not, not "don't have to" (that is pas besoin de / ne pas être obligé de).
- **Pitfalls:** conjugating faut for a person (*je faut) (all); misreading il ne faut pas (en, es: no hay que also means "must not" so es is helped; pt-BR não precisa = don't need, so pt-BR speakers may expect il ne faut pas to mean "no need"); zh-Hans speakers inserting a subject.
- **Teach and prove:** choose meaning (must / must not / no need), typed fill-blank, translate. Productive use = a correct il faut or il ne faut pas typed or spoken in a free rule or instruction.
- **Sources:** [V-doc FC `il-faut-necessity`]; es/pt-BR contrasts [I].

### `futur-simple`
- **Form:** stem = infinitive (-re verbs drop -e) + -ai, -as, -a, -ons, -ez, -ont. Irregular stems: ser-, aur-, ir-, fer-, viendr-, tiendr-, pourr-, voudr-, devr-, saur-, verr-, enverr-, courr-, mourr-, faudr-, pleuvr-. Spelling-change -er verbs keep their change (appellerai, achèterai; but préférerai keeps é).
- **Use:** firm predictions, promises, formal or written future, and after quand (B1 `future-after-quand`); the near future is preferred in speech for imminent plans.
- **Pitfalls:** building on the present stem (*je prendai) (all); *j'êtrai, *j'avoirai (all); es and pt-BR futures share the infinitive + ending pattern (helpful) but es irregular stems differ (tendré vs French aurai); zh-Hans speakers using 会-style modal + infinitive (*je vais… overused, acceptable but not the target).
- **Teach and prove:** typed fill-blank, transform near future → simple future, choose-the-form. Productive use = a correctly formed futur simple of an irregular verb typed in a free answer.
- **Sources:** [V-doc FC `futur-simple`]; spelling-change stems and full irregular list [I].

### `venir-de-recent-past`
- **Form:** venir (present) + de/d' + infinitive; venir: viens, viens, vient, venons, venez, viennent. In the imparfait (venais de) it means "had just" (recognition).
- **Use:** an action completed just before now; mirror of aller + infinitive.
- **Pitfalls:** j'ai juste + participle (en calque); dropping de, which gives "come to do" (all); es acabar de and pt-BR acabar de map onto the meaning well (helpful), but learners sometimes transfer the verb (*j'achève de); zh-Hans speakers using 刚 + past (calqued as juste).
- **Teach and prove:** transform passé composé + juste → venir de, typed fill-blank, Say-it. Productive use = venir de + infinitive typed or spoken in a free answer.
- **Sources:** [V-doc FC `venir-de-recent-past`]; es/pt-BR overlap [I].

### `etre-en-train-de`
- **Form:** être (present or imparfait) + en train de/d' + infinitive.
- **Use:** stresses an action in progress, often as an explanation; the plain present is the default for "-ing".
- **Pitfalls:** être + verb or être + -ant for every progressive (en; es estar + gerundio and pt-BR estar + gerúndio lead to être + -ant form, *mangeant after être); overusing en train de where the plain present is natural (en, es, pt-BR); zh-Hans 在 + verb transfers to en train de usefully but too often.
- **Teach and prove:** choose plain present vs en train de, typed fill-blank, translate English progressives. Productive use = a correct choice between present and en train de in a typed or spoken answer.
- **Sources:** no progressive tense; present covers it [V-doc FC `etre-en-train-de`]; es/pt-BR gerund transfer [I].

### `de-after-negation`
- **Form:** after ne… pas, plus, jamais (and point, guère, recognition), un, une, du, de la, de l', des become de/d' when they mark a quantity that is negated, including when the noun is the object of a second verb. Unchanged: definite le/la/les, and any article after être, and contrastive negation (pas un… mais…).
- **Use:** "no/any" with a negated quantity.
- **Pitfalls:** keeping the article (en, es, pt-BR); changing definite articles to de (all, once overlearnt); forgetting the être exception (all); without ne, plus de means "more", so dropping ne in writing creates ambiguity.
- **Teach and prove:** transform affirmative → negative with a noun, choose de vs article, typed fill-blank. Productive use = a typed negative sentence with correct de or retained article.
- **Sources:** [V-doc FC `de-after-negation`]; plus ambiguity in writing [V] §Negation (Colloquial usage); contrastive exception [I]. Map description lists only un, une, du, des [V-doc map]; de la, de l' and the être exception are added here.

### `quantity-expressions`
- **Form:** adverbs of quantity + de/d' + bare noun: beaucoup, peu, un peu, trop, assez, plus, moins, autant, tant; measures and containers: un kilo, une bouteille, une tasse, un verre, un paquet + de. Exceptions: la plupart des, bien des (+ plural article), and de + definite article when the noun is specific (beaucoup des + noun specified by a relative).
- **Use:** quantities in shopping and description; a counted noun stays plural, a mass noun singular.
- **Pitfalls:** carrying the partitive (beaucoup des) (es muchos/pt-BR muitos have no de, but those learners overcorrect to des; en speakers also); pas mal de, plein de (colloquial) recognised (all); tout/toute/tous/toutes + article learnt as chunks (tout le monde, tous les jours), pronoun tous /tus/ in `indefinite-pronouns` (B2) [I]; zh-Hans/hi speakers omitting de.
- **Teach and prove:** typed fill-blank, choose de vs du/des, scene target (shopping list). Productive use = a typed or spoken quantity phrase with plain de.
- **Sources:** [V-doc FC `quantity-expressions`]; la plupart/bien des and the specific-noun case [I]. The map description says "never du" [V-doc map]; that holds for generic nouns only, not for a noun made specific by a relative (above) [I].

### `demonstrative-adjectives`
- **Form:** ce (masc. sing.), cet (masc. sing. before vowel or mute h), cette (fem. sing.), ces (plural); -ci / -là suffixed to the noun for near/far.
- **Use:** pointing to a particular item; each form means this or that; with time nouns ce matin, cette semaine = the current one.
- **Pitfalls:** ce before a vowel (all); seeking separate words for this vs that (en, es este/ese/aquel, pt-BR este/esse/aquele: Spanish and Portuguese have three-way systems, French one form plus -ci/-là); cet vs cette spelling (all, they sound alike).
- **Teach and prove:** choose-the-form, typed fill-blank, Say-it. Productive use = a correct demonstrative typed in a free noun phrase.
- **Sources:** [V-doc FC `demonstrative-adjectives`]; es/pt-BR three-way systems [I].

### `comparatives-superlatives`
- **Form:** plus / moins / aussi + adjective or adverb + que; superlative le/la/les plus/moins + adjective (+ de for the group); with a postposed adjective the article repeats; nouns: plus de / moins de / autant de + noun + que. Irregulars meilleur/mieux are B1 (`irregular-comparatives`); pire is recognised.
- **Use:** comparing people, things and actions.
- **Pitfalls:** de for "than" (es más que and pt-BR mais que match que, helpful; en speakers rarely err here but use dans after superlatives: *dans le monde for du monde); subject pronoun after que (*que je) (all); missing repeated article (all); zh-Hans 比 structure leads to reversed order.
- **Teach and prove:** choose-the-form, typed comparison from two cues, transform comparative → superlative. Productive use = a correct comparison typed or spoken in a free answer.
- **Sources:** [V-doc FC `comparatives-superlatives`]; zh-Hans and es/pt-BR notes [I].

### `adverb-formation`
- **Form:** feminine adjective + -ment (lente → lentement); vowel-final masculine + -ment (vrai → vraiment, poli → poliment); -ant/-ent → -amment/-emment (both pronounced [amɑ̃]); irregulars: gentiment, brièvement, énormément, précisément, bien, mal, mieux. Position: after the conjugated verb in simple tenses; short adverbs between auxiliary and participle in compound tenses; long -ment adverbs often after the participle or at clause edge.
- **Use:** manner and degree; position is the main structural difference from English (never between subject and verb).
- **Pitfalls:** building on the masculine (*heureuxment) (all); placing the adverb between subject and verb (en); es -mente and pt-BR -mente use the feminine too (helpful overlap), but -amment/-emment spelling is new.
- **Teach and prove:** transform adjective → adverb (typed), choose-the-position, typed sentence build from cues. Productive use = a correctly formed and placed adverb in a typed answer.
- **Sources:** [V-doc FC `adverb-formation`]; position rules and es/pt-BR -mente [I].

### `depuis-pendant-il-y-a`
- **Form:** depuis + duration or starting point with the present (ongoing); ça fait / il y a + duration + que + present; pendant + duration (closed stretch, any tense); il y a + duration = ago (with a past tense); pour + duration for an intended future stretch (label).
- **Use:** how long, since when, how long ago.
- **Pitfalls:** passé composé or a present perfect calque with depuis for ongoing states (en); es hace + time + que and pt-BR faz + time + que match ça fait… que (helpful), but es speakers use desde hace (two words) and may say *depuis il y a; il y a (ago) vs dans (in, from now) (all); zh-Hans speakers using 了 aspect for completed durations.
- **Teach and prove:** choose depuis / pendant / il y a, typed fill-blank, translate English perfect progressives. Productive use = a typed or spoken depuis + present for an ongoing situation.
- **Sources:** [V-doc FC `depuis-pendant-il-y-a`]; es/pt-BR comparison and pour [I].

### `shopping-money-vocab`
- **Form:** coûter, payer, essayer, la caisse, le prix, l'argent, la monnaie, le reçu/ticket de caisse, les soldes, la taille, la pointure, en espèces, par carte, faire les courses, faire les magasins; frequency bands 2–3, up to 4 for topic words [V-doc frequency/fr.md §Lessons and feed].
- **Use:** shops, markets and online shopping.
- **Pitfalls:** la monnaie for money (en, and es moneda is "coin", near the French sense, so es is safer); taille vs pointure (all); essayer = try on (all).
- **Teach and prove:** picture choose, typed recall, scene target (buy clothes). Productive use = a shopping noun or verb used correctly in a scene.
- **Sources:** [V-doc FC `shopping-money-vocab`]; es moneda [I].

### `travel-transport-vocab`
- **Form:** le train, le bus, le métro, l'avion, la voiture, le vélo, à pied; le billet, le ticket, le quai, la voie, le départ, l'arrivée, les bagages, la valise, la correspondance, rater, composter (recognition); en + enclosed vehicle, à + vélo/pied/cheval.
- **Use:** buying tickets, finding platforms, describing journeys.
- **Pitfalls:** par/avec for "by car" (en); es en coche matches en voiture (helpful) but es a pie matches à pied too; billet vs ticket (all); correspondance = connection, not letters (en).
- **Teach and prove:** picture choose, typed en/à + vehicle, scene target (station). Productive use = a correct transport phrase typed or spoken.
- **Sources:** [V-doc FC `travel-transport-vocab`]; correspondance and es overlap [I].

### `health-vocab`
- **Form:** le médecin, le docteur, la pharmacie, l'ordonnance, le médicament, le rendez-vous, avoir de la fièvre, avoir un rhume, avoir la grippe, tousser, se sentir, aller mieux; frequency bands 2–3, up to 4 for topic words [V-doc frequency/fr.md §Lessons and feed].
- **Use:** doctor's visits and pharmacy requests.
- **Pitfalls:** médecine for medicine taken (en, es medicina and pt-BR medicina both mean drugs too, so all three err); prescription calque (en); être malade vs avoir mal (all).
- **Teach and prove:** picture choose, typed recall, scene target (at the pharmacy). Productive use = a correct symptom or request phrase in a scene.
- **Sources:** [V-doc FC `health-vocab`]; es/pt-BR medicina [I].

### `daily-routine-vocab`
- **Form:** se réveiller, se lever, se laver, se doucher, s'habiller, se brosser les dents, prendre le petit déjeuner, partir, rentrer, se coucher, s'endormir, faire la vaisselle, faire le ménage; frequency bands 2–3, up to 4 for topic words [V-doc frequency/fr.md §Lessons and feed].
- **Use:** describing an ordinary day in the present and passé composé.
- **Pitfalls:** dropping reflexive pronouns (en, zh-Hans, hi); se réveiller vs se lever, se coucher vs s'endormir (all); possessive with body parts (en).
- **Teach and prove:** sequence ordering, typed fill-blank, scene target (describe your day). Productive use = a reflexive routine verb with correct pronoun typed or spoken.
- **Sources:** [V-doc FC `daily-routine-vocab`]; [V-doc FC `reflexive-verbs`].

### `leisure-sports-vocab`
- **Form:** jouer à + sport/game, jouer de + instrument, faire de + activity (du vélo, de la natation, de la randonnée), le loisir, le cinéma, la lecture, la musique, le week-end; frequency bands 2–3, up to 4 for topic words [V-doc frequency/fr.md §Lessons and feed].
- **Use:** hobbies and weekend activities, often in the passé composé.
- **Pitfalls:** one verb for all (en "play"); es jugar a / tocar (instrument) and pt-BR jogar / tocar map onto jouer à / jouer de with a verb mismatch for instruments (es, pt-BR say *toucher); hi and zh-Hans 打/踢 verb splits.
- **Teach and prove:** choose jouer à / jouer de / faire de, typed fill-blank with contraction, scene target. Productive use = a correct activity phrase with contraction typed or spoken.
- **Sources:** [V-doc FC `leisure-sports-vocab`]; transfer notes [I].

### `describing-people`
- **Form:** être + adjective (grand, mince, timide, sympa (invariable), bavard), avoir les cheveux / les yeux + adjective, porter des lunettes, avoir une barbe, ressembler à; irregular feminines (-eux/-euse, -eur/-euse, gentil/gentille, roux/rousse).
- **Use:** physical and character description; adjectives agree with the person.
- **Pitfalls:** no agreement (en, zh-Hans); mes cheveux sont + adjective instead of avoir les cheveux (en, es tengo el pelo matches avoir, helpful for es); sympa invariable (all).
- **Teach and prove:** picture description (typed), choose-the-form, scene target. Productive use = a typed or spoken description with at least one agreeing adjective and one avoir les … structure.
- **Sources:** [V-doc FC `describing-people`]; es overlap [I].

### `feelings-vocab`
- **Form:** content, heureux, triste, fâché, énervé, inquiet (inquiète), déçu, fier, stressé, fatigué; avoir l'air + adjective; être de bonne / mauvaise humeur; s'ennuyer, s'inquiéter; être + adjective + de + noun/infinitive.
- **Use:** saying how one feels and why.
- **Pitfalls:** énervé read as "nervous", déçu as "deceived" (en; es decepcionado and pt-BR decepcionado = disappointed, helpful); agreement of avoir l'air adjectives (variable, all); hi/zh-Hans speakers using a verb where French uses être + adjective.
- **Teach and prove:** picture choose, typed fill-blank with agreement, Say-it. Productive use = a correct feeling adjective with agreement typed or spoken.
- **Sources:** [V-doc FC `feelings-vocab`]; es/pt-BR cognates [I].

### `e-muet`
- **Form:** the unstressed e [ə] of monosyllables (je, me, te, le, de, ne, que, ce) and of word-internal syllables; deleted after a single pronounced consonant, kept where deletion would leave three consonants; word-final e silent; never deleted in the first syllable of an utterance in careful speech; one of two adjacent e's can drop.
- **Use:** recognising contracted spoken forms (j'te, p'tit, sam'di) and producing natural but not over-reduced speech.
- **Pitfalls:** pronouncing every e as a full vowel (en, es, pt-BR: Spanish has no schwa, [V-doc contrast]); over-deletion making clusters (all); hi/zh-Hans speakers inserting vowels into the remaining cluster.
- **Teach and prove:** listening (which e is dropped), Say-it with both careful and reduced forms. Practice only (D8).
- **Sources:** [V-doc FC `e-muet`]; deletion constraints [I]; [V-doc contrast] (es).

### `vowel-contrasts`
- **Form:** /y/ vs /u/ (tu / tout, rue / roue), /e/ vs /ɛ/ (les / lait, é / è), and /ø/ vs /œ/ (peu / peur, recognition). Open e in closed syllables (première); the /e/–/ɛ/ contrast is weak word-finally for many speakers.
- **Use:** /y/–/u/ is fully contrastive and frequent; é/è matters for spelling-to-sound and some minimal pairs (verb endings -é vs -ais in careful speech).
- **Pitfalls:** /y/ → /u/ (en, es, pt-BR, hi: none has front rounded vowels, [V-doc contrast]); zh-Hans has ü [y] (helpful overlap) but Pinyin u spelling misleads; é as a glide [eɪ] (en).
- **Teach and prove:** minimal-pair listening, Say-it pairs. Practice only (D8). The map's judgement call proposes moving it to A1 [V-doc fr.md, Judgement calls 4].
- **Sources:** [V-doc FC `vowel-contrasts`]; [V-doc contrast]; zh-Hans ü [I].

### `rhythm-and-stress`
- **Form:** syllable-timed rhythm; no lexical stress; final lengthening/prominence on the last full syllable of a rhythmic group; schwa does not carry it. Emphatic accent exists (recognition): on the first consonant-initial syllable of the word; for vowel-initial words the second syllable, or the first with a liaison consonant or glottal stop [V, resolver, read 2026-12-09: https://en.wikipedia.org/w/index.php?title=French_phonology&action=raw §Emphatic stress, citing Tranel 1987].
- **Use:** groups are the unit of meaning in speech; misplaced word stress may hurt intelligibility more than many vowel errors *(judgement)* [I].
- **Pitfalls:** lexical stress on word-initial or penultimate syllables (en; es and pt-BR also have lexical stress, often penultimate); vowel reduction (en); zh-Hans tone transfer onto syllables; hi stress patterns.
- **Teach and prove:** listening (where the group ends), Say-it with group chunking. Practice only (D8).
- **Sources:** [V-doc FC `rhythm-and-stress`]; [V-doc fr.md, Pronunciation inventory notes]; es/pt-BR stress [I].

### `polite-requests`
- **Form:** conditional softeners je voudrais, j'aimerais, pourriez-vous / vous pourriez, est-ce que je pourrais; question form instead of imperative; cushions excusez-moi, s'il vous plaît, si possible, merci d'avance; negative question vous n'auriez pas… (softest); ça vous dérange si…
- **Use:** stacking softeners to the size of the request and the social distance.
- **Pitfalls:** bare imperative + s'il vous plaît (en); je veux (en, es quiero, pt-BR quero, zh-Hans 我要, all of which are polite enough at home but blunt in French); hi speakers with honorific verb forms map onto vous but not the conditional.
- **Teach and prove:** transform blunt → polite, choose the fitting level, scene target (ask a stranger for help). Productive use = a conditional-softened request in a scene.
- **Sources:** [V-doc FC `polite-requests`]; [V-doc curriculum-map.md §5, M6]; native-language politeness [I].

### `imparfait`
- **Form:** nous-form stem (minus -ons) + -ais, -ais, -ait, -ions, -iez, -aient; être → ét-; -ger/-cer keep spelling (mangeais, commençais); -ier verbs give -iions/-iiez (étudiions).
- **Use:** description and background in the past, habits (used to), ongoing past actions, states (age, weather, feelings); also politeness (je voulais) and si + imparfait (B1).
- **Pitfalls:** building on the je-form (all); pronouncing -aient (all); zh-Hans speakers without tense marking ([V-doc contrast]); es/pt-BR have an imperfect (hablaba, falava) that maps closely (helpful), so their errors are in the event/background boundary (`imparfait-vs-pc`).
- **Teach and prove:** typed fill-blank, transform present → imparfait, scene target (describe your childhood). Productive use = a correctly formed imparfait typed or spoken in a free description.
- **Sources:** [V-doc FC `imparfait`]; -ier and -ger/-cer spellings [I]; [V-doc curriculum-map.md §5, M9].

### `object-pronouns`
- **Form:** direct: me, te, le, la (l'), nous, vous, les; indirect (à + person): me, te, lui, nous, vous, leur. Placed before the conjugated verb, before the auxiliary in compound tenses, before the infinitive with a modal or aller. Leur (pronoun) never takes -s.
- **Use:** avoiding repetition; the direct/indirect choice follows the verb's construction (téléphoner à, parler à, aider + direct, écouter + direct, attendre + direct).
- **Pitfalls:** placing after the verb (en, [V-doc contrast]); le/la for "to him/her" (en); verb-construction mismatches (es/pt-BR llamar a alguien direct but téléphoner à indirect); hi SOV order with postpositions; pt-BR colloquial ele as object (*je vois il) transfer; leurs for the pronoun (all).
- **Teach and prove:** transform noun → pronoun, choose direct vs indirect, typed fill-blank, Say-it. Productive use = a correctly placed object pronoun typed or spoken in a free answer.
- **Sources:** pronoun inventory and position before the finite verb [V] §Word order; [V-doc FC `object-pronouns`]; [V-doc contrast] (en); verb constructions and pt-BR transfer [I].

### `savoir-vs-connaitre`
- **Form:** savoir (sais, sais, sait, savons, savez, savent; participle su) + que/si/où/comment clause, + infinitive (skill), or + a piece of information; connaître (connais, connais, connaît/connait, connaissons…, participle connu) + a noun for a person, place or work.
- **Use:** knowing facts and how-to vs being acquainted with.
- **Pitfalls:** connaître for everything (en, zh-Hans 知道/认识 is actually a parallel split, helpful); es saber/conocer and pt-BR saber/conhecer match closely (strong overlap; errors rare); pouvoir for learnt skills (en "can swim").
- **Teach and prove:** choose savoir/connaître, typed fill-blank, translate. Productive use = correct choice typed in a free sentence.
- **Sources:** [V-doc FC `savoir-vs-connaitre`]; es/pt-BR and zh-Hans overlaps [I]; connait spelling (1990 reform) [I].

### `relative-qui-que`
- **Form:** qui = subject of the relative clause (never elided), que (qu') = direct object; qui after a preposition for persons (avec qui).
- **Use:** joining two clauses about the same noun; qui is followed by a verb, que by a subject.
- **Pitfalls:** choosing qui for people and que for things (en who/which transfer); eliding qui (*qu'est arrivé) (all); omitting the relative pronoun as English does (en); es/pt-BR que for both subject and object (es, pt-BR); zh-Hans 的 pre-nominal relatives, so the post-nominal clause is new; hi relative-correlative (jo… vah) structures.
- **Teach and prove:** choose qui/que, typed joining with cues, transform two clauses into one (cue words only). Productive use = a correct qui or que in a typed answer. Participle agreement after que is B1.
- **Sources:** [V-doc map]; [V-doc curriculum-map.md §5, M11]; rule and transfer notes [I]; no FC card for this id today.

### `invitations-and-arrangements`
- **Form:** tu veux / vous voulez + infinitive, ça te dit de, on pourrait, et si on + imparfait (chunk), d'accord, avec plaisir, volontiers, désolé, je ne peux pas, je suis pris, une autre fois, on se retrouve à/devant, à quelle heure, rendez-vous à.
- **Use:** suggesting, accepting, declining with an excuse, fixing time and place, apologising.
- **Pitfalls:** blunt refusals without an excuse (en, zh-Hans culture differences vary); je suis occupé is fine but je suis libre for "I'm free" is correct while *je suis gratuit is wrong (en: free = gratuit); rendez-vous meaning any appointment, not only romance (en).
- **Teach and prove:** scene target (arrange to meet), choose the fitting reply, typed message. Productive use = a scene with a suggestion or acceptance/refusal and a time/place fixed.
- **Sources:** scope [V-doc map]; [V-doc curriculum-map.md §6, D3]; forms [I]; no FC card today.

### `informal-messages`
- **Form:** openers salut, coucou, hello; closers bisous, bises, à plus (A+), à bientôt, @+; texting abbreviations: slt, mdr, stp/svp, pk (pourquoi), bcp, dsl, jsp, tkt, cc, rdv; dropped ne and on for nous in writing between friends.
- **Use:** texts and informal emails with friends and family; bisous/bises are normal between friends and family, not with colleagues one calls vous.
- **Pitfalls:** formal closings to friends or bisous to a boss (all); English abbreviations (lol for mdr, en); zh-Hans/hi speakers transferring emoji or honorific conventions; using SMS spelling in formal writing (all).
- **Teach and prove:** recognition of abbreviations (choose meaning), typed short message with opener and closer, choose register. Productive use = an appropriate informal message typed with a fitting opener and closer.
- **Sources:** scope [V-doc map]; [V-doc curriculum-map.md §6, D3]; the abbreviation list [I] (check against a current source before teaching); no FC card today.

### `nature-and-animals-vocab`
- **Form:** le chien, le chat, l'oiseau, le cheval, la vache, le poisson; la mer, la montagne, la forêt, la campagne, le lac, la rivière / le fleuve, l'arbre, la fleur; frequency bands 2–3, up to 4 for topic words [V-doc frequency/fr.md §Lessons and feed].
- **Use:** describing places, holidays and the natural world.
- **Pitfalls:** rivière vs fleuve (river that ends in another river vs in the sea) (all); gender traps (la mer vs es el mar, pt-BR o mar; l'arbre m. vs es el árbol m. matches, pt-BR a árvore f.); campagne = countryside (en "campaign").
- **Teach and prove:** picture choose, typed recall with article. Productive use = noun with correct article typed or spoken.
- **Sources:** scope [V-doc map]; [V-doc curriculum-map.md §6, D3]; fleuve/rivière and gender comparisons [I]; no FC card today.

### `dropped-ne-in-speech`
- **Form:** spoken negation with pas alone (and jamais, plus, rien, personne alone); often combined with reductions (j'sais pas → chais pas). Written French keeps ne.
- **Use:** recognition of normal informal speech; production is allowed in informal speaking but not in writing tasks graded for standard French.
- **Pitfalls:** copying the dropped ne into writing (all); misreading plus without ne (more vs no more) (all); es and pt-BR speakers already negate with one word before the verb, so they may drop pas rather than ne ([V-doc contrast]).
- **Teach and prove:** listening: is this negative?, transform speech form → written form. Proving use = a listening item: the learner identifies that an utterance with pas but no ne is negative, or picks plus = "no more" against "more". The written transform (restoring ne) is practice only; it proves A1 `negation`, not this concept.
- **Sources:** ne often dropped in colloquial speech [V] §Negation (Colloquial usage); [V-doc curriculum-map.md §5, M12]; [V-doc contrast] (es).

### `online-transactions`
- **Form:** website labels: ajouter au panier, mon panier, valider, commander, payer, livraison, retrait en magasin, réserver, se connecter, créer un compte, mot de passe, annuler, confirmer, suivant; imperative and infinitive instructions (cliquez, veuillez saisir, ne pas…).
- **Use:** ordering goods, booking, following simple site instructions. Instructions often use the infinitive as an imperative.
- **Pitfalls:** missing that an infinitive is an instruction (all); valider = confirm, not "validate" in the English sense only (en); date and address formats (en, zh-Hans).
- **Teach and prove:** online-format item (mock checkout or booking page): choose the right button, fill fields. Productive use = completing a mock booking with correct field entries.
- **Sources:** scope [V-doc map]; [V-doc curriculum-map.md §6, D9 online]; interface vocabulary [I]; no FC card today.

### `relaying-the-main-point`
- **Form:** il/elle dit que (present, no tense change), c'est à propos de, en gros, le message dit, il faut + infinitive (relaying an instruction), connectors mais, donc, parce que.
- **Use:** telling someone the main point of a short text, message or announcement (station, school, workplace).
- **Pitfalls:** relaying every detail instead of the point (all); keeping the source's je instead of shifting to il/elle (all); dropping que (en).
- **Teach and prove:** mediation format (step 0g): source message, then a typed or spoken relay; graded on main point and form. Productive use = a relay that carries the main point with a correct reporting frame.
- **Sources:** scope [V-doc map]; [V-doc curriculum-map.md §6, D9 mediation]; forms [I]; no FC card today.

### `group-task-language`
- **Form:** qu'est-ce que tu en penses / vous en pensez (chunk with en), on pourrait, et si on + imparfait, je propose de, d'accord, je suis d'accord / pas d'accord, bonne idée, ça marche, c'est à qui.
- **Use:** asking for views, proposing, finding agreement in a shared task, face to face or online.
- **Pitfalls:** je suis d'accord avec (correct) vs *j'accorde (calque) (en, es estoy de acuerdo maps well); blunt disagreement (all); zh-Hans/hi speakers avoiding open disagreement may under-use pas d'accord (cultural, [I]).
- **Teach and prove:** scene target (plan something together), choose the fitting move, typed chat turn. Productive use = a proposal or agreement move used correctly in a scene.
- **Sources:** scope [V-doc map]; [V-doc curriculum-map.md §6, D9 mediation]; forms [I]; no FC card today.

## B1

### `imparfait-vs-pc`
- **Form:** passé composé for completed events that move a narrative forward or are bounded (once, a counted number of times, a stated duration with pendant); imparfait for background, description, states, habits and actions in progress interrupted by an event. Cue labels: tout à coup, soudain, un jour (PC); d'habitude, tous les jours, pendant que, à l'époque (imparfait).
- **Use:** the core B1 narrative choice; the same verb can take either with a meaning change (savoir: j'ai su = I found out / je savais = I knew; connaître, pouvoir, vouloir similarly).
- **Pitfalls:** PC for everything (en, [V-doc contrast]); imparfait for bounded durations (all); es and pt-BR have the same aspect split in their simple past/imperfect (helpful), but map pretérito to passé simple rather than PC (pt-BR, [V-doc contrast]); zh-Hans and hi speakers have aspect but not this tense pair.
- **Teach and prove:** choose-the-tense in a cued narrative frame, typed fill-blank in a story, scene target (tell what happened). Productive use = a typed or spoken narrative of at least two clauses with correct tense choice for event and background.
- **Sources:** [V-doc FC `imparfait-vs-pc`]; meaning change with savoir/pouvoir [I]; [V-doc contrast] (en, pt-BR).

### `subjunctive-intro`
- **Form:** present subjunctive stem = ils-form of the present minus -ent, + -e, -es, -e, -ions, -iez, -ent (nous/vous identical to the imparfait). Irregulars: être (sois, soit, soyons, soyez, soient), avoir (aie, ait, ayons…), aller (aille, allions), faire (fasse), pouvoir (puisse), savoir (sache), vouloir (veuille, voulions); two-stem verbs (venir: vienne / venions, prendre: prenne / prenions).
- **Use:** required after il faut que (and il est nécessaire que); with no specific subject, il faut + infinitive is used instead.
- **Pitfalls:** indicative after il faut que (all); es and pt-BR have a subjunctive with similar triggers (helpful; es hay que + infinitive matches il faut + infinitive), but their present-subjunctive vowel swap (-e/-a) does not transfer; en, zh-Hans and hi have no productive subjunctive; aie vs ait spelling (all).
- **Teach and prove:** choose indicative/subjunctive, typed fill-blank of the form, transform il faut + infinitive → il faut que + subject. Productive use = a correct subjunctive form after il faut que typed or spoken.
- **Sources:** subjunctive exists as a mood [V] §Verbs; formation and irregulars [V-doc FC `subjunctive-intro`] and [I]; es/pt-BR comparison [I].

### `spoken-fillers`
- **Form:** du coup, en fait, bref, quoi (utterance-final), hein, ben, bon, alors, genre (youth, recognition), voilà, euh, tu vois.
- **Use:** structuring and softening speech; listening cues for topic shifts and conclusions. Speech and informal texts only.
- **Pitfalls:** actuellement for "actually" (en); overuse (all); importing English "like" / es "o sea" / pt-BR "tipo" as calques (genre is the French counterpart but marked young); using fillers in formal writing (all).
- **Teach and prove:** listening (what function does it serve), choose the filler for a function, Say-it. Productive use = one filler used appropriately in a spoken scene; recognition is the main target.
- **Sources:** [V-doc FC `spoken-fillers`]; genre/tipo/o sea [I].

### `idioms`
- **Form:** fixed expressions learnt whole, mostly built on avoir, être, faire, poser, coûter (labels such as poser un lapin, avoir le cafard, coûter les yeux de la tête, avoir un coup de foudre); only the verb inflects.
- **Use:** casual speech and media; meaning is non-compositional.
- **Pitfalls:** translating native idioms word for word (all; en example on the FC card); changing determiners inside the chunk (all); register misjudgement (all).
- **Teach and prove:** choose-the-meaning, match idiom to situation, typed completion of the chunk. Productive use = an idiom used in a fitting scene with correct verb form (recognition carries most of the weight at B1).
- **Sources:** [V-doc FC `idioms`]; idiom labels [I] and FC card.

### `formal-register`
- **Form:** vous + conditional softeners, je vous remercie, veuillez + infinitive, je vous prie de, cordialement, madame / monsieur as address; standard vs familiar pairs (travail/boulot, chose/truc, ami/pote, argent/fric, voiture/bagnole); full negation; inversion questions.
- **Use:** shifting tone for strangers, officials, customers, employers and formal writing.
- **Pitfalls:** thinking vous alone is enough (en); familiar nouns in formal contexts (all, after media exposure); es speakers' usted maps well (helpful) but es emails close with saludos, calqued as *salutations alone; zh-Hans and hi speakers may over-formalise, which is safer.
- **Teach and prove:** transform informal → formal, choose register, typed formal email lines (cues only). Productive use = a typed formal message with consistent register.
- **Sources:** [V-doc FC `formal-register`]; es and zh-Hans/hi notes [I].

### `en-y-pronouns`
- **Form:** en replaces de + noun (partitive, quantity with the number kept after the verb, verbs built with de); y replaces à + thing and locatives (à, en, chez, dans, sur + place). Position: like other object pronouns, before the conjugated verb or infinitive; il y a, il y en a; j'y vais.
- **Use:** avoiding repetition; with persons, de + person → de lui/d'elle and à + person → lui/leur or à lui (penser à).
- **Pitfalls:** omitting en with quantities (en, es, pt-BR: no equivalent, [V-doc contrast]); le after verbs with de/à (all); y for persons (all); zh-Hans and hi speakers dropping the object entirely, which is grammatical in their languages.
- **Teach and prove:** transform with en or y, choose en/y/le/lui, typed answer to a question requiring en with a number. Productive use = a typed or spoken answer using en or y correctly.
- **Sources:** y and en in the pre-verbal pronoun sequence [V] §Word order; [V-doc FC `en-y-pronouns`]; [V-doc contrast] (es, pt-BR).

### `pronoun-order`
- **Form:** pre-verbal order: me/te/se/nous/vous → le/la/les → lui/leur → y → en. Me/te/nous/vous do not combine with lui/leur (use à + stressed pronoun). The cluster sits before the auxiliary and between ne and the verb.
- **Use:** double replacement in everyday speech (giving, telling, showing).
- **Pitfalls:** person-first order (*je lui le) (all); es se lo and pt-BR order (lho, rare in pt-BR) mislead (es puts the indirect first: se lo doy, the opposite of French le lui); hi SOV and zh-Hans no clitics ([V-doc contrast] hi).
- **Teach and prove:** transform with two nouns → two pronouns, choose the order, typed fill-blank. Productive use = a typed sentence with two correctly ordered object pronouns.
- **Sources:** the pre-verbal sequence [V] §Word order; [V-doc FC `pronoun-order`]; es order contrast [I]; [V-doc contrast] (hi).

### `imperative-with-pronouns`
- **Form:** affirmative: pronouns after the verb with hyphens; me/te → moi/toi (m'/t' before en); order direct before indirect (le-moi, les-lui), then y, then en; -s restored on -er tu forms before y/en. Negative: normal pre-verbal order (ne + pronouns + verb + pas).
- **Use:** commands with replaced objects, including reflexive imperatives (affirmative: verb + -toi; negative: ne + te + verb + pas).
- **Pitfalls:** pre-verbal pronouns in affirmative commands (all); post-verbal in negative ones (all); es attaches pronouns to the affirmative imperative too (dámelo, helpful, but with the opposite internal order); pt-BR colloquial pre-verbal clitics (me dá) transfer to *me le donne.
- **Teach and prove:** transform statement → affirmative and negative command, typed fill-blank, Say-it. Productive use = a correct affirmative imperative with a pronoun and a correct negative counterpart typed.
- **Sources:** [V-doc FC `imperative-with-pronouns`]; es/pt-BR clitic patterns [I].

### `possessive-pronouns`
- **Form:** le mien/la mienne/les miens/les miennes; le tien…; le sien…; le/la nôtre, les nôtres; le/la vôtre, les vôtres; le/la leur, les leurs. Article contracts with à/de (au mien, des nôtres). Circumflex on pronoun nôtre/vôtre, not on adjectives notre/votre.
- **Use:** mine/yours/theirs without repeating the noun; agreement with the possessed thing. À + stressed pronoun (à moi) is the everyday predicative "mine".
- **Pitfalls:** agreement with the owner (en); omitting the article (en, es: el mío matches, helpful; pt-BR o meu matches); notre/nôtre spelling (all).
- **Teach and prove:** choose-the-form, transform noun phrase → pronoun, typed fill-blank. Productive use = a correct possessive pronoun typed in a free comparison.
- **Sources:** [V-doc FC `possessive-pronouns`]; es/pt-BR overlap [I].

### `demonstrative-pronouns`
- **Form:** celui, celle, ceux, celles + -ci/-là, + de + noun, or + relative clause; neutral ce qui (subject), ce que (object), ce dont (de-verbs); neutral ceci, cela, ça.
- **Use:** "the one(s)", "this one / that one", and "what" introducing an embedded clause.
- **Pitfalls:** celui alone (all); qu'est-ce que or quoi for embedded "what" (en, es lo que / pt-BR o que map well onto ce que, helpful); ça vs cela register (all).
- **Teach and prove:** choose-the-form, typed fill-blank, transform direct question → embedded clause (ce que). Productive use = a typed sentence with celui/celle + complement or ce que/ce qui.
- **Sources:** [V-doc FC `demonstrative-pronouns`]; es/pt-BR overlap [I].

### `reversed-verbs-manquer-plaire`
- **Form:** manquer à, plaire à, rester à (il me reste), convenir à, aller à (suit): the thing missed/liked is the grammatical subject; the experiencer is an indirect object (me, te, lui, nous, vous, leur). Plaire: plaît, plaisent; participle plu.
- **Use:** missing someone, liking something (plaire is slightly more formal than aimer), what is left.
- **Pitfalls:** English order (*je te manque for I miss you) (en, zh-Hans, hi... note: hi mujhe… yād ātī hai is a dative-experiencer construction, a helpful overlap); es gustar and pt-BR (es: me gusta is reversed, helpful for plaire; pt-BR gostar de is not reversed, so pt-BR errs); manquer with a direct object means "to miss (a train)" (all).
- **Teach and prove:** transform English-order cue → French order, choose subject, typed fill-blank. Productive use = a correct manquer à or plaire à construction typed or spoken.
- **Sources:** [V-doc FC `reversed-verbs-manquer-plaire`]; es/hi/pt-BR comparisons [I].

### `relative-dont-ou`
- **Form:** dont replaces de + noun (verbs and adjectives built with de, "whose" with a definite article after dont, "including"); où for place and time (le jour où); lequel forms after other prepositions are B2.
- **Use:** joining clauses where the second clause's verb or noun takes de or a place/time.
- **Pitfalls:** que for dont (all); quand for "the day when" (en, es cuando, pt-BR quando); stranding the preposition (en); whose + noun without article (en).
- **Teach and prove:** choose qui/que/dont/où, typed joining with cues, transform. Productive use = a typed relative clause with correct dont or où.
- **Sources:** [V-doc FC `relative-dont-ou`]; es/pt-BR transfer [I].

### `interrogative-pronouns`
- **Form:** qui est-ce qui / qui est-ce que, qu'est-ce qui / qu'est-ce que; short qui (subject), que + inversion, quoi (after prepositions and in situ); lequel, laquelle, lesquels, lesquelles (with à/de contractions auquel, duquel).
- **Use:** asking who/what as subject or object, and which one among options.
- **Pitfalls:** qu'est-ce que for subject "what" (all); stranded prepositions (en); es qué / pt-BR o que map to both que and quoi, so these learners say *que tu fais in situ; lequel agreement (all).
- **Teach and prove:** choose-the-form (subject/object, person/thing), typed question from a cue, transform. Productive use = a typed or spoken question with the correct form.
- **Sources:** [V-doc FC `interrogative-pronouns`]; wh-questions [V] §Question formation (Wh-questions); es/pt-BR [I].

### `plus-que-parfait`
- **Form:** imparfait of avoir or être + past participle, same auxiliary and agreement rules as the passé composé.
- **Use:** an action prior to another past point; used in reported speech after a past reporting verb (B2) and with si for regrets (B2).
- **Pitfalls:** using PC for the earlier action (en, since English drops "had"); avoir with être verbs (all); es pluscuamperfecto and pt-BR mais-que-perfeito composto map closely (helpful).
- **Teach and prove:** choose PC/PQP in a cued timeline, typed fill-blank, transform. Productive use = a correctly formed PQP typed in a narrative.
- **Sources:** [V-doc FC `plus-que-parfait`]; es/pt-BR [I].

### `past-participle-agreement`
- **Form:** with être: agreement with the subject; pronominal verbs: with the subject if the reflexive is direct, no agreement when a direct object follows or when se is indirect (se parler, se téléphoner); with avoir: agreement with a preceding direct object (pronoun le/la/les/me/te/nous/vous, que, or a fronted interrogative quel + noun); never with en.
- **Use:** written French; audible in some participles (faite, prise, mise, écrite).
- **Pitfalls:** agreeing with the subject after avoir (all); missing the preceding-object agreement (all, including native writers); agreeing with en (all); hi speakers, whose perfective participles agree with the object in ergative clauses, may over-agree.
- **Teach and prove:** typed fill-blank, choose agrees/does not agree with reason, Say-it for audible cases. Productive use = a typed sentence with correct agreement after a preceding direct-object pronoun or que.
- **Sources:** agreement with the preceding direct object with avoir [V] §Verbs; [V-doc FC `past-participle-agreement`]; pronominal and en cases, hi ergative [I].

### `conditionnel-present`
- **Form:** future stem + imparfait endings (-ais, -ais, -ait, -ions, -iez, -aient); irregular stems as in the future.
- **Use:** politeness, wishes, advice (tu devrais), hypotheticals with si + imparfait, future in the past (B2), unconfirmed report (B2 `conditional-of-report`).
- **Pitfalls:** infinitive-based stems for irregular verbs (*voulerais) (all); -ai vs -ais confusion in writing (all, they sound alike for many speakers); es and pt-BR conditionals are formed the same way (helpful).
- **Teach and prove:** typed fill-blank, transform future → conditional, choose meaning (polite/hypothetical). Productive use = a correctly formed conditional typed or spoken in a request, wish or advice.
- **Sources:** [V-doc FC `conditionnel-present`]; es/pt-BR [I].

### `si-clauses-present`
- **Form:** si + present, main clause in the future, present, near future or imperative; si → s' only before il/ils.
- **Use:** real, possible conditions.
- **Pitfalls:** future after si (all; es si + present matches, helpful; pt-BR se + future subjunctive (se eu for) has no French counterpart and may lead to subjunctive or future after si); s'elle (all).
- **Teach and prove:** choose the tense after si, typed completion with cues, transform. Productive use = a typed or spoken real condition with present after si.
- **Sources:** [V-doc FC `si-clauses-present`]; pt-BR future subjunctive [I].

### `si-clauses-imperfect`
- **Form:** si + imparfait, main clause in the conditional; clauses may swap order; si + imparfait alone as a suggestion (recognition).
- **Use:** unreal or unlikely present/future conditions; advice frame si j'étais toi.
- **Pitfalls:** conditional after si (all, and colloquial native speech, which the grader must reject in writing); es si + imperfect subjunctive and pt-BR se + imperfect subjunctive lead to a subjunctive or a conditional after si (es, pt-BR); en "if I would" transfer.
- **Teach and prove:** choose the tense pair, typed completion, transform real → unreal condition. Productive use = a typed or spoken unreal condition with imparfait + conditional.
- **Sources:** [V-doc FC `si-clauses-imperfect`]; es/pt-BR subjunctive transfer [I].

### `future-after-quand`
- **Form:** quand, lorsque, dès que, aussitôt que, une fois que, tant que + future when the time reference is future; futur antérieur (aurai fini) for anteriority is recognised here and taught at B2.
- **Use:** future time clauses, where English keeps the present.
- **Pitfalls:** present after quand (en, zh-Hans, hi); es cuando + present subjunctive and pt-BR quando + future subjunctive have no French match, so es speakers may try a subjunctive; quand + present for habitual truths is correct (all must keep the distinction).
- **Teach and prove:** choose present/future after quand by time reference, typed fill-blank, translate. Productive use = a typed future time clause with the future after quand or dès que.
- **Sources:** [V-doc FC `future-after-quand`]; es/pt-BR [I].

### `subjunctive-after-emotion`
- **Form:** que + subjunctive after vouloir, aimer, préférer, souhaiter, être content/triste/désolé/surpris, avoir peur (with optional expletive ne, recognition), regretter, douter, ne pas penser/croire, il est possible que; infinitive when subjects are the same (with de after adjectives of emotion). Indicative after espérer, penser, croire (affirmative), il est probable que.
- **Use:** wishes, emotions and doubt about another person's action.
- **Ownership:** this concept owns the volition and emotion triggers; the negated opinion frame (ne pas penser/croire que) is credited to `expressing-opinion` (B1) as a chunk, and the mood contrast (affirmative vs negated, possible vs probable, espérer vs souhaiter) to `subjunctive-vs-indicative` (B2). Items here use volition and emotion triggers only *(judgement)*.
- **Pitfalls:** infinitive or object + infinitive calques for "I want you to" (en, zh-Hans, hi); que + subjunctive with the same subject (all); espérer + subjunctive (es esperar que + subjunctive, pt-BR esperar que + subjunctive: both transfer the wrong mood); indicative after doubt (all).
- **Teach and prove:** choose subjunctive/indicative/infinitive, typed fill-blank, transform. Productive use = a typed sentence with a correct trigger + que + subjunctive and different subjects.
- **Sources:** [V-doc FC `subjunctive-after-emotion`]; expletive ne exists [V] §Negation (Expletive ne); es/pt-BR espérer transfer [I].

### `gerund-en-participle`
- **Form:** en + present participle (-ant on the nous stem; étant, ayant, sachant); invariable; tout en for simultaneity with contrast.
- **Use:** simultaneity, manner/means, time (on doing), condition; the gerund's subject must be the main clause subject.
- **Pitfalls:** -ant wherever English has -ing (progressive, after aimer, as subject) (en; es gerundio and pt-BR gerúndio are used for progressives, so être + -ant form, *mangeant after être); dangling subject (all); confusing with the agreeing verbal adjective (B2).
- **Teach and prove:** transform two clauses → gerund, typed form, choose meaning (while/by/on). Productive use = a typed sentence with a correct gerund and shared subject.
- **Sources:** [V-doc FC `gerund-en-participle`]; tout en and es/pt-BR [I].

### `infinitive-complements`
- **Form:** verb + bare infinitive (aimer, préférer, vouloir, pouvoir, devoir, savoir, aller, espérer, compter); verb + à (commencer, apprendre, aider qqn, réussir, continuer, hésiter, inviter qqn, chercher); verb + de (essayer, oublier, décider, arrêter, refuser, accepter, finir, regretter, avoir besoin/envie, demander/dire à qqn de). Pronoun objects go before the infinitive.
- **Use:** chaining verbs; the preposition is lexical.
- **Pitfalls:** à for every "to" (en); adding de after aimer (all); es and pt-BR have their own lists that partly mismatch (es tratar de matches essayer de; pt-BR começar a matches; es aprender a matches; es decidir + bare infinitive vs French décider de); zh-Hans no linker.
- **Teach and prove:** choose Ø/à/de, typed fill-blank, sorting. Productive use = a typed sentence with a correct verb + preposition + infinitive for a verb not shown in the prompt's example.
- **Sources:** [V-doc FC `infinitive-complements`]; es/pt-BR lists [I].

### `pronominal-verbs-uses`
- **Form:** reciprocal se (plural or on subjects), passive se with a thing subject (ça se dit, ça se fait), lexically pronominal verbs with their own meaning (se souvenir de, s'en aller, se tromper, se passer, s'entendre avec, s'occuper de, se rendre compte). All take être in compound tenses.
- **Use:** "each other", general norms, and meaning changes.
- **Pitfalls:** l'un l'autre calques (en); omitting se (en, zh-Hans); es se impersonal/passive (se dice) maps well (helpful) but es uses se for unplanned events (se me olvidó) which French lacks; pt-BR colloquial clitic loss.
- **Teach and prove:** choose meaning (reflexive/reciprocal/passive/lexical), typed fill-blank, translate. Productive use = a typed sentence using a reciprocal or passive se correctly.
- **Sources:** [V-doc FC `pronominal-verbs-uses`]; es se constructions [I].

### `impersonal-expressions`
- **Form:** il pleut, il fait, il faut, il vaut mieux + infinitive or que + subjunctive, il s'agit de, il reste, il manque, il suffit de, il paraît que, il arrive que, il est + adjective + de + infinitive (written) vs c'est + adjective + de (speech).
- **Use:** stating necessity, preference, topic, existence and hearsay with an empty il; the verb stays singular.
- **Pitfalls:** real subject in subject position (a noun subject with s'agir instead of impersonal il) (all); plural verb agreement with the logical subject after il (all); es se trata de matches il s'agit de (helpful); il est vs c'est register (all).
- **Teach and prove:** transform, choose il / c'est, typed fill-blank. Productive use = a typed sentence with a correct impersonal construction.
- **Sources:** [V-doc FC `impersonal-expressions`]; es overlap [I].

### `negation-beyond-pas`
- **Form:** positions in compound tenses: pas, jamais, plus, rien between auxiliary and participle; personne, aucun(e), que, ni… ni, nulle part after the participle; before an infinitive ne + pas/jamais/plus/rien together in front (ne pas faire), personne after; rien, personne, aucun as subjects with ne and no pas; ne… que = only; combinations (ne… plus jamais, ne… plus rien).
- **Use:** the full negative system in all tenses, scoped above A1 per `curriculum-map.md` §5.
- **Pitfalls:** adding pas to rien/personne (all); double negation read as positive (en); es and pt-BR negative concord (no… nadie, não… ninguém) is a helpful overlap; ne… que read as negative (all); infinitive negation order (all).
- **Teach and prove:** transform, choose position, typed fill-blank in compound tenses. Productive use = a typed negative in a compound tense or with a subject negative, correctly placed.
- **Sources:** negative words and their placement, "follow finite verbs but precede infinitives" [V] §Negation and §Word order (Negation); [V-doc FC `negation-beyond-pas`]; [V-doc curriculum-map.md §5, "Considered and kept"]; es/pt-BR [I].

### `irregular-comparatives`
- **Form:** bon → meilleur (agrees), le meilleur; bien → mieux (invariable), le mieux; mauvais → plus mauvais or pire; mal → plus mal (pis, recognition). C'est mieux vs c'est meilleur (preferable vs tastes/is better in quality).
- **Use:** "better/best" split by adjective vs adverb.
- **Pitfalls:** meilleur after verbs (en); plus bon / plus bien (all); es mejor and pt-BR melhor serve both functions, so these speakers err like en.
- **Teach and prove:** choose meilleur/mieux, typed fill-blank, translate. Productive use = correct choice typed or spoken in a free comparison.
- **Sources:** [V-doc FC `irregular-comparatives`]; pire/pis and es/pt-BR [I].

### `written-homophones`
- **Form:** a/à, ou/où, et/est, son/sont, on/ont, ce/se, ces/ses, c'est/s'est, la/là/l'a, mais/mes, leur/leurs, quel/quelle/qu'elle; plus the -é/-er/-ez verb homophony (parlé/parler/parlez), taught with a swap test (replace with avait, était, mon, il, vendu…).
- **Use:** spelling accuracy in writing; the grader marks these as grammar errors.
- **Pitfalls:** spelling by sound (all, including native writers); en speakers ignore accents on à/où; zh-Hans and hi speakers using phonetic strategies.
- **Teach and prove:** choose-the-spelling in context, typed dictation of short phrases (labels), swap-test items. Productive use = correct spelling in typed free writing where the homophone occurs.
- **Sources:** [V-doc FC `written-homophones`]; -é/-er/-ez homophony [I]; filed as grammar [V-doc fr.md, Pronunciation inventory notes].

### `work-and-study-vocab`
- **Form:** l'entreprise, le/la collègue, le chef, le salaire, la réunion, le stage, le CV, l'entretien, embaucher, démissionner, être au chômage, faire des études, la fac, le diplôme, passer / réussir / rater un examen; frequency bands 3–4 [V-doc frequency/fr.md §Lessons and feed].
- **Use:** describing jobs and studies, interviews.
- **Pitfalls:** passer un examen = take it (en, and es pasar / pt-BR passar mean pass, so all three err); stage = internship (en); collège = middle school (en, es colegio = school); licence = bachelor's degree (en).
- **Teach and prove:** picture/definition choose, typed recall, scene target (job interview). Productive use = correct work or study word used in a scene.
- **Sources:** [V-doc FC `work-and-study-vocab`]; collège/licence and es/pt-BR [I].

### `technology-internet-vocab`
- **Form:** le portable, l'ordinateur (l'ordi), la tablette, le mail/courriel, le site, le lien, le fichier, le mot de passe, le compte, l'application (l'appli), télécharger, envoyer, cliquer, se connecter, en ligne, le réseau, la batterie, le chargeur; frequency bands 3–4 [V-doc frequency/fr.md §Lessons and feed].
- **Use:** devices, accounts and online actions; on-screen instructions in the imperative or infinitive.
- **Pitfalls:** portable = phone (en; es portátil = laptop, so es speakers err the other way); courriel vs mail (Québec vs France usage); télécharger covers both download and (with vers) upload in everyday speech, while téléverser is official/Québec (all).
- **Teach and prove:** choose the term for a screen action, typed recall, online-format item. Productive use = correct word in a typed instruction or request.
- **Sources:** [V-doc FC `technology-internet-vocab`]; es portátil and Québec usage [I].

### `false-friends`
- **Form:** actuellement (currently), éventuellement (possibly), sensible (sensitive), librairie (bookshop), rester (stay), assister à (attend), attendre (wait), blesser (injure), location (rental), coin (corner), journée (day), crayon (pencil), envie (desire); picked by contrast, then ordered by rank [V-doc frequency/fr.md §Lessons and feed].
- **Use:** recognition in reading and listening; avoidance in production. The id is keyed by native language (can-do.md §2), so each learner gets the set for their own language [V-doc can-do.md §2].
- **Sets per native language** (labels, [I]): **en:** the list above. **es:** constipado/constipé, largo/large, salir/salir (to dirty), quitar/quitter, contestar/contester, carta/carte, embarazada/embarrassée, molestar/molester, ropa/robe, atender/attendre. **pt-BR:** esquisito/exquis, puxar/pousser, ouvir/ouvrir, atender/attendre, costume/costume, batom/bâton, parentes/parents, largar/larguer. **zh-Hans, hi:** no shared-root set; these learners get the English-loan set only (the en list, flagged where it is a loan through English), because French false friends arise from shared Latin or Romance roots that Mandarin and Hindi do not have [I].
- **Pitfalls:** en speakers on all the above; es and pt-BR have their own set (es/pt-BR exprimir/espremer vs exprimer is fine, but es largo = long vs large = wide; pt-BR esquisito = strange vs exquis = exquisite; es constipado = having a cold vs constipé = constipated); hi and zh-Hans speakers meet these via English.
- **Teach and prove:** choose-the-meaning, typed translation of single words, error spotting. Productive use = the correct French word for a meaning given in the learner's native language, in a typed answer.
- **Sources:** [V-doc FC `false-friends`]; [V-doc contrast] (en, pt-BR, es); es/pt-BR examples [I].

### `leaving-verbs`
- **Form:** partir (intransitive; partir de + place), quitter (transitive: + place or person), sortir (go out; sortir de), laisser (leave something/someone somewhere; also let), s'en aller. Compound tenses: partir, sortir with être; quitter, laisser with avoir; sortir transitive (take out) with avoir.
- **Use:** English "leave" split by transitivity and meaning.
- **Pitfalls:** quitter without object (en); partir with direct object (all); es dejar = laisser / salir = sortir / irse = s'en aller map well (helpful), but es salir de vs dejar confusion with quitter; pt-BR deixar = laisser/quitter ambiguity.
- **Teach and prove:** choose the verb, typed fill-blank in passé composé (auxiliary check), translate. Productive use = correct verb with correct construction and auxiliary typed.
- **Sources:** [V-doc FC `leaving-verbs`]; es/pt-BR mapping [I].

### `bringing-taking-verbs`
- **Form:** apporter / emporter / rapporter (things), amener / emmener / ramener (people, animals; in speech amener is widely used for things too); all transitive with avoir. Prendre = pick up/take hold.
- **Use:** direction (towards the speaker's reference point vs away with you) and object type.
- **Pitfalls:** prendre for every "take" (en); apporter for people (all); es traer/llevar and pt-BR trazer/levar encode direction but not thing/person (partial overlap); zh-Hans 带 covers all.
- **Teach and prove:** choose the verb from a picture of direction and object, typed fill-blank, translate. Productive use = correct verb chosen and conjugated in a typed sentence.
- **Sources:** [V-doc FC `bringing-taking-verbs`]; colloquial amener for things and native-language comparisons [I].

### `liaison-rules`
- **Form:** compulsory (determiner + noun/adjective, pronoun + verb and verb + pronoun in inversion, after monosyllabic adverbs and prepositions, fixed phrases); forbidden (after et, before aspirated h, after a singular noun, after inverted pronoun + following word, before onze/oui); optional (after plural nouns, after auxiliary forms and est, after pas, in careful style).
- **Use:** producing the obligatory links, avoiding the forbidden ones, and recognising optional ones as a register marker.
- **Pitfalls:** over-linking once taught (et + vowel, les héros) (all); no liaison (en, zh-Hans); es [s] instead of [z] (es; pt-BR voices final s before a vowel already) [I]; pt-BR palatalised [tʃ dʒ] for a liaison [t]/[d] before /i/ [I].
- **Teach and prove:** listening (which links occur), choose compulsory/forbidden/optional, Say-it. Practice only (D8).
- **Sources:** [V-doc FC `liaison-rules`]; [V-doc curriculum-map.md §5, M7]; category lists beyond the card [I]; `h-aspire` gap [V-doc fr.md, Judgement calls 4].

### `intonation`
- **Form:** continuation rise at the end of each non-final group, final fall in statements, high-falling wh-questions, rising yes/no questions, falling orders vs gently rising requests, wide-range expressive contours.
- **Use:** signalling structure (list continues, sentence ends) and attitude (request vs order, surprise).
- **Pitfalls:** falling at every group boundary (en); lexical-tone transfer (zh-Hans, [V-doc contrast]); hi speakers' rising-falling patterns; es/pt-BR contours are partly similar but statement-final rises in some varieties are heard as questions.
- **Teach and prove:** listening (statement/question/order), Say-it with contour feedback where available. Practice only (D8).
- **Sources:** [V-doc FC `intonation`]; [V-doc curriculum-map.md §5, M8]; [V-doc contrast] (zh-Hans); variety notes [I].

### `sequencing-a-story`
- **Form:** d'abord, au début, ensuite, puis, après, après + avoir/être + participle (past infinitive, recognition), avant de + infinitive, pendant que, à ce moment-là, tout à coup, finalement, enfin, à la fin.
- **Use:** holding a sequence of past events together, with `imparfait-vs-pc`.
- **Pitfalls:** et puis overuse (all); enfin (finally / well) vs finalement (in the end) (all; es finalmente and pt-BR finalmente correspond to finalement but may be calqued as *finalement for "at last"); avant + infinitive without de (all).
- **Teach and prove:** sequence ordering, typed short narrative from picture cues, scene target (tell what happened). Productive use = a spoken or typed narrative with at least three correct sequencers.
- **Sources:** scope [V-doc map]; connectors overlap [V-doc FC `everyday-connectors`]; forms [I]; no FC card for this id today.

### `expressing-opinion`
- **Form:** je pense que, je crois que, je trouve que (+ indicative), à mon avis, selon moi, pour moi, d'après moi, il me semble que (+ indicative); negated je ne pense pas que / je ne crois pas que (+ subjunctive); je suis pour / contre.
- **Use:** giving and justifying opinions; trouver que for a judgement based on experience.
- **Pitfalls:** subjunctive after affirmative penser (es creo que + indicative matches, helpful; pt-BR acho que matches); indicative after negated penser in writing (all); calques "in my opinion" → *dans mon opinion (en).
- **Teach and prove:** choose the mood, typed opinion with a reason, scene target (discuss a film). Owns the negated opinion frame as a chunk; volition and emotion belong to `subjunctive-after-emotion`, the mood contrast to `subjunctive-vs-indicative` *(judgement)*. Productive use = an opinion frame with correct mood and a reason, typed or spoken.
- **Sources:** scope [V-doc map]; moods after penser [V-doc FC `subjunctive-after-emotion`] and [I]; no FC card for this id today.

### `spoken-vs-written-french`
- **Form:** spoken features: dropped ne, on for nous, intonation questions, dislocation (moi, je…; the topic repeated by a pronoun), ça for cela, reduced forms (y a, t'as, chais pas), familiar vocabulary; written counterparts: full negation, nous, est-ce que or inversion, cela, il y a.
- **Use:** recognising spoken forms in media and choosing written forms in writing tasks.
- **Pitfalls:** writing speech forms (all, once exposed to media); speaking in written register, which sounds stilted (zh-Hans, hi learners who learnt from texts); es/pt-BR learners' own spoken-written gaps are smaller in grammar.
- **Teach and prove:** transform spoken → written, listening (which features), choose register. Productive use = a typed written version that restores the written forms.
- **Sources:** scope and split [V-doc curriculum-map.md §5, M12]; dropped ne [V] §Negation (Colloquial usage); dislocation and reductions [I]; no FC card for this id today.

### `cause-and-consequence`
- **Form:** cause: parce que, car (written), comme (sentence-initial), puisque (known cause), grâce à (positive) / à cause de (negative) + noun, en raison de (formal); consequence: donc, alors, c'est pourquoi, par conséquent, du coup (speech), si bien que.
- **Use:** giving reasons and results beyond basic connectors, with register choices.
- **Pitfalls:** grâce à for negative causes (all); car at the start of a sentence (all); parce que vs à cause de (clause vs noun) (all; en because vs because of maps, es porque vs a causa de maps).
- **Teach and prove:** choose the connector, typed joining from cues, writing task. Productive use = correct cause and consequence connectors in a typed paragraph.
- **Sources:** scope [V-doc map]; [V-doc curriculum-map.md §6, D3]; forms [I]; no FC card today.

### `complaints-and-problems`
- **Form:** il y a un problème avec (frame), marcher / ne pas marcher (of a device), cassé, en panne, se plaindre de, être remboursé, un remboursement, échanger, réparer, passé composé narration of what was ordered or happened, conditional softeners (pourriez-vous).
- **Use:** explaining what is wrong, complaining politely and asking for a remedy (shop, hotel, landlord, service).
- **Pitfalls:** blunt demands (all); en panne for machines vs cassé for broken things (all); se plaindre construction (de) (all).
- **Teach and prove:** scene target (return a faulty item), choose the polite move, typed complaint message. Productive use = a scene or message stating a problem and a polite request for a remedy.
- **Sources:** scope [V-doc map]; [V-doc curriculum-map.md §6, D3]; forms [I]; no FC card today.

### `hopes-plans-ambitions`
- **Form:** espérer + infinitive / que + indicative, aimer and vouloir in the conditional + infinitive, compter + infinitive, avoir l'intention de, rêver de, mon projet (frame: être de + infinitive), futur simple and near future.
- **Use:** talking about wishes, intentions and plans.
- **Pitfalls:** espérer + subjunctive (es, pt-BR); rêver à vs rêver de (all); compter = intend (en).
- **Teach and prove:** typed short text about plans, scene target (interview about the future), choose-the-construction. Productive use = a typed or spoken plan with two different frames used correctly.
- **Sources:** scope [V-doc map]; [V-doc curriculum-map.md §6, D3]; forms [I]; no FC card today.

### `reported-speech-present`
- **Form:** dire que, demander si (s'il/s'ils), demander + où/quand/comment/pourquoi (no est-ce que, no inversion), demander ce que / ce qui (for qu'est-ce que / qu'est-ce qui), répondre que; imperatives reported as dire de + infinitive; persons and possessives shift; tenses do not with a present reporting verb.
- **Use:** relaying a message or question at the moment of speaking.
- **Pitfalls:** dropping que (en); keeping est-ce que or inversion (all); qu'est-ce que in indirect questions (all; es lo que / pt-BR o que help); unchanged pronouns (all).
- **Teach and prove:** transform direct → reported (typed), choose si/ce que/que, mediation scene. Productive use = a typed or spoken reported statement or question with correct frame and pronoun shifts.
- **Sources:** [V-doc FC `reported-speech-present`]; [V-doc curriculum-map.md §6, D3]; dire de and ce que/ce qui [I].

### `housing-vocab`
- **Form:** louer, à louer, le loyer, les charges, la caution, le propriétaire, le locataire, le bail, l'appartement, le studio, la colocation, déménager, emménager, une fuite, le chauffage, en panne; ~3,000+ band.
- **Use:** renting, moving and reporting problems.
- **Pitfalls:** bouger for moving house (en; es mudarse, pt-BR mudar-se, both lead to no calque but to a gap); location = rental (en); propriétaire = owner/landlord (all).
- **Teach and prove:** definition choose, typed recall, scene target (call the landlord). Productive use = correct housing term in a scene or message.
- **Sources:** [V-doc FC `housing-vocab`]; transfer notes [I].

### `everyday-admin-vocab`
- **Form:** ouvrir un compte, retirer de l'argent, un virement, un colis, un timbre, en recommandé, prendre / annuler / décaler un rendez-vous, remplir, signer, en majuscules, une pièce d'identité, un justificatif de domicile, le formulaire; ~3,000+ band.
- **Use:** bank, post office, appointments and simple forms.
- **Pitfalls:** *mon ID for pièce d'identité (en); remplir vs compléter (both fine) (all); décaler for "move" an appointment is everyday, reporter more formal (all).
- **Teach and prove:** definition choose, typed recall, form-filling item, scene target. Productive use = correct admin term in a scene or completed form.
- **Sources:** [V-doc FC `everyday-admin-vocab`]; [V-doc curriculum-map.md §5, M13]; décaler/reporter [I].

### `online-comments-and-replies`
- **Form:** opinion frames (`expressing-opinion`), reactions (trop bien, j'adore, carrément, pas d'accord), clarification requests (vouloir dire, c'est-à-dire), mentions and replies (merci pour ton retour), informal register with tu, typical abbreviations (`informal-messages`).
- **Use:** commenting on posts about experiences and opinions, replying in some detail, asking for clarification in a thread.
- **Pitfalls:** register mismatch (formal on social media or vice versa) (all); calqued English internet idioms (en); over-abbreviation (all).
- **Teach and prove:** online-format item: a post or thread, then a typed reply; choose a fitting reaction. Productive use = a typed reply with an opinion, a reason and a fitting register.
- **Sources:** scope [V-doc map]; [V-doc curriculum-map.md §6, D9 online]; forms [I]; no FC card today.

### `summarising-a-short-text`
- **Form:** le texte parle de, il s'agit de, l'auteur explique / dit que, selon l'article, d'abord / ensuite / enfin, en résumé, bref; reported speech without tense change.
- **Use:** passing on the information of a clear, structured text on a familiar subject.
- **Pitfalls:** copying sentences from the source (all); losing the structure (all); *le texte parle à propos de (en "talks about" calque mixing).
- **Teach and prove:** mediation format (step 0g): source text, typed summary graded for coverage and form. Productive use = a typed summary that covers the main points in the learner's own words.
- **Sources:** scope [V-doc map]; [V-doc curriculum-map.md §6, D9 mediation]; forms [I]; no FC card today.

### `checking-understanding`
- **Form:** vouloir dire (que), si je comprends bien, c'est-à-dire, répéter (with pouvoir in a question), pardon, s'écrire (asking for spelling), être d'accord, c'est clair, d'accord.
- **Use:** repeating back, asking for clarification, confirming that everyone has understood.
- **Pitfalls:** quoi as a blunt "what?" (en: pardon is the polite form); hi and zh-Hans speakers avoiding clarification requests (cultural, [I]); vous vs tu in groups (always vous for a group).
- **Teach and prove:** scene target (meeting or explanation), choose the fitting clarification move. Productive use = a scene with a correct repeat-back or clarification request.
- **Sources:** scope [V-doc map]; [V-doc curriculum-map.md §6, D9 mediation]; pardon vs quoi [V-doc FC `questions`]; forms [I]; no FC card today.

### `informal-go-between`
- **Form:** il dit que, elle demande si, il veut savoir, en gros, il veut dire que, (reported speech without tense change), simplified paraphrase with high-frequency words.
- **Use:** passing on in French the main sense of what someone said, for a person who could not follow it.
- **Pitfalls:** word-for-word relay (all); keeping the original speaker's je (all); losing politeness (tu/vous) when relaying to a third person (all).
- **Teach and prove:** mediation format: a short spoken or written source, then a spoken or typed relay to a named person; graded on main sense and form. Productive use = a relay that conveys the main sense with correct reporting frames.
- **Sources:** scope [V-doc map]; [V-doc curriculum-map.md §6, D9 mediation]; forms [I]; no FC card today.

## B2

### `subjunctive-after-conjunctions`
- **Form:** Present subjunctive (stem from the *ils* form of the present, as in *finissent* → *finisse*; endings -e, -es, -e, -ions, -iez, -ent; irregular *sois*, *aie*, *aille*, *fasse*, *puisse*, *sache*, *veuille*) after the conjunctions *bien que*, *quoique*, *pour que*, *afin que*, *avant que*, *à moins que*, *sans que*, *jusqu'à ce que*, *pourvu que*, *à condition que*, *de peur que*, *de crainte que*, *en attendant que*, *non que*. When the two subjects are the same, most switch to preposition + infinitive (*pour*, *afin de*, *avant de*, *sans*, *à moins de*, *à condition de*, *de peur de*); *bien que* has no infinitive partner.
- **Use:** The conjunction, not the speaker's attitude, selects the mood: purpose, concession, prior time, condition and negative circumstance take the subjunctive. Contrast the indicative conjunctions *parce que*, *pendant que*, *alors que*, *tandis que*, *depuis que*, *puisque*, and *après que*, which takes the indicative in the standard norm although the subjunctive is common in speech and is condemned by normative sources. *Avant que*, *à moins que* and *de peur que* may carry the expletive *ne* in formal writing (C1 `ne-expletif`).
- **Pitfalls:** English speakers use the indicative everywhere and keep a clause where French wants the infinitive (same subject). Spanish and Portuguese speakers transfer well for the *para que*/*antes de que* types (Portuguese *para que*/*antes que*), but carry over Spanish *aunque* + indicative (factual) and Spanish *después de que* + subjunctive, so they produce *bien que* + indicative and *après que* + subjunctive. Mandarin and Hindi speakers have no subjunctive morphology and need the form and the trigger list from scratch. All groups mix up homophonous forms (*soit*/*soient*, *aie*/*ait*).
- **Teach and prove:** Present the conjunctions in two groups (subjunctive, indicative) and the same-subject switch to the infinitive. Items: choose-the-form (mood after a given conjunction), typed fill-blank of the subjunctive form, transform (two clauses joined by a given conjunction; same-subject case into preposition + infinitive), translate from the native language. One productive use = a correctly formed subjunctive after one of the listed conjunctions, or a correct same-subject infinitive, in a typed item or a scene line (pattern match plus LLM check, D7).
- **Sources:** Grevisse & Goosse, *Le Bon Usage*, 16th ed. (De Boeck Supérieur, 2016), the chapters on the subjunctive and on conjunctions of subordination [I]; Riegel, Pellat & Rioul, *Grammaire méthodique du français* (PUF), chapter on circumstantial subordinate clauses [I]; Académie française, *Dire, ne pas dire*, on *après que* [I]; Okiri map row and prerequisites, `docs/curriculum/fr.md` B2 and `docs/curriculum-map.md` §7 B2 [V-doc].

### `subjunctive-past`
- **Form:** Present subjunctive of *avoir* or *être* (*aie*, *aies*, *ait*, *ayons*, *ayez*, *aient*; *sois*, *sois*, *soit*, *soyons*, *soyez*, *soient*) + past participle, with the same auxiliary choice and agreement rules as the passé composé (*être* verbs and pronominal verbs agree as usual).
- **Use:** In any context that requires the subjunctive, it marks an action completed before the time of the main verb or before a reference point (*avant que*… *ait fini* style anteriority, regret or doubt about something already done). The modern standard uses only the present and past subjunctive whatever the tense of the main verb; the imperfect and pluperfect subjunctive are literary (C1 `literary-tenses`).
- **Pitfalls:** All learners use the present subjunctive for an action that is already over. Spanish and Portuguese speakers have a close equivalent (*haya hecho*, *tenha feito*), a positive transfer, but after a past main verb they reach for their imperfect subjunctive, which modern French does not use. English speakers confuse *ait* and *est*. Mandarin and Hindi speakers need to learn that anteriority is marked in the subordinate verb itself.
- **Teach and prove:** Contrast present vs past subjunctive on a timeline. Items: choose-the-form (present or past subjunctive), typed fill-blank of the auxiliary + participle, transform (indicative passé composé into a subjunctive context). One productive use = a correct auxiliary in the subjunctive + correctly agreed participle in a subjunctive context.
- **Sources:** Grevisse & Goosse, *Le Bon Usage* (16th ed.), the subjunctive tenses and *concordance des temps* [I]; Bescherelle, *La conjugaison pour tous* (Hatier), auxiliary tables [I]; Okiri map row `subjunctive-past` and its prerequisite `subjunctive-after-conjunctions`, `docs/curriculum/fr.md` [V-doc].

### `subjunctive-vs-indicative`
- **Form:** Verbs of opinion and belief (*penser*, *croire*, *trouver*, *estimer*, *être sûr*, *il me semble*) take the indicative when affirmative and usually the subjunctive when negative or asked with inversion. Verbs of will, emotion, doubt and necessity take the subjunctive (*vouloir*, *douter*, *il faut*); *espérer* takes the indicative; *il est probable que* takes the indicative while *il est possible que* and *il se peut que* take the subjunctive; *il semble que* usually takes the subjunctive, *il me semble que* the indicative; *le fait que* allows both.
- **Use:** The mood signals how far the speaker vouches for the content: the indicative asserts, the subjunctive suspends the assertion. After negated opinion verbs the indicative remains possible when the speaker wants to present the content as true; the subjunctive is the default.
- **Pitfalls:** Spanish and Portuguese speakers put *espérer* in the subjunctive (Spanish *esperar que* and Portuguese *esperar que* take it), a frequent and persistent error. English speakers have no mood contrast and default to the indicative after negated *penser*. Mandarin and Hindi speakers need the list as a lexical rule. All learners over-apply the subjunctive after *il est probable que*.
- **Teach and prove:** Owns the mood contrast; single-trigger items stay with `subjunctive-after-emotion` (volition, emotion) and `expressing-opinion` (negated opinion chunk) *(judgement)*. Present minimal contrasts in pairs (affirmative vs negative *penser*; *possible* vs *probable*; *il semble* vs *il me semble*; *espérer* vs *souhaiter*). Items: choose-the-form on the pair, typed fill-blank, transform (affirmative to negative). One productive use = the correct mood after a trigger from the contrast list, in a typed item or a scene opinion line.
- **Sources:** Riegel, Pellat & Rioul, *Grammaire méthodique du français*, the mood in completive clauses [I]; Hawkins & Towell, *French Grammar and Usage* (Routledge), the subjunctive chapter [I]; Okiri map row `subjunctive-vs-indicative`, `docs/curriculum/fr.md` [V-doc].

### `conditionnel-passe`
- **Form:** Present conditional of *avoir* or *être* (*aurais*, *aurait*, *aurions*, *auriez*, *auraient*; *serais*, *serait*…) + past participle; agreement as in the passé composé. *Aurais* and *aurait* sound the same, and *aurai* (future) and *aurais* (conditional) are merged by many speakers, so the difference lives in the spelling.
- **Use:** The unreal consequence in the past (with B2 `si-clauses-past`); regret and reproach with *devoir*, *pouvoir*, *aimer*, *vouloir* (*aurais dû*, *aurais pu*, *aurais aimé*); unconfirmed past information in the press (B2 `conditional-of-report`); and the future perfect seen from the past in reported speech.
- **Pitfalls:** Spanish speakers can use the pluperfect subjunctive in the result clause (*hubiera*) and carry a pluperfect into French (\*j'avais dû for "I should have"); Portuguese speakers transfer *teria* well. English speakers translate "should have" with \*je devrais avoir + participle. Mandarin and Hindi speakers mark counterfactuality with words, not tense, and need the form drilled. All learners write *aurai* for *aurais*.
- **Teach and prove:** Start with *aurais dû*/*aurais pu* chunks for regret and reproach, then the full paradigm. Items: typed fill-blank, transform (present conditional to past), translate "should have / could have / would have", Say-it for the chunks. One productive use = a correctly formed past conditional (auxiliary + agreed participle) in its meaning context.
- **Sources:** Grevisse & Goosse, *Le Bon Usage*, the conditional [I]; Bescherelle, *La conjugaison pour tous* [I]; Okiri map row `conditionnel-passe`, prerequisites `conditionnel-present` and `plus-que-parfait`, `docs/curriculum/fr.md` [V-doc].

### `si-clauses-past`
- **Form:** *Si* + plus-que-parfait, then past conditional (unreal past). Mixed patterns: *si* + plus-que-parfait, then present conditional (past condition, present result); *si* + imparfait, then past conditional (permanent condition, past result). Never the conditional or the future directly after *si* meaning "if". Literary alternative: pluperfect subjunctive in one or both clauses (*eût* + participle), recognition only (C2 `literary-concession-and-hypothesis`).
- **Use:** Counterfactuals about the past: regret, blame, alternative histories. The mixed patterns are frequent in speech and must be recognised and produced.
- **Pitfalls:** \**si* + conditional (conditional after *si*) is the classic error of all learners and also of native speakers in familiar speech, but it is not accepted by the grader. Spanish and Portuguese speakers look for a subjunctive after *si* (Spanish *si hubiera*, Portuguese *se tivesse*). English speakers are helped by "if I had known", but drop the plus-que-parfait auxiliary agreement. Mandarin and Hindi speakers need the tense pairing itself. Confusion with *si* meaning "whether", which does take the conditional, needs one explicit contrast.
- **Teach and prove:** A tense-pair table (three patterns), then contrast with present unreal (B1 `si-clauses-imperfect`). Items: choose-the-form for each clause, typed fill-blank, transform (present unreal → past unreal), translate. One productive use = a two-clause counterfactual with the correct tense in each clause.
- **Sources:** Riegel, Pellat & Rioul, *Grammaire méthodique du français*, hypothetical subordinates [I]; Hawkins & Towell, *French Grammar and Usage*, conditional sentences [I]; Okiri map row `si-clauses-past`, `docs/curriculum/fr.md` [V-doc].

### `reported-speech`
- **Form:** With a past reporting verb, tenses shift: présent → imparfait; passé composé → plus-que-parfait; futur → conditionnel présent; futur antérieur → conditionnel passé; imparfait, plus-que-parfait, conditionnel and subjunctive stay. Time and place words shift: *aujourd'hui* → *ce jour-là*, *hier* → *la veille*, *demain* → *le lendemain*, *la semaine prochaine* → *la semaine suivante*, *ici* → *là*. Persons and possessives shift. *Que* is obligatory and repeated before each reported clause. Reporting verbs beyond *dire*: *affirmer*, *expliquer*, *ajouter*, *annoncer*, *reconnaître*, *admettre*, *prétendre*, *nier* (the last takes the subjunctive or *ne*… in formal use).
- **Use:** Relaying news, conversations and texts (feeds B2 mediation). The shift is optional when the content is still true at the time of reporting.
- **Pitfalls:** English speakers drop *que* (English drops "that"). Mandarin and Hindi speakers do not shift tense (Hindi keeps the original wording after *ki*, Mandarin has no tense) and leave the present. Spanish and Portuguese speakers shift the same way and transfer well, but forget the time-word shifts. *Prétendre* is a false friend for English speakers (it means "claim", with doubt).
- **Teach and prove:** A shift table plus a time-word table, then reporting-verb choice. Items: transform (direct to reported), choose-the-form (tense after a past reporting verb), typed fill-blank of the time word, scene target (report what another character said). One productive use = a reported clause with *que*, the correct backshifted tense and correct pronoun or time word.
- **Sources:** Riegel, Pellat & Rioul, *Grammaire méthodique du français*, reported discourse [I]; Grevisse & Goosse, *Le Bon Usage*, *concordance des temps* [I]; Okiri map row `reported-speech` (can-do `cando.b2.mediation`), `docs/curriculum/fr.md` [V-doc].

### `reported-questions`
- **Form:** Yes/no questions → *si* (elided to *s'* only before *il*, *ils*). *Qu'est-ce que* and *que*/*quoi* → *ce que*; *qu'est-ce qui* → *ce qui*; other question words keep their form (*où*, *quand*, *comment*, *pourquoi*, *qui*, *combien*, *lequel*). Statement word order, no inversion and no *est-ce que*. Orders and requests → *dire*/*demander*/*ordonner*/*conseiller*/*interdire* + *de* + infinitive (pronoun object of the reporting verb is indirect: *lui*, *leur*), or *que* + subjunctive. Tense shift as in `reported-speech`.
- **Use:** Relaying questions, requests and instructions in conversation, email and mediation.
- **Pitfalls:** All learners keep inversion or *est-ce que* in the reported question. Spanish and Portuguese speakers keep *que* (Spanish *qué*, Portuguese *o que*) instead of *ce que*. English speakers use a direct object pronoun with *demander* (direct *le*/*la* for indirect *lui* after *demander*). Mandarin speakers look for a question particle equivalent; Hindi speakers keep the original question form after *ki*. Writing \*si il instead of *s'il* is common.
- **Teach and prove:** A conversion table by question type, then orders with *de* + infinitive. Items: transform (direct question or command to reported), choose-the-form (*ce que*/*ce qui*/*si*), typed fill-blank. One productive use = a reported question or order with the correct introducer, statement word order and (for orders) *de* + infinitive.
- **Sources:** Grevisse & Goosse, *Le Bon Usage*, indirect interrogation [I]; Hawkins & Towell, *French Grammar and Usage*, indirect questions [I]; Okiri map row `reported-questions`, `docs/curriculum/fr.md` [V-doc].

### `passive-voice`
- **Form:** *Être* in any tense + past participle agreeing in gender and number with the subject. The agent is introduced by *par*; *de* is used with verbs of state, feeling and description (*aimé de*, *connu de*, *respecté de*, *entouré de*, *couvert de*). Only verbs with a direct object passivise: an indirect object (*à* + noun) cannot become the subject.
- **Use:** Puts the patient first and the agent last or out; frequent in the press, administrative and scientific writing, less frequent in speech, where `passive-alternatives` are preferred. *A été* + participle reports an event; *était* + participle often describes a resulting state.
- **Pitfalls:** English speakers passivise indirect objects ("I was told" rendered as a passive of *dire*); French uses *on* instead. All learners forget agreement and pick the wrong tense of *être* (event vs state). Spanish speakers overuse the *se* construction or *ser*/*estar* logic; Portuguese speakers transfer *foi feito* well. Mandarin *bèi* passives carry an adverse meaning, so Mandarin speakers under-use the neutral French passive; Hindi speakers transfer the *jānā* passive loosely.
- **Teach and prove:** Active-to-passive transformation first, then *par* vs *de*, then the ban on indirect-object passives with the *on* alternative. Items: transform, choose-the-form (*par*/*de*, tense of *être*), typed fill-blank with agreement. One productive use = a correctly agreed passive with the right auxiliary tense (and *par*/*de* if an agent is present).
- **Sources:** Riegel, Pellat & Rioul, *Grammaire méthodique du français*, the passive [I]; Grevisse & Goosse, *Le Bon Usage*, the agent complement with *par* and *de* [I]; Okiri map row `passive-voice`, `docs/curriculum/fr.md` [V-doc].

### `passive-alternatives`
- **Form:** *On* + active verb (the default in speech); pronominal passive *se* + verb with an inanimate subject (*se vendre*, *se dire*, *se faire*, *se boire*), mostly generic or habitual; *se faire* + infinitive (something done to the subject, often adverse or arranged); *se voir* + infinitive (formal); *se laisser* + infinitive.
- **Use:** French prefers these where English uses a passive: *on* when the agent is people in general or unknown; the pronominal passive for norms (what is said, done, sold); *se faire* + infinitive for something that happens to a person.
- **Pitfalls:** English speakers overuse *être* + participle and passivise indirect objects. Spanish speakers transfer *se vende* well but over-extend the *se* construction to one-off events where French needs *on* or the passive; Portuguese speakers likewise with *vende-se*. Mandarin and Hindi speakers tend to use *on* well once taught but miss the pronominal passive. All learners confuse *se faire* + infinitive with a reflexive.
- **Teach and prove:** Present each alternative with the English passive it replaces. Items: transform (passive or English-style sentence → *on* / *se* / *se faire*), choose-the-form, translate. One productive use = one correct *on*, pronominal passive or *se faire* + infinitive used where a passive would be expected.
- **Sources:** Riegel, Pellat & Rioul, *Grammaire méthodique du français*, the passive and pronominal passive [I]; Hawkins & Towell, *French Grammar and Usage*, alternatives to the passive [I]; Okiri map row `passive-alternatives`, prerequisites `passive-voice`, `on-pronoun`, `pronominal-verbs-uses`, `docs/curriculum/fr.md` [V-doc].

### `causative-faire`
- **Form:** *Faire* + infinitive as one verbal unit. Object pronouns go before *faire* (not before the infinitive). If the infinitive has its own direct object, the person made to act becomes indirect (*lui*, *leur*, or *à*/*par* + noun). Reflexive *se faire* + infinitive for something done to oneself. *Faire faire* is correct. The participle *fait* before an infinitive never agrees.
- **Use:** Having something done by someone else, making someone do something, and the frequent services frame (haircut, repairs).
- **Pitfalls:** English speakers calque "have something done" (*avoir* + object + participle for *faire* + infinitive) and put pronouns before the infinitive. Spanish and Portuguese speakers know *hacer*/*fazer* + infinitive, a positive transfer, but Portuguese speakers may use *mandar* + infinitive, which French does not. Hindi has morphological causatives (*karvānā*), so the idea is familiar but the syntax is not; Mandarin speakers transfer *ràng*/*jiào* to *laisser* or *faire* loosely. All learners make *fait* agree.
- **Teach and prove:** Pronoun placement and the *lui*/*le* switch are the core. Items: transform (someone does X → I have X done), typed fill-blank of the pronoun, choose-the-form, scene target (asking for a service). One productive use = a *faire* + infinitive structure with correct pronoun placement.
- **Sources:** Grevisse & Goosse, *Le Bon Usage*, the causative auxiliary *faire* [I]; Hawkins & Towell, *French Grammar and Usage* [I]; *Rectifications de l'orthographe*, Journal officiel, 6 December 1990 (invariable *fait* before infinitive, the traditional rule; *laissé* aligned) [I]; Okiri map row `causative-faire`, `docs/curriculum/fr.md` [V-doc].

### `relative-lequel`
- **Form:** *Lequel*, *laquelle*, *lesquels*, *lesquelles*, agreeing with the antecedent; with *à*: *auquel*, *auxquels*, *auxquelles* (but *à laquelle*); with *de*: *duquel*, *desquels*, *desquelles* (but *de laquelle*). After a preposition, persons usually take *qui* (*avec qui*, *pour qui*); *parmi* requires *lesquels*/*lesquelles*. After a neutral antecedent (*ce*, *rien*, *quelque chose*) the form is *quoi* (*ce à quoi*, *ce sur quoi*). After compound prepositions with *de* (*à côté de*, *au bord de*, *près de*), *dont* is impossible and *duquel* is required.
- **Use:** Relative clauses whose pronoun is governed by a preposition; essential in writing and in any precise explanation.
- **Pitfalls:** English speakers strand the preposition at the end or drop the relative pronoun entirely; both are impossible in French. Spanish (*el cual*, *el que*) and Portuguese (*o qual*) speakers have the system and transfer well, but forget the *au*-/*du*- contractions. Mandarin speakers place the relative clause before the noun with *de* and need the whole structure; Hindi speakers use a relative-correlative (*jo*… *vo*) pattern. All learners use *dont* after *à côté de*.
- **Teach and prove:** Preposition + *lequel* table with contractions, then *qui* for persons, then *quoi*, then the *dont* vs *duquel* contrast. Items: choose-the-form, typed fill-blank, transform (join two clauses). One productive use = a correctly agreed and contracted preposition + relative pronoun.
- **Sources:** Riegel, Pellat & Rioul, *Grammaire méthodique du français*, relative pronouns [I]; Grevisse & Goosse, *Le Bon Usage*, *lequel* and *dont* [I]; Okiri map row `relative-lequel`, `docs/curriculum/fr.md` [V-doc].

### `futur-anterieur`
- **Form:** Future of *avoir* or *être* (*aurai*, *auras*, *aura*, *aurons*, *aurez*, *auront*; *serai*…) + past participle, agreement as in the passé composé.
- **Use:** An action completed before another future point; after *quand*, *lorsque*, *dès que*, *aussitôt que*, *une fois que*, *après que* with future reference (French uses future tenses where English uses the present or present perfect, see B1 `future-after-quand`); a conjecture about the past (the *aura* + participle of probability).
- **Pitfalls:** English speakers put the passé composé or present after *quand* (calquing "when I have finished"). Spanish speakers use the subjunctive after *cuando* (*cuando haya terminado*) and produce a subjunctive; Portuguese speakers use the future subjunctive (*quando tiver terminado*) and look for one. Mandarin and Hindi speakers need anteriority marked on the verb. The conjecture use is misread by all as a plain future. Spelling *aurai*/*aurais* confusion (often homophones).
- **Teach and prove:** A two-event timeline after *quand*, then the conjecture use as recognition. Items: choose-the-form (futur simple vs futur antérieur), typed fill-blank, transform, translate. One productive use = a correctly formed futur antérieur after a time conjunction with future reference.
- **Sources:** Grevisse & Goosse, *Le Bon Usage*, the future perfect [I]; Hawkins & Towell, *French Grammar and Usage* [I]; Okiri map row `futur-anterieur` and the domain `g-future-anteriority`, `docs/curriculum/fr.md` and `docs/languages/STANDARD.md` §3.3 [V-doc].

### `participle-agreement-pronominal`
- **Form:** Pronominal verbs take *être*, but the participle agrees as with *avoir*: with a preceding direct object. If *se* is the direct object, it agrees (*lavée*); if *se* is indirect, it does not (*lavé* + body-part object; *parlé*, *téléphoné*, *souri*, *plu*, *succédé*, *ri*, *nui*, *menti* stay invariable). Essentially pronominal verbs (*s'évanouir*, *se souvenir*, *s'enfuir*, *s'absenter*) agree with the subject. *Se rendre compte* stays *rendu compte*.
- **Use:** Written accuracy in narration and email; only a few participles make agreement audible (*faite*, *mise*, *prise*, *écrite*, *dite*, *ouverte*).
- **Pitfalls:** All learners make every participle agree with the subject because of *être*; native writers make the same errors, which matter in formal writing. English, Mandarin and Hindi speakers have no participle agreement at all; Spanish and Portuguese speakers have reflexive verbs with *haber*/*ter* and no agreement, so the *être* + agreement link is new.
- **Teach and prove:** One test question: "what does *se* stand for: direct or indirect?" Items: choose-the-form (agreed or not), typed fill-blank with gender and number, error-spotting in short written text. Say-it only with audible participles. One productive use = a correctly agreed (or correctly unagreed) participle of a pronominal verb in a written item.
- **Sources:** Grevisse & Goosse, *Le Bon Usage*, agreement of the past participle of pronominal verbs [I]; Riegel, Pellat & Rioul, *Grammaire méthodique du français* [I]; Okiri map row `participle-agreement-pronominal`, `docs/curriculum/fr.md` [V-doc].

### `infinitive-clauses`
- **Form:** *Avant de* + present infinitive; *après* + past infinitive (*avoir*/*être* + participle; pronominal *s'être* + participle, agreeing); *sans*, *pour*, *au lieu de*, *au moment de*, *afin de* + infinitive. Negation of an infinitive: *ne pas* both before it (*ne pas oublier*). Subject of the infinitive = subject of the main verb.
- **Use:** Compact time, purpose and manner relations where English uses "-ing" or "to"; feeds the same-subject rule in `subjunctive-after-conjunctions`.
- **Pitfalls:** English speakers use the present participle (\*avant mangeant, \*sans parlant). Spanish and Portuguese speakers use the simple infinitive after "after" (*después de comer*, *depois de comer*) and produce \*après manger. All learners split *ne*… *pas* around the infinitive. Mandarin and Hindi speakers need the subject identity rule; Hindi conjunctive participle *-kar* maps to *après avoir* in meaning, a useful bridge.
- **Teach and prove:** Present the prepositions as a set with their tense of infinitive. Items: transform (two sentences → one with *avant de*/*après avoir*), typed fill-blank, translate from English "-ing". One productive use = a correct preposition + infinitive, with the past infinitive after *après*.
- **Sources:** Riegel, Pellat & Rioul, *Grammaire méthodique du français*, infinitive phrases [I]; Hawkins & Towell, *French Grammar and Usage* [I]; Okiri map row `infinitive-clauses`, `docs/curriculum/fr.md` [V-doc].

### `adjective-position-meaning`
- **Form:** Adjectives whose meaning depends on position: *ancien* (former / old), *grand* with persons (great / tall), *cher* (dear / expensive), *propre* (own / clean), *seul* (only / alone), *pauvre* (pitiable / poor), *même* (same / very), *dernier* and *prochain* (last or next in a series / previous or coming, with time nouns), *certain* (some / sure), *brave* (decent / brave), *curieux*, *différents* (various / different), *sale* (nasty / dirty), *simple* (mere / simple), *vrai* (real / true). Before the noun = figurative or subjective; after = literal or objective.
- **Use:** Precise description in writing and speech; frequent in the press and literature. Note *nouveau* vs *neuf* as a separate lexical pair.
- **Pitfalls:** English speakers place all adjectives before the noun and do not expect a meaning change. Spanish and Portuguese speakers know similar alternations (*gran hombre*/*hombre grande*, *pobre*, *viejo amigo*; *grande homem*, *pobre*), a positive transfer, but the sets do not match one to one (Spanish *antiguo* behaves like *ancien*, Portuguese *antigo* too, but *propio*/*próprio* does not split the same way). Mandarin and Hindi speakers place modifiers before the noun and need the rule explicitly.
- **Teach and prove:** Pairs with a meaning prompt. Items: choose-the-form (position given the meaning), choose-the-meaning (position given), translate. One productive use = the adjective placed correctly for the intended meaning in a typed item.
- **Sources:** Grevisse & Goosse, *Le Bon Usage*, the place of the epithet adjective [I]; Riegel, Pellat & Rioul, *Grammaire méthodique du français* [I]; Okiri map row `adjective-position-meaning`, `docs/curriculum/fr.md` [V-doc].

### `indefinite-pronouns`
- **Form:** *Tout* as determiner (*tout*, *toute*, *tous* /tu/, *toutes*), pronoun (*tout*, *tous* /tus/, *toutes*) and adverb (*tout* invariable, but *toute*/*toutes* before a feminine adjective beginning with a consonant or aspirate h); *chacun*/*chacune* (pronoun) vs *chaque* (determiner); *quelqu'un*, *quelque chose*, *quelques-uns*/*quelques-unes*, *certains*, *plusieurs*, *aucun*/*aucune* (with *ne*), *nul* (formal); *n'importe qui*/*quoi*/*où*/*quand*/*comment*/*lequel*, *n'importe quel*; *quelconque* (after the noun); *autre*, *l'un*… *l'autre*, *tel*. *Quelque chose*, *rien*, *quelqu'un*, *personne* + *de* + masculine adjective.
- **Use:** Generalising, distributing and indefinite reference in argument and conversation.
- **Pitfalls:** All learners use *chaque* as a pronoun and pronounce pronoun *tous* without /s/. English speakers translate "anything" one way where French distinguishes *n'importe quoi*, *quoi que ce soit* and *rien* (in negation). Spanish *cualquier* and Portuguese *qualquer* cover both *n'importe quel* and *quelconque*. Mandarin and Hindi speakers find the *de* + adjective rule new. All learners forget adverbial *tout* agreement before a feminine consonant.
- **Teach and prove:** *Tout* in its three roles with pronunciation, then the pronoun/determiner pairs, then *n'importe*. Items: choose-the-form, typed fill-blank, Say-it for /tu/ vs /tus/. One productive use = a correctly chosen and agreed indefinite in context.
- **Sources:** Grevisse & Goosse, *Le Bon Usage*, indefinite pronouns and determiners and the agreement of *tout* [I]; Riegel, Pellat & Rioul, *Grammaire méthodique du français* [I]; Okiri map row `indefinite-pronouns`, `docs/curriculum/fr.md` [V-doc].

### `prepositions-nuance`
- **Form:** *En* + duration needed to complete vs *dans* + delay before something starts; *pendant* (duration) vs *pour* (planned duration, after *partir*, *venir*, *aller*); *par* (cause, means, distribution: *par jour*) vs *pour* (purpose, beneficiary); verb-governed prepositions: *commencer à*/*par*, *finir de*/*par*, *penser à* (think about) vs *penser de* (opinion), *parler à*/*de*, *jouer à* (game, sport) vs *jouer de* (instrument), *manquer à*/*de*, *tenir à*/*de*, *croire à*/*en*, *dépendre de*, *s'intéresser à*; transport *en* (inside: *voiture*, *train*) vs *à* (on: *vélo*, *pied*).
- **Use:** Precision in time expressions and in verb complementation; errors here are highly visible.
- **Pitfalls:** Spanish (*en dos horas*) and Portuguese (*em duas horas*) cover both "within" and "in (from now)" with one preposition, so speakers use *en* for delay; Spanish *por*/*para* map imperfectly to *par*/*pour*. English speakers say \*dans deux heures for "within two hours" and calque phrasal verbs. Hindi postpositions and Mandarin coverbs do not map to French prepositions, so verb + preposition pairs must be learnt as units.
- **Teach and prove:** Teach verb + preposition as one lexical item; time pairs on a timeline. Items: choose-the-form, typed fill-blank, translate. One productive use = the correct preposition after a listed verb or in a time expression.
- **Sources:** Riegel, Pellat & Rioul, *Grammaire méthodique du français*, prepositions [I]; Hawkins & Towell, *French Grammar and Usage*, verb constructions [I]; Okiri map row `prepositions-nuance`, `docs/curriculum/fr.md` [V-doc].

### `stylistic-inversion`
- **Form:** Subject-verb inversion after sentence-initial *peut-être*, *sans doute*, *à peine*, *aussi* (meaning "so, therefore"), *ainsi*, *du moins*, *encore* (meaning "even then"). Pronoun subject: simple inversion with hyphen, *-t-* inserted between a vowel-final verb and *il*/*elle*/*on*. Noun subject: complex inversion (noun, then verb + pronoun). Also inversion in dialogue tags (*dit-il*, *répondit-elle*) and noun-subject inversion after a relative or comparative. Spoken alternative: *peut-être que* + normal order.
- **Use:** A marker of careful written French and formal speech; recognition at B2 is essential for reading the press and literature, production in writing.
- **Pitfalls:** All learners read sentence-initial *aussi* as "also". English speakers know a little of this ("hardly had") but forget the *-t-*. Spanish and Portuguese speakers invert a noun subject directly after the verb (their languages allow verb-subject order) instead of using complex inversion. Mandarin and Hindi speakers, with fixed orders, omit inversion entirely in writing.
- **Teach and prove:** Trigger list, then simple vs complex inversion, then the spoken *que* alternative. Items: transform (normal order → inverted after a trigger), choose-the-form, error-spotting. One productive use = a correct inversion (with *-t-* where needed) after a listed adverb in a written item.
- **Sources:** Grevisse & Goosse, *Le Bon Usage*, the place of the subject (inversion) [I]; Riegel, Pellat & Rioul, *Grammaire méthodique du français* [I]; Okiri map row `stylistic-inversion` and judgement call 6, `docs/curriculum/fr.md` [V-doc].

### `news-and-media-vocab`
- **Form:** The press and broadcast field: *presse*, *quotidien*, *hebdomadaire*, *rédaction*, *journaliste*, *reportage*, *enquête*, *titre*, *la une*, *article*, *éditorial*, *rubrique*, *dépêche*, *chaîne*, *JT* (*journal télévisé*), *source*, *témoin*, *communiqué*, *déclaration*, verbs *déclarer*, *annoncer*, *affirmer*, *démentir*, *confirmer*, *révéler*, and *selon*, *d'après*. Mostly the B2-owned band 3,001–5,000, with some items from earlier bands.
- **Use:** Following an article or a bulletin: what happened, to whom, who says so, with what certainty (links to `conditional-of-report`).
- **Pitfalls:** False friends for English speakers: *actuellement* (currently), *les actualités* (the news), *éventuel* (possible), *journal* (newspaper and news broadcast). Spanish (*actual*, *eventual*) and Portuguese (*atual*, *eventual*) speakers get these right by transfer. Gender traps: *la une*, *le média*, *la presse*, *le reportage*. Mandarin and Hindi speakers need the acronyms (*JT*, *AFP*) explained.
- **Teach and prove:** Teach through headline and bulletin input; group by role (who, what, how sure). Items: choose-the-word, typed fill-blank, translate, listening match from news clips. One productive use = a field word used correctly (form, gender, meaning) in a typed item or a scene summary.
- **Sources:** Okiri vocabulary targets and band ownership, `docs/vocabulary-frequency-plan.md` §3.7 and `docs/curriculum-map.md` §7 B2 [V-doc]; Lexique 4 frequencies as described in `docs/curriculum-map.md` §9 [V-doc]; false-friend list [I].

### `society-politics-vocab`
- **Form:** *Élection*, *scrutin*, *vote*, *suffrage*, *candidat*, *député*, *sénateur*, *Assemblée nationale*, *Sénat*, *gouvernement*, *Premier ministre*, *président*, *ministère*, *loi*, *projet de loi*, *réforme*, *manifestation*, *grève*, *syndicat*, *droit*, *citoyen*, *laïcité*, *mairie*, *région*, *département*, *gauche*, *droite*, *sondage*. Band 3,001–5,000 mostly, institutions as fixed names.
- **Use:** Understanding French media coverage of public life and arguing about social questions. Content stays descriptive and non-partisan.
- **Pitfalls:** English speakers: *politique* covers both "policy" and "politics"; *manifestation* means "demonstration"; *grève* has no cognate. Spanish and Portuguese speakers transfer *manifestación*/*manifestação* correctly but mis-gender some nouns. Mandarin and Hindi speakers need the French institutions explained (*préfet*, *département*). *Laïcité* is not a neutral equivalent of "secularism" (see C2 `cross-cultural-mediation`).
- **Teach and prove:** Thematic sets with institutional diagrams. Items: choose-the-word, typed fill-blank, match definition, listening from news clips. One productive use = a field word used correctly in a typed item or scene line.
- **Sources:** Okiri vocabulary plan and band ownership, `docs/vocabulary-frequency-plan.md` §3.7 [V-doc]; `docs/curriculum-map.md` §7 B2 vocabulary domains [V-doc]; institution names and false friends [I].

### `business-and-economy-vocab`
- **Form:** *Entreprise*, *société* (company), *PME*, *salarié*, *employeur*, *chiffre d'affaires*, *bénéfice*, *perte*, *croissance*, *chômage*, *inflation*, *marché*, *contrat*, *CDI*, *CDD*, *embauche*, *licenciement*, *démission*, *salaire*, *impôt*, *taxe*, *budget*, *actionnaire*, *Bourse*, *investissement*, *facture*, *devis*. Band 3,001–5,000, plus acronyms.
- **Use:** Talking about work and the economy at a professional level; reading economic news.
- **Pitfalls:** English speakers: *licenciement* (dismissal, not licence), *location* (rental), *librairie* (bookshop), *société* (company as well as society), *assister à* (attend). Spanish speakers confuse *despido*-type words little but transfer *sociedad*; Portuguese speakers likewise. Mandarin and Hindi speakers need the French contract system (*CDI*, *CDD*) explained. Gender: *le chômage*, *la Bourse*, *le bénéfice*.
- **Teach and prove:** Sets around a company, a job contract, a budget. Items: choose-the-word, typed fill-blank, translate. One productive use = a field word used correctly in a typed item or a professional scene.
- **Sources:** `docs/vocabulary-frequency-plan.md` §3.7 and `docs/curriculum-map.md` §7 B2 [V-doc]; French contract acronyms [I].

### `science-environment-vocab`
- **Form:** *Réchauffement climatique*, *changement climatique*, *émissions*, *gaz à effet de serre*, *énergie renouvelable*, *nucléaire*, *pollution*, *déchets*, *recyclage*, *biodiversité*, *espèce*, *sécheresse*, *inondation*, *santé*, *maladie*, *vaccin*, *épidémie*, *recherche*, *chercheur*, *étude*, *expérience*, *données*. Band 3,001–5,000 with many cognates.
- **Use:** Climate, energy, health and research as the press presents them.
- **Pitfalls:** *Expérience* means both experience and experiment, a trap for English speakers; *données* is plural. Spanish and Portuguese speakers rely on cognates well but mis-gender (*le climat*, *l'énergie* feminine, *le problème* masculine despite -e). Mandarin and Hindi speakers have no cognate support and need compound terms taught as units.
- **Teach and prove:** Through short press-style inputs. Items: choose-the-word, typed fill-blank, translate. One productive use = a field word used correctly in a typed item or scene line.
- **Sources:** `docs/vocabulary-frequency-plan.md` §3.7 and `docs/curriculum-map.md` §7 B2 [V-doc]; cognate and gender notes [I].

### `arts-culture-vocab`
- **Form:** *Roman*, *romancier*, *auteur*, *œuvre*, *chef-d'œuvre*, *exposition*, *musée*, *tableau*, *peintre*, *réalisateur*, *metteur en scène*, *acteur*, *comédien*, *pièce*, *scène*, *critique*, *sortie*, *bande dessinée*, plus evaluative adjectives *émouvant*, *bouleversant*, *ennuyeux*, *réussi*, *raté*, *décevant*. Band 3,001–5,000.
- **Use:** Saying what one thought of a book, film or exhibition; reading reviews.
- **Pitfalls:** English speakers: *comédien* is any actor; *réalisateur* (film director), not *directeur*; *roman* is a novel. Spanish speakers: *novela*/*romance* mismatch; Portuguese *romance* means novel too (positive for pt-BR). *Critique* is both the review (f) and the critic (m). Mandarin and Hindi speakers need the gender of each noun.
- **Teach and prove:** Through reviews and clips. Items: choose-the-word, typed fill-blank, scene target (give an opinion on a film). One productive use = a field word or evaluative adjective used correctly in an opinion.
- **Sources:** `docs/vocabulary-frequency-plan.md` §3.7 and `docs/curriculum-map.md` §7 B2 [V-doc]; false friends [I].

### `word-building`
- **Form:** Suffixes with their gender: *-tion*/*-sion* (f), *-ment* nouns (m), *-age* (m, except *page*, *plage*, *image*, *cage*, *rage*, *nage*), *-eur* agent (m; feminine *-euse*, *-trice* from *-teur*), *-eur* abstract (f, except *bonheur*, *malheur*, *honneur*), *-ité*/*-té* (f), *-isme* (m), *-iste*, *-ure* (f), *-ance*/*-ence* (f), *-able*/*-ible*. Prefixes *re-*/*ré-*/*r-*, *dé-*/*dés-*, *in-*/*im-*/*il-*/*ir-*, *mé-*/*més-*, *pré-*, *sur-*, *sous-*, *contre-*, *anti-*.
- **Use:** Working out unknown words in reading and inferring gender from the ending; the gateway to `nominalisation`.
- **Pitfalls:** English speakers over-trust transparency (\*développation). Spanish (*-ción*, *-dad*) and Portuguese (*-ção*, *-dade*) speakers map suffixes well, a positive transfer, but import their gender (*le problème*, not feminine). Mandarin and Hindi speakers have no cognate base and benefit most from explicit suffix-gender rules.
- **Teach and prove:** Suffix families with gender. Items: choose-the-gender, typed fill-blank (derive the noun or adjective), match meaning. One productive use = a correctly derived word with the correct gender.
- **Sources:** Riegel, Pellat & Rioul, *Grammaire méthodique du français*, word formation [I]; Grevisse & Goosse, *Le Bon Usage*, derivation and gender of nouns [I]; Okiri map row `word-building`, `docs/curriculum/fr.md` [V-doc].

### `spoken-reductions`
- **Form:** Recognition of reduced forms: schwa deletion with assimilation (*je suis* → [ʃɥi], *je sais* → [ʃɛ]); *tu* → *t'* before a vowel; *il*/*ils* → [i] before a consonant; *il y a* → [ja]; *ne* dropped; final cluster simplification (*quatre* → [kat], *peut-être* → [ptɛt]); *parce que* → [pask]; *voilà* → [vla].
- **Use:** Understanding normal-speed speech in the feed; producing the common reductions only in familiar register.
- **Pitfalls:** All learners fail to parse reduced forms they know in writing. Spanish and Hindi speakers find the resulting consonant clusters hard to hear and say; Mandarin speakers, with few syllable-final consonants, insert vowels. English speakers over-produce reductions in formal speech once learnt. Pronunciation does not count for level-up until phoneme scoring exists (D8).
- **Teach and prove:** Full form → reduced form listening pairs. Items: listening dictation (type the full form), choose the full form from audio, Say-it (practice). One proving use = correctly transcribing the full form of a reduced chunk heard in audio; production is practice only (D8).
- **Sources:** Fagyal, Kibbee & Jenkins, *French: A Linguistic Introduction* (CUP, 2006), schwa and connected speech [I]; Okiri owner decision D8, `docs/curriculum-map.md` §4 [V-doc]; Okiri map row `spoken-reductions`, `docs/curriculum/fr.md` [V-doc].

### `linking-and-enchainement`
- **Form:** *Enchaînement consonantique*: a pronounced final consonant becomes the onset of the next vowel-initial syllable (*une* + vowel). *Enchaînement vocalique*: vowel to vowel with no glottal stop. Resyllabification gives open syllables across word boundaries, with stress on the last full syllable of the rhythm group. Distinct from liaison, which adds a latent consonant (A2/B1 `liaison-rules`).
- **Use:** Hearing word boundaries in a stream; sounding fluent.
- **Pitfalls:** English speakers insert a glottal stop before vowel-initial words; Mandarin speakers separate syllables sharply and also insert glottal onsets; Hindi speakers may do the same. Spanish and Portuguese speakers resyllabify across words in their own languages, a positive transfer.
- **Teach and prove:** Listening to segment phrases, then imitation. Items: listening (count words, segment the phrase), Say-it practice. Proving use = correct segmentation in a listening item; production is practice only under D8.
- **Sources:** Fagyal, Kibbee & Jenkins, *French: A Linguistic Introduction*, syllabification and enchaînement [I]; Okiri D8, `docs/curriculum-map.md` §4 [V-doc]; Okiri map row `linking-and-enchainement`, `docs/curriculum/fr.md` [V-doc].

### `verb-noun-collocations`
- **Form:** Fixed verb + noun pairs: *prendre une décision*, *faire attention*, *poser une question*, *prendre une photo*, *faire un effort*, *faire une promenade*, *rendre visite à*, *porter plainte*, *tenir compte de*, *mener une enquête*, *avoir lieu*, *commettre une erreur*, *prêter attention*.
- **Use:** Natural phrasing in speech and writing; the B2 descriptor asks for collocations.
- **Pitfalls:** English speakers calque "make a decision" (\*faire une décision), "ask a question" (\*demander une question), "pay attention" (\*payer attention), "take place" (\*prendre place). Spanish and Portuguese speakers calque *hacer una pregunta*/*fazer uma pergunta* (\*faire une question) and *dar un paseo* (\*donner une promenade), though *tomar una decisión* transfers. Mandarin and Hindi speakers translate the light verb literally.
- **Teach and prove:** Teach the pair as one unit, contrasted with the native-language calque. Items: choose-the-verb, typed fill-blank, translate. One productive use = the correct verb with the noun in a typed item or scene line.
- **Sources:** Okiri map row `verb-noun-collocations`, `docs/curriculum/fr.md`, and CEFR B2 vocabulary range in `docs/curriculum-map.md` §7 [V-doc]; collocation list [I].

### `argument-connectors`
- **Form:** Opposition *cependant*, *pourtant*, *toutefois*, *néanmoins*, *en revanche*, *par contre* (courant; disapproved by normative sources); addition *de plus*, *en outre*, *par ailleurs*, *d'ailleurs*; consequence *donc*, *ainsi*, *par conséquent*, *c'est pourquoi*; explanation *en effet*, *car*, *puisque*; correction *en fait*; premise *or*.
- **Use:** The joints of a written argument; register goes up from *mais*/*alors* to *cependant*/*par conséquent*.
- **Pitfalls:** All learners confuse *en effet* (confirms, explains) with *en fait* (corrects). English speakers read *d'ailleurs* as "elsewhere" and *actuellement* as "actually". Spanish *en efecto* is close to *en effet*, a positive transfer; Portuguese speakers likewise. Mandarin and Hindi speakers tend to stack connectors. *Car* does not normally open a sentence in careful writing.
- **Teach and prove:** Group by function; contrast pairs. Items: choose-the-connector, typed fill-blank, transform (join two ideas). One productive use = a connector of the right function and register in a written item.
- **Sources:** Riegel, Pellat & Rioul, *Grammaire méthodique du français*, text connectors [I]; Académie française, *Dire, ne pas dire*, on *par contre* [I]; Okiri map row `argument-connectors`, `docs/curriculum/fr.md` [V-doc].

### `structuring-an-argument`
- **Form:** Sequencers *tout d'abord*, *premièrement*, *en premier lieu*, *ensuite*, *puis*, *enfin*; pairing *d'une part*… *d'autre part*, *non seulement*… *mais encore*/*aussi*; support *en effet*, *ainsi*; conclusion *en conclusion*, *pour conclure*, *en somme*, *bref*. French essay planning (introduction with *problématique* and *annonce du plan*, two or three parts, conclusion).
- **Use:** Speaking and writing that holds together; the basis for C1 `written-cohesion` and C2 `genre-conventions`.
- **Pitfalls:** English, Spanish and Portuguese speakers use *finalement* for "finally" (the last point); it means "in the end, after all" (use *enfin*). *Enfin* is also a hesitation marker in speech. Mandarin and Hindi speakers' argument structures may put the conclusion first or last differently from the French plan [I].
- **Teach and prove:** A plan template filled with the markers. Items: order-the-paragraphs, choose-the-marker, typed fill-blank, scene target (a two-minute argued answer). One productive use = two correctly used structuring markers in one spoken or written answer.
- **Sources:** France Éducation international, DELF B2 written production format (argued essay) [I]; Okiri map row `structuring-an-argument`, `docs/curriculum/fr.md` [V-doc].

### `hedging-and-nuance`
- **Form:** Conditional of attenuation (*il semblerait que*, *on pourrait*); *il semble que* + subjunctive vs *il me semble que* + indicative; *il se peut que*, *il est possible que* + subjunctive; *dans une certaine mesure*, *plutôt*, *assez*, *en quelque sorte*, *a priori*, *apparemment*, *sans doute* (probably), *peut-être*.
- **Use:** Claiming without committing; expected in argument and polite disagreement.
- **Pitfalls:** *Sans doute* means "probably"; "certainly" is *sans aucun doute*. Spanish *sin duda* and Portuguese *sem dúvida* mean "certainly", so speakers over-commit; English speakers likewise read "without doubt". Mood after the *sembler* frames trips all learners. Mandarin and Hindi speakers hedge with particles and may over-hedge or under-hedge relative to French norms [I].
- **Teach and prove:** A scale from certain to doubtful. Items: choose-the-hedge for a given certainty, transform (assertion → hedged), typed fill-blank with mood. One productive use = a correct hedge (form and mood) in a typed item or scene opinion.
- **Sources:** Riegel, Pellat & Rioul, *Grammaire méthodique du français*, modalisation [I]; Okiri map row `hedging-and-nuance`, `docs/curriculum/fr.md` [V-doc].

### `polite-disagreement`
- **Form:** Formulas built on *être d'accord* (negated, with *pas tout à fait*), *être convaincu* (negated), *discutable*, *voir les choses autrement*, *comprendre le point de vue* + *mais*, *certes*… *mais*, *permettre* (asking leave to object); strong markers *au contraire*, *avoir tort* (blunt).
- **Use:** Pushing back without giving offence, with *vous* in formal settings.
- **Pitfalls:** English speakers use je suis d'accord avec (correct) in the wrong place as a calque and sometimes \*je ne suis pas agréé; they also use *avoir tort* without softening. Spanish and Portuguese speakers transfer *estar de acuerdo*/*concordar* well. Mandarin and Hindi speakers may be too indirect for a French discussion, where open disagreement is usual [I].
- **Teach and prove:** A softness scale of formulas. Items: choose the appropriate formula for a context, scene target (disagree in a Talk scene). One productive use = a softened disagreement formula used in a scene, judged for register (D7).
- **Sources:** Okiri map row `polite-disagreement` and can-do `cando.b2.interaction`, `docs/curriculum/fr.md` [V-doc]; pragmatic norms [I].

### `cleft-and-dislocation`
- **Form:** Cleft *c'est*… *qui* (subject focus), *c'est*… *que* (other focus); pseudo-cleft *ce qui*… *c'est*, *ce que*… *c'est*; *ce sont* with plural focus (formal; *c'est* is usual in speech). The verb after *c'est* + pronoun + *qui* agrees with the pronoun (*moi qui suis*, *nous qui sommes*). Left dislocation: noun phrase or stressed pronoun first, resumed by a clitic (*le*, *la*, *les*, *en*, *y*, *ça*); right dislocation: clitic first, noun phrase at the end.
- **Use:** French marks focus and topic by word order, not by stress; dislocation is very frequent in ordinary speech, clefts in all registers.
- **Pitfalls:** English speakers use stress for emphasis and forget the resumptive pronoun. All learners and many native speakers write third-person *est* after *moi qui* (agreement with the antecedent missed). Spanish and Portuguese speakers move words freely and stress them, without the clitic copy. Mandarin is topic-prominent, a positive transfer for dislocation, but speakers omit the resumptive clitic; Hindi speakers mark focus with particles (*hī*) and need the French structures.
- **Teach and prove:** Focus question → cleft answer; dislocation through listening. Items: transform (neutral → cleft for a given focus), choose-the-form (agreement after *qui*), listening recognition of dislocation. One productive use = a correct cleft with correct agreement, in a typed item or scene line.
- **Sources:** Riegel, Pellat & Rioul, *Grammaire méthodique du français*, emphasis and detachment [I]; Okiri map row `cleft-and-dislocation` and judgement call 5, `docs/curriculum/fr.md` [V-doc].

### `reformulating`
- **Form:** *Autrement dit*, *c'est-à-dire*, *en d'autres termes*, *à savoir*, *soit* (formal "that is"), *bref*, *en bref*, *en résumé*, *pour résumer*, *en somme*, *ou plutôt*, *plutôt*; familiar *enfin*, *du coup* as discourse markers.
- **Use:** Clarifying, restating shorter, summarising for others; core mediation skill.
- **Pitfalls:** English speakers confuse *résumer* (summarise) with "resume" (*reprendre*). Spanish *resumir* and Portuguese *resumir* mean summarise, a positive transfer. Learners overuse *du coup* once they notice it, which is familiar. Mandarin and Hindi speakers overuse one marker.
- **Teach and prove:** Restate-and-shorten tasks. Items: choose-the-marker, scene target (rephrase for someone who did not understand), mediation task. One productive use = a reformulation introduced by an appropriate marker, judged by LLM (D7).
- **Sources:** Okiri map row `reformulating` (can-dos `cando.b2.interaction`, `cando.b2.mediation`), `docs/curriculum/fr.md` [V-doc]; marker list [I].

### `fixed-prepositional-phrases`
- **Form:** *En fonction de*, *à partir de*, *au fur et à mesure*, *à cause de*, *grâce à*, *en raison de*, *faute de*, *à force de*, *au lieu de*, *quant à*, *à l'égard de*, *en ce qui concerne*, *au sein de*, *lors de*, *au bout de*, *à propos de*, *au-delà de*, *par rapport à*, *compte tenu de*, *vis-à-vis de*; with contractions (*à cause du*, *grâce aux*, *quant au*).
- **Use:** Precise relations in writing; learnt whole, never assembled.
- **Pitfalls:** All learners use *grâce à* for negative causes (it implies a good result; *à cause de* is neutral to negative). English speakers calque "according to" and "in function of"; Spanish (*en función de*, *a partir de*) and Portuguese speakers transfer several of these, a positive transfer, but forget contractions. Mandarin and Hindi speakers need each phrase as a unit.
- **Teach and prove:** Grouped by meaning (cause, time, topic, comparison). Items: choose-the-phrase, typed fill-blank with contraction. One productive use = a correct phrase with correct contraction in a written item.
- **Sources:** Grevisse & Goosse, *Le Bon Usage*, prepositional phrases (*locutions prépositives*) [I]; Okiri map row `fixed-prepositional-phrases`, `docs/curriculum/fr.md` [V-doc].

### `soutenu-courant-familier`
- **Form:** Markers by level: lexical doublets and triplets (*demeure*/*maison*/*baraque*; *automobile*/*voiture*/*bagnole*; *argent*/*fric*; *travail*/*boulot*; *livre*/*bouquin*); grammar (inversion vs *est-ce que* vs intonation questions; *ne* kept vs dropped; *nous* vs *on*; *cela* vs *ça*); pronunciation (optional liaisons made, schwa kept).
- **Use:** Choosing a level that fits the situation; mixing levels sounds odd or comic.
- **Pitfalls:** Textbook-trained learners of every background sound soutenu in casual talk; feed-trained learners overuse familiar words with strangers. English, Spanish and Portuguese speakers mostly mark register lexically and miss the grammar markers. Hindi speakers have a formal/colloquial lexical split that helps the idea; Mandarin speakers mark politeness lexically too.
- **Teach and prove:** The same idea at three levels. Items: choose-the-register for a situation, transform (familier → courant → soutenu), listening (identify register). One productive use = a transform into the requested register with correct markers.
- **Sources:** Gadet, F., *La variation sociale en français* (Ophrys) [I]; Okiri map row `soutenu-courant-familier`, `docs/curriculum/fr.md` [V-doc].

### `professional-writing-register`
- **Form:** Openings *Madame*, *Monsieur* (*Cher Monsieur* only when acquainted), *Bonjour* in many emails; closings *Cordialement*, *Bien cordialement*, *Bien à vous*, and in letters the long *formule de politesse* built on *agréer* and *salutations distinguées*; *Objet :* line; *ci-joint*, *veuillez trouver*; *vous* throughout. French typography puts a space before *:*, *;*, *?* and *!*.
- **Use:** Work email and formal letters: opening, request, closing, keeping distance.
- **Pitfalls:** English speakers calque "Dear X" as *Cher* + full name and "Best" as \*Meilleur. Spanish speakers calque *Estimado* (\*Estimé) and *Saludos*; Portuguese speakers *Prezado*. Mandarin and Hindi speakers may over-elaborate honorifics or omit the closing formula. All learners mix *tu* forms into a *vous* email.
- **Teach and prove:** Model frames with slots (no invented full emails in the notes). Items: choose-the-formula, typed fill-blank, scene target (write a short work email). One productive use = an email with a correct opening and closing for the relationship, judged by LLM (D7).
- **Sources:** Okiri map row `professional-writing-register`, `docs/curriculum/fr.md` [V-doc]; French correspondence conventions and typography [I].

### `passe-simple`
- **Form:** Recognition of the written narrative past. *-er* verbs: -ai, -as, -a, -âmes, -âtes, -èrent. Most *-ir*/*-re* verbs: -is, -is, -it, -îmes, -îtes, -irent. *-u* type: -us, -us, -ut, -ûmes, -ûtes, -urent (*eut*, *fut*, *put*, *voulut*, *sut*, *lut*, *courut*). *Venir*/*tenir*: *vint*, *tint*, *vinrent*. Mostly third persons are met.
- **Use:** Novels, tales, history and some journalism; it is never spoken. Recognition only (`ConceptTaxonomy.recognitionOnlyIds`).
- **Pitfalls:** All learners confuse forms identical to the present (*finit*, *dit*, *rit*) and look-alikes (*vit* = *voir* past or *vivre* present; *fit* from *faire*; *lit* is present, *lut* past). *Fut* (passé simple) vs *fût* (imperfect subjunctive). Spanish and Portuguese speakers have a spoken simple past and may assume the passé simple is spoken; English speakers do not recognise the stems.
- **Teach and prove:** Map each form to its infinitive and to the passé composé meaning. Items: choose the infinitive, choose the meaning, reading with tap-to-reveal. Recognition only: one proving use = correctly identifying the verb and tense of a passé simple form in reading.
- **Sources:** Bescherelle, *La conjugaison pour tous* [I]; Grevisse & Goosse, *Le Bon Usage*, the passé simple [I]; Okiri map row `passe-simple` (recognition only) and placement M17, `docs/curriculum/fr.md` and `docs/curriculum-map.md` §5 [V-doc].

### `conditional-of-report`
- **Form:** Present conditional (current claims) or past conditional (past events) in a main clause, often with *selon* or *d'après*, marking information as unverified.
- **Use:** Press and broadcast journalism: "reportedly". The speaker does not vouch for the content.
- **Pitfalls:** English speakers read it as a hypothetical "would / would have". Spanish has a similar journalistic conditional (criticised by normative sources), so Spanish speakers transfer it; Portuguese speakers likewise with *teria* [I]. Mandarin and Hindi speakers mark reportedness with words (Mandarin *jùshuō*), and need to learn that the verb form carries it.
- **Teach and prove:** Headline contrasts: indicative (confirmed) vs conditional (unconfirmed). Items: choose the certainty from the form, transform (confirmed fact → unconfirmed report), listening from news clips. One productive use = a correctly formed conditional used to mark an unverified claim in a news-summary item.
- **Sources:** Riegel, Pellat & Rioul, *Grammaire méthodique du français*, the conditional of unconfirmed information [I]; Okiri map row `conditional-of-report` and placement M18, `docs/curriculum-map.md` §5 [V-doc].

### `concession-and-opposition`
- **Form:** Concession: *bien que*, *quoique* + subjunctive; *même si* + indicative; *avoir beau* + infinitive; *malgré* + noun; *en dépit de*; *quand bien même* + conditional; *certes*… *mais*; *il n'empêche que*; *tout en* + gerund. Opposition: *alors que*, *tandis que* + indicative; *au contraire*, *en revanche*, *contrairement à*, *au lieu de*.
- **Use:** Conceding a point while maintaining one's position; contrasting two ideas in argument.
- **Pitfalls:** All learners use *même si* + subjunctive or conditional. Spanish speakers carry *aunque* + subjunctive (hypothetical) to *même si*. *Malgré que* is criticised as non-standard. *Avoir beau* has no equivalent in English, Spanish, Portuguese, Mandarin or Hindi and is avoided by all learners.
- **Teach and prove:** Same idea expressed with each connector, with mood. Items: transform (rewrite with a given connector), choose-the-form (mood), typed fill-blank. One productive use = a concessive structure with the correct mood or infinitive in a written item.
- **Sources:** Riegel, Pellat & Rioul, *Grammaire méthodique du français*, concessive subordinates [I]; Académie française, *Dire, ne pas dire*, on *malgré que* [I]; Okiri new concept (D3), `docs/curriculum-map.md` §7 B2 [V-doc].

### `hypothesis-beyond-si`
- **Form:** *Au cas où* + conditional; *à condition que*, *pourvu que*, *à moins que*, *en admettant que*, *à supposer que*, *pour peu que* + subjunctive; *à condition de*, *à moins de* + infinitive (same subject); *en cas de* + noun; *avec*/*sans* + noun; gerund (*en* + participle) as the condition; two juxtaposed conditionals (spoken or literary); a second condition coordinated after *si* takes *que* + subjunctive; *même si* + indicative; *quand bien même* + conditional.
- **Use:** Expressing conditions and hypotheses with more precision or economy than *si*; frequent in argument and formal writing.
- **Pitfalls:** All learners put *au cas où* with the indicative or subjunctive (it takes the conditional). Spanish *en caso de que* and Portuguese *caso* take the subjunctive, so speakers transfer the wrong mood. English speakers repeat *si* instead of *que* + subjunctive for the second condition. Mandarin and Hindi speakers, who mark condition with a conjunction pair or particle, need each conjunction's mood as a lexical rule.
- **Teach and prove:** A table of conditional conjunctions by mood. Items: transform (*si* clause → a given alternative), choose-the-form (mood), typed fill-blank. One productive use = a condition expressed without *si*, with the mood or infinitive that conjunction requires.
- **Sources:** Riegel, Pellat & Rioul, *Grammaire méthodique du français*, hypothetical and conditional subordinates [I]; Grevisse & Goosse, *Le Bon Usage*, *au cas où* and *que* replacing *si* [I]; Okiri new concept (D3), `docs/curriculum-map.md` §7 B2 [V-doc].

### `present-participle`
- **Form:** Stem of the *nous* present + *-ant* (*finissant*, *prenant*); irregular *ayant*, *étant*, *sachant*; compound *ayant* / *étant* + participle. Invariable. The verbal adjective agrees and sometimes differs in spelling: *-quant*/*-cant* (*convainquant*/*convaincant*, *provoquant*/*provocant*), *-guant*/*-gant* (*fatiguant*/*fatigant*, *intriguant*/*intrigant*, *naviguant*/*navigant*), *-ant*/*-ent* (*différant*/*différent*, *négligeant*/*négligent*, *précédant*/*précédent*, *excellant*/*excellent*, *influant*/*influent*). The gerund is *en* + participle (B1 `gerund-en-participle`).
- **Use:** Mainly written: the bare participle replaces a *qui* clause or gives a cause; it can refer to a noun other than the subject, whereas the gerund refers to the subject. The verbal adjective describes a quality.
- **Pitfalls:** English speakers use *-ant* forms for the progressive and make participles agree. Spanish and Portuguese speakers overuse their gerund (*gerundio*, *gerúndio*) and Brazilian speakers calque the progressive (\*suis faisant). Mandarin and Hindi speakers find the participle/gerund/adjective split new. All learners misspell the participle/adjective pairs.
- **Teach and prove:** Three-way contrast (participle, gerund, verbal adjective) with the spelling pairs. Items: choose-the-form, transform (*qui* clause → participle), typed fill-blank of the spelling pair. One productive use = a correctly spelled, correctly invariable present participle or agreeing verbal adjective in a written item.
- **Sources:** Grevisse & Goosse, *Le Bon Usage*, the present participle and the verbal adjective [I]; Bescherelle, *La conjugaison pour tous*, participle/adjective spelling pairs [I]; Okiri new concept (D3), `docs/curriculum-map.md` §7 B2 [V-doc].

### `nominalisation`
- **Form:** Verb → noun with *-tion* (*réaliser* → *réalisation*), *-ment* (*développer* → *développement*), *-age* (*nettoyer* → *nettoyage*), *-ure* (*ouvrir* → *ouverture*), zero suffix or back-formation (*accorder* → *accord*, *refuser* → *refus*, *appeler* → *appel*, *choisir* → *choix*, *partir* → *départ*), feminine participle nouns (*arrivée*, *entrée*, *sortie*, *venue*), suppletive (*mourir* → *mort*, *naître* → *naissance*, *vivre* → *vie*). Adjective → noun with *-té*/*-ité*, *-esse*, *-eur* (f), *-ise*, *-ude*, *-ie* (*beauté*, *faiblesse*, *chaleur*, *franchise*, *exactitude*, *jalousie*). Arguments become *de* complements or adjectives.
- **Use:** Written argument, reports and headlines; the basis of C2 `nominal-style`.
- **Pitfalls:** All learners pick the wrong suffix by analogy and the wrong gender (the suffix decides it). English speakers coin \*développation-type forms. Spanish and Portuguese speakers map *-ción*/*-ção* and *-miento*/*-mento* but not always to the French choice. Mandarin and Hindi speakers, whose verbs and nouns often share a form or use light-verb compounds, need the suffix inventory.
- **Teach and prove:** Verb or adjective → noun families with gender. Items: typed fill-blank (derive the noun), transform (clause → noun phrase), choose-the-gender. One productive use = a correctly derived noun with the correct gender and *de* complement in a written item.
- **Sources:** Riegel, Pellat & Rioul, *Grammaire méthodique du français*, suffix derivation [I]; Okiri new concept (D3), `docs/curriculum-map.md` §7 B2 [V-doc].

### `online-collaboration`
- **Form:** Thread and shared-document language: building on others (*rebondir sur*, *compléter*, *comme l'a dit* + name), allocating tasks (*se charger de*, *s'occuper de*, *se répartir*), document actions (*mettre à jour*, *en pièce jointe*, *le lien*, *le fil*, *la version*), clearing up (*malentendu*, *préciser*, *vouloir dire*). *Tu* is common in many French workplace tools, *vous* with clients [I].
- **Use:** Coordinating a group task online and repairing misunderstandings with cooperative partners.
- **Pitfalls:** English speakers calque "get back to you" (*revenir vers vous*, a frequent but criticised business form) and over-use English tech words. Spanish speakers calque *quedo atento*; Portuguese speakers *fico no aguardo*. Mandarin and Hindi speakers may keep a very formal register in a casual thread. All learners struggle with when to switch to *tu*.
- **Teach and prove:** Simulated threads and documents. Items: choose-the-reply, scene target (Text scene in a group thread). One productive use = a thread message that links to another contribution and assigns or accepts a task, judged by LLM (D7).
- **Sources:** CEFR Companion Volume online interaction, through `docs/curriculum/can-do.md` (`cando.b2.online`) [V-doc]; Okiri new concept (D9), `docs/curriculum-map.md` §7 B2 [V-doc]; workplace register norms [I].

### `relaying-detailed-arguments`
- **Form:** Reporting verbs graded by stance: neutral *affirmer*, *expliquer*, *indiquer*; supportive *souligner*, *rappeler*, *montrer*; evaluative *soutenir*, *estimer*, *considérer*, *avancer*; distancing *prétendre*; concessive *reconnaître*, *admettre*, *nuancer*; opposing *contester*, *réfuter*, *déplorer*. *Selon l'auteur*, *d'après*; structure markers *commence par*, *puis*, *conclut que*. Mood: indicative after most; *contester que*, *nier que* + subjunctive.
- **Use:** Passing on the information and line of argument of a complex text in one's own field.
- **Pitfalls:** English speakers read *prétendre* as "pretend" (*faire semblant*). All learners use *dire* for everything, losing the author's stance. Spanish and Portuguese speakers transfer reporting verbs well (*sostener*/*sustentar*) but carry their subjunctive after negated reporting verbs differently. Mandarin and Hindi speakers tend to copy sentences rather than reformulate.
- **Teach and prove:** Text → relay with stance verbs. Items: choose-the-verb for a stance, mediation task (relay a short text), typed fill-blank. One productive use = a relayed argument with a stance-appropriate reporting verb and correct reported-speech form, judged by LLM (D7).
- **Sources:** CEFR Companion Volume mediation (relaying specific information, processing text), through `docs/curriculum/can-do.md` (`cando.b2.mediation`) [V-doc]; Okiri new concept (D9), `docs/curriculum-map.md` §7 B2 [V-doc].

### `facilitating-a-discussion`
- **Form:** Inviting reactions (*réagir*, *qu'en* + *penser*), asking people to expand (*préciser*, *développer*), checking understanding (*si je comprends bien*), building on ideas (*rebondir sur*, *aller dans le sens de*), giving the floor (*donner la parole*, *laisser la parole*), keeping it civil (*rester courtois*, *chacun son tour*). *Vous* plural addresses the group.
- **Use:** Mediation in a group: opening, widening and keeping a discussion together.
- **Pitfalls:** English speakers use bare imperatives that sound abrupt. Spanish and Portuguese speakers transfer most functions well. Mandarin and Hindi speakers may defer and not invite expansion. All learners confuse *vous* plural with formal singular in a mixed group.
- **Teach and prove:** Role-play in group scenes. Items: choose the facilitation move for a situation, scene target (moderate a Talk scene with two AI participants). One productive use = an invitation to react or expand, phrased appropriately, judged by LLM (D7).
- **Sources:** CEFR Companion Volume mediation (collaborating in a group, facilitating), through `docs/curriculum/can-do.md` (`cando.b2.mediation`, `cando.b2.interaction`) [V-doc]; Okiri new concept (D9), `docs/curriculum-map.md` §7 B2 [V-doc].

## C1

### `literary-tenses`
- **Form:** Recognition of the passé antérieur (passé simple of *avoir*/*être* + participle: *eut fini*, *fut parti*), the imperfect subjunctive (-sse forms: *fût*, *eût*, *allât*, *fît*, *vînt*; third person singular with circumflex -ât, -ît, -ût and no -sse) and the pluperfect subjunctive (*eût* + participle), including its use as the "second form of the past conditional" (*eût fallu*, *eusse* + participle).
- **Use:** Passé antérieur after *quand*, *lorsque*, *dès que*, *après que*, *à peine*… *que* in passé simple narratives; imperfect and pluperfect subjunctive in literary *concordance des temps* and in fixed formal remnants (*fût-ce*, *ne fût-ce que*). Recognition only (`ConceptTaxonomy.recognitionOnlyIds`).
- **Pitfalls:** All learners confuse *fut*/*fût* and *eut*/*eût* (only the circumflex differs). Spanish and Portuguese speakers know a living imperfect subjunctive and may assume French uses it in speech, then produce it; English, Mandarin and Hindi speakers do not recognise the -sse stems as verb forms at all. The Swift description names only the passé antérieur and the imperfect subjunctive; the pluperfect subjunctive is met as often and is included here.
- **Teach and prove:** Map each literary form to its modern equivalent (passé antérieur → plus-que-parfait or passé composé; imperfect subjunctive → present subjunctive). Items: choose the modern equivalent, identify tense in reading, tap-to-reveal. Recognition only: one proving use = a correct identification of a literary form and its meaning in a reading item.
- **Sources:** Bescherelle, *La conjugaison pour tous* [I]; Grevisse & Goosse, *Le Bon Usage*, the imperfect and pluperfect subjunctive and the passé antérieur [I]; Okiri map row `literary-tenses` (recognition only), `docs/curriculum/fr.md` [V-doc].

### `subjunctive-in-relative-clauses`
- **Form:** Relative clause in the subjunctive when the antecedent's existence is not asserted: after *chercher*, *vouloir*, *avoir besoin de*, *souhaiter* + indefinite noun; after negative or interrogative antecedents (*personne qui*, *rien qui*/*que*, *pas un*… *qui*, *aucun*… *qui*); with the indicative when the referent is known to exist.
- **Use:** The mood marks whether the speaker knows such a person or thing exists.
- **Pitfalls:** English speakers have no contrast and default to the indicative. Spanish (*busco a alguien que sepa*) and Portuguese (*procuro alguém que saiba*) speakers have exactly this rule, a strong positive transfer. Mandarin and Hindi speakers need the existence test taught explicitly. All learners over-apply it to known referents.
- **Teach and prove:** Minimal contrast pairs (known vs sought referent). Items: choose-the-form, typed fill-blank, translate. One productive use = the correct mood in a relative clause matching the existence context.
- **Sources:** Riegel, Pellat & Rioul, *Grammaire méthodique du français*, mood in relative clauses [I]; Grevisse & Goosse, *Le Bon Usage* [I]; Okiri map row `subjunctive-in-relative-clauses`, `docs/curriculum/fr.md` [V-doc].

### `subjunctive-after-superlative`
- **Form:** Relative clause after a superlative (*le plus*, *le moins*, *le meilleur*), after *le seul*, *l'unique*, *le premier*, *le dernier*, and after *ne*… *que*: subjunctive when the statement is a subjective judgement, indicative when it states an objective, verifiable fact.
- **Use:** A mark of careful French; the subjunctive is the norm in judgement and in writing, the indicative is possible for facts. The map description ("take the subjunctive") states the tendency, not an absolute rule.
- **Pitfalls:** Spanish speakers use the indicative after superlatives (their default), Portuguese speakers mostly too; English speakers have no mood choice. Mandarin and Hindi speakers need the trigger list. Advanced learners over-apply the subjunctive to plainly factual ordinals (first to arrive, in a race result).
- **Teach and prove:** Trigger list plus the fact/judgement test. Items: choose-the-form, typed fill-blank. One productive use = a correctly formed subjunctive after a superlative or *seul* in a judgement context.
- **Sources:** Grevisse & Goosse, *Le Bon Usage*, mood in relative clauses after a superlative [I]; Okiri map row `subjunctive-after-superlative`, `docs/curriculum/fr.md` [V-doc]. Map description note: the rule is a tendency with an indicative option (listed in the return text).

### `sequence-of-tenses`
- **Form:** Indicative concordance as in `reported-speech` (backshift after a past main verb, future-in-the-past = conditional, future perfect in the past = past conditional). Subjunctive concordance in the modern standard: present subjunctive for simultaneity or posteriority and past subjunctive for anteriority, whatever the tense of the main verb. Literary concordance after a past main verb uses the imperfect and pluperfect subjunctive (recognition, `literary-tenses`).
- **Use:** Keeping every verb in step across long, layered sentences in writing and formal speech.
- **Pitfalls:** Spanish and Portuguese speakers apply their own concordance and, after a past main verb, look for an imperfect subjunctive; in French they produce the imparfait indicative instead of the present subjunctive. English speakers backshift reliably but cannot choose between present and past subjunctive. Mandarin and Hindi speakers do not shift at all. Everyone mixes conditional and future after a past reporting verb.
- **Teach and prove:** A grid of main-verb tense × relation (before, same time, after) for indicative and subjunctive. Items: choose-the-form, transform (present frame → past frame), error-spotting. One productive use = a multi-clause sentence frame completed with consistent tenses and moods in a typed item.
- **Sources:** Riegel, Pellat & Rioul, *Grammaire méthodique du français*, *concordance des temps* [I]; Grevisse & Goosse, *Le Bon Usage* [I]; Okiri map row `sequence-of-tenses`, `docs/curriculum/fr.md` [V-doc].

### `ne-expletif`
- **Form:** A *ne* without *pas* that negates nothing, optional and formal: after *avant que*, *à moins que*, *de peur que*, *de crainte que*; after verbs of fearing used affirmatively (*craindre*, *avoir peur*, *redouter*); after *empêcher*, *éviter*; in the second term of an unequal comparison with a clause (*plus*… *que*, *moins*… *que*, *autre*… *que*); after negated *douter* or *nier*. Normative sources reject it after *sans que*, though it is common there [I].
- **Use:** A marker of careful written and formal spoken French; leaving it out is always grammatical.
- **Pitfalls:** All learners read it as a negation and invert the meaning. Spanish has an expletive *no* in some contexts (after *hasta que*), which helps the idea [I]; English, Portuguese, Mandarin and Hindi speakers have no parallel. Advanced learners who notice it add *pas*, which changes the meaning.
- **Teach and prove:** Meaning check first (negative or not?), then optional production in formal writing. Items: choose the meaning, error-spotting (*ne* vs *ne*… *pas*), optional typed fill-blank. One productive use = correctly using (or correctly interpreting) expletive *ne* after a listed trigger without adding *pas*; since it is optional, an interpretation item can also count.
- **Sources:** Grevisse & Goosse, *Le Bon Usage*, the expletive *ne* [I]; Académie française, *Dire, ne pas dire*, on *sans que ne* [I]; Okiri map row `ne-expletif`, `docs/curriculum/fr.md` [V-doc].

### `soutenu-negation`
- **Form:** *Ne* alone with *pouvoir*, *savoir*, *oser*, *cesser* (+ infinitive), and in fixed forms (*si je ne me trompe*, *n'importe*, *n'avoir cure*); literary and formal negators *ne*… *guère* (hardly), *ne*… *point* (literary), *nul*… *ne*, *ni*… *ni*… *ne*, *aucunement*, *nullement*.
- **Use:** Careful writing, formal speeches and literature; the mirror image of `dropped-ne-in-speech`.
- **Pitfalls:** All learners read *ne* alone as an unfinished negation or a typo. Over-use in speech sounds stilted. Spanish and Portuguese speakers, whose negation is one word before the verb, find *ne* alone natural but over-extend it to other verbs. English, Mandarin and Hindi speakers need recognition first.
- **Teach and prove:** Recognition in reading, then the four verbs in formal writing. Items: choose the meaning, transform (*ne*… *pas* → *ne* alone with the four verbs), typed fill-blank. One productive use = a correct *ne*-alone negation with one of the four verbs in a formal written item.
- **Sources:** Grevisse & Goosse, *Le Bon Usage*, negation with *ne* alone [I]; Okiri map row `soutenu-negation`, `docs/curriculum/fr.md` [V-doc].

### `participle-agreement-edge-cases`
- **Form:** Labels for the hard cases with *avoir*: (a) preceding *en* as object, traditionally no agreement; (b) participle + infinitive: agreement when the preceding object is the subject of the infinitive, none when it is the object of the infinitive; (c) *fait* + infinitive always invariable, and *laissé* + infinitive invariable under the 1990 rectifications (previously treated like rule b); (d) measure verbs (*coûter*, *valoir*, *peser*, *courir*, *vivre*, *durer*) invariable when the preceding element is a measure, not an object; (e) impersonal verbs invariable (*fallu*, impersonal *fait*); (f) neutral *l'* (= *cela*) invariable; (g) *dû*, *pu*, *voulu*, *cru* with an implied infinitive invariable.
- **Use:** Formal written accuracy; mostly inaudible, so this is a writing skill.
- **Pitfalls:** All learners and many native writers err; the norm is debated (the map calls these "the rules natives argue about"). English, Mandarin and Hindi speakers have no participle agreement at all; Spanish and Portuguese speakers have no agreement with *haber*/*ter*. The grader should accept both forms where the 1990 rectifications or *Le Bon Usage* allow variation.
- **Teach and prove:** One rule per lesson with a decision test. Items: choose-the-form (agreed or not), error-spotting. One productive use = a correct agreement decision on one edge case in a written item, with variant forms accepted where the norm allows.
- **Sources:** Grevisse & Goosse, *Le Bon Usage*, agreement of the past participle with *avoir* [I]; Conseil supérieur de la langue française, *Les rectifications de l'orthographe*, Journal officiel, 6 December 1990, on *laissé* + infinitive [I]; Okiri map row `participle-agreement-edge-cases`, `docs/curriculum/fr.md` [V-doc].

### `perception-and-causative-verbs`
- **Form:** *Voir*, *regarder*, *entendre*, *écouter*, *sentir* and *laisser* + infinitive. The noun subject of an intransitive infinitive may stand before or after the infinitive; object pronouns attach to the main verb (*l'entendre*, *les voir*), unlike with most other verb + infinitive pairs; with a transitive infinitive the agent may become indirect (*lui*) as with `causative-faire`. Fixed forms: *entendre dire*, *entendre parler de*, *faire savoir*, *laisser tomber*, *voir venir*. Alternative with a relative: perception verb + object + *qui* + finite verb.
- **Use:** Describing what one saw, heard or let happen; frequent in narrative.
- **Pitfalls:** English speakers use a present participle (\*je l'ai entendu chantant) and put the pronoun before the infinitive. Spanish and Portuguese speakers have the same construction (*lo vi salir*, *vi-o sair*), a positive transfer, but Portuguese speakers may reach for an inflected infinitive that French lacks. Mandarin and Hindi speakers use serial or participial structures and need the order rules.
- **Teach and prove:** Pronoun placement contrasted with `causative-faire` and with plain verb + infinitive. Items: transform, choose-the-form (pronoun position), translate. One productive use = a perception or *laisser* + infinitive structure with correct pronoun placement.
- **Sources:** Grevisse & Goosse, *Le Bon Usage*, infinitive after verbs of perception and *laisser* [I]; Okiri map row `perception-and-causative-verbs`, `docs/curriculum/fr.md` [V-doc].

### `aspectual-periphrases`
- **Form:** Inchoative *se mettre à*, *commencer à*/*par*; imminent *être sur le point de*, *être près de*; progressive *être en train de*; continuative *continuer à*/*de*, *ne cesser de* (formal), *ne pas arrêter de*; terminative *finir de*, *cesser de*, *arrêter de*; recent past *venir de*; resumptive *se remettre à*; near-miss *faillir* + infinitive (mostly passé composé or passé simple), *manquer de* + infinitive.
- **Use:** French carries aspect and phase with verbs, not tenses, especially in speech and narrative.
- **Pitfalls:** Spanish and Portuguese speakers translate *acabar de* (just did) as *finir de*, which means "finish doing"; French uses *venir de*. English speakers use *presque* + passé composé where *faillir* is idiomatic. Mandarin speakers know aspect particles and transfer the concept but not the verbs; Hindi speakers know phase verbs (inceptive *lagnā*), a conceptual help.
- **Teach and prove:** A timeline of phases with one verb each. Items: choose the periphrasis for a phase, typed fill-blank, translate. One productive use = a correct periphrasis (with its preposition) for the intended phase.
- **Sources:** Riegel, Pellat & Rioul, *Grammaire méthodique du français*, aspectual auxiliaries [I]; Okiri map row `aspectual-periphrases` and domain `g-aspectual-periphrases`, `docs/curriculum/fr.md` and `docs/languages/STANDARD.md` §3.3 [V-doc].

### `impersonal-soutenu`
- **Form:** *Il convient de* / *que* (+ subjunctive), *il s'avère que*, *il s'agit de* (impersonal only), *il importe de* / *que* (+ subjunctive), *il est à noter que*, *il va de soi que*, *il en va de même pour*, *force est de constater que*, *il n'en demeure pas moins que*, *il appert que* (legal, rare).
- **Use:** Formal writing, reports and speeches: impersonal framing that removes the speaker.
- **Pitfalls:** All learners give *s'agir* a noun subject (calquing "this book is about"); French needs *il s'agit de* or *parler de*. Spanish *se trata de* has the same impersonal restriction, a positive transfer; Portuguese *trata-se de* likewise. English speakers forget the subjunctive after *il convient que* and *il importe que*. Mandarin and Hindi speakers over-use these frames in informal contexts.
- **Teach and prove:** Frames with mood and register labels. Items: choose-the-frame, error-spotting (*s'agir* with noun subject), transform (personal → impersonal). One productive use = a correctly constructed impersonal frame (with correct mood) in a formal written item.
- **Sources:** Grevisse & Goosse, *Le Bon Usage*, impersonal verbs [I]; Académie française, *Dire, ne pas dire*, on *il s'agit de* [I]; Okiri map row `impersonal-soutenu`, `docs/curriculum/fr.md` [V-doc].

### `academic-lexicon`
- **Form:** The C1-owned band 5,001–8,000 in its academic slice: verbs *constater*, *souligner*, *mettre en évidence*, *démontrer*, *envisager*, *aborder*, *préconiser*, *découler de*, *relever*, *s'inscrire dans*; nouns *enjeu*, *problématique*, *hypothèse*, *démarche*, *approche*, *notion*, *phénomène*, *cadre*, *essor*; adjectives *pertinent*, *notable*, *considérable*, *éventuel*.
- **Use:** The words essays, reports and serious articles are built from; reading specialised texts outside one's field.
- **Pitfalls:** False friends for English speakers: *évidence* (obviousness; "evidence" is *preuve*), *achever* (complete), *éventuel* (possible), *sensible* (sensitive), *important* (also "large"). Spanish (*evidencia*) and Portuguese (*evidência*) speakers fall into the *évidence* trap too, but get *eventual*/*eventual* right. Mandarin and Hindi speakers lack cognates and need frequency-ordered exposure.
- **Teach and prove:** Through academic reading with tap-to-learn. Items: choose-the-word, typed fill-blank, synonym match. One productive use = an academic word used with the right meaning and construction in a written item.
- **Sources:** `docs/vocabulary-frequency-plan.md` §3.7 (band 5,001–8,000 owned by C1) [V-doc]; `docs/curriculum-map.md` §7 C1 vocabulary domains [V-doc]; false friends [I].

### `administrative-french`
- **Form:** *Préfecture*, *titre de séjour*, *carte Vitale*, *sécurité sociale* (*la sécu*), *CAF*, *mutuelle*, *déclaration de revenus*, *avis d'imposition*, *justificatif de domicile*, *attestation*, *formulaire*, *dossier*, *pièce justificative*, *pièce d'identité*, *RIB*, *bail*, *état des lieux*, *lettre recommandée avec accusé de réception*, *acte de naissance*, *procuration*, *délai*, *échéance*, *résiliation*; set phrases *ci-joint*, *sous réserve de*, *le cas échéant*, *en vigueur*. Many items rank outside the top 8,000; acronyms are frequent.
- **Use:** Forms, contracts and dealings with French administration; the C1 core beyond B1 `everyday-admin-vocab` (M13).
- **Pitfalls:** English speakers misread *délai* (time allowed, deadline) as "delay", *résilier* (terminate a contract), *dossier* (file). Spanish and Portuguese speakers transfer *formulario*/*formulário* well but not the France-specific institutions. Mandarin and Hindi speakers need the institutions explained as well as named. The institutions are specific to France [I].
- **Teach and prove:** Through realistic documents described, not reproduced. Items: match acronym to meaning, choose-the-word, scene target (a phone call with an office). One productive use = an administrative term used correctly in a scene or written request.
- **Sources:** `docs/curriculum-map.md` §5 (M13) and §7 C1 [V-doc]; French administrative terms and acronyms [I].

### `proverbs-and-references`
- **Form:** The stock of proverbs (named by their key words, quoted only from a cited collection), fables of La Fontaine, Molière, *Le Petit Prince*, *Les Misérables*, *Astérix*, *La Marseillaise*, May 1968, the Tour de France, and widely quoted French films; typical proverb structures (*qui* + verb opening, *il ne faut pas* + infinitive, paired nouns).
- **Use:** Catching what a French adult expects to be understood; recognition far outweighs production.
- **Pitfalls:** All learners translate proverbs literally or substitute their own culture's proverb. English, Spanish and Portuguese speakers share some proverbs through Latin and European tradition, a partial help with traps where the image differs; Mandarin and Hindi speakers share fewer references and need more background. No proverb text should appear in Okiri content unless quoted from a cited collection (tag [V-att]).
- **Teach and prove:** Reference card with origin and meaning, then recognition in clips. Items: match reference to meaning, choose the fitting proverb for a situation. One productive use = choosing the fitting proverb or reference for a described situation in a scene; otherwise recognition.
- **Sources:** Okiri map row `proverbs-and-references`, `docs/curriculum/fr.md`, and `docs/curriculum-map.md` §7 C1 domains [V-doc]; cultural references [I]; proverb texts to be quoted from a cited dictionary of proverbs (none read today) [I].

### `anglicisms-and-neologisms`
- **Form:** Established borrowings (*week-end*, *parking*, *mail*, *start-up*), pseudo-anglicisms with a French meaning (*smoking* = dinner jacket, *footing* = jogging, *pressing* = dry cleaner's, *baskets* = trainers), official replacements by the Commission d'enrichissement de la langue française (*courriel*, *logiciel*, *ordinateur*, *mot-dièse*), Québec forms (*courriel* originated there). Pronunciation is gallicised (final stress, -ing as [iŋ]). Gender assignment varies (*le mail*).
- **Use:** Knowing which English words French has taken, how it says them, and which it refuses in formal or official use (loi Toubon, 1994) [I].
- **Pitfalls:** English speakers expect English meanings for pseudo-anglicisms and pronounce them the English way. Spanish speakers share some pseudo-anglicisms (*footing*, *smoking*), a partial positive transfer; Portuguese speakers share fewer. Mandarin and Hindi speakers may know the English word and miss the French meaning shift. All learners overuse anglicisms in formal writing.
- **Teach and prove:** Pairs of anglicism and official equivalent with register labels. Items: choose-the-meaning, choose the formal equivalent, Say-it for gallicised pronunciation. One productive use = choosing the register-appropriate form (anglicism or French equivalent) in a written item.
- **Sources:** FranceTerme / Commission d'enrichissement de la langue française recommendations [I]; loi Toubon (law 94-665 of 4 August 1994) [I]; Okiri map row `anglicisms-and-neologisms`, `docs/curriculum/fr.md` [V-doc].

### `french-varieties`
- **Form:** Vocabulary differences, taught from text: Belgium and Switzerland *septante*, *nonante* (and *huitante* in some Swiss cantons), *dîner*/*souper* for lunch/dinner; Québec *char*, *blonde* (girlfriend), *magasiner*, *fin de semaine*, *dépanneur*, *tuque*, the meal-name shift, and the question particle *-tu*; West and Central African French items (*essencerie* in Senegal) [I]. Grammar is largely shared.
- **Use:** Understanding what changes and what does not across the francophone world. Graded production stays standard European French (D12).
- **Pitfalls:** All learners assume *septante* is used in France, or that Québec words are errors. Learners with Canadian or African exposure may produce non-European forms, which the grader does not accept under D12. Words with a different meaning across varieties (*gosse* in Québec) are a trap [I]. English, Spanish, Portuguese, Mandarin and Hindi speakers are equally affected.
- **Teach and prove:** Variety cards (word, region, standard equivalent). Items: match variety word to standard word, choose the region. Proving use (productive) = rewriting a variety word met in a text as its standard European equivalent in a typed item (for example *septante* → the standard number word); region matching stays practice.
- **Sources:** Okiri owner decision D12 and map header (Variety), `docs/curriculum-map.md` §4 and `docs/curriculum/fr.md` [V-doc]; Office québécois de la langue française, *Grand dictionnaire terminologique* [I]; regional vocabulary [I].

### `synonym-precision`
- **Form:** Near-synonym sets where one English word splits: *an*/*année*, *jour*/*journée*, *matin*/*matinée*, *soir*/*soirée*; *temps*/*fois*/*heure*/*moment*; *visiter* (place) / *rendre visite à* (person); *attendre*/*s'attendre à*; *éviter*/*empêcher*; *écouter*/*entendre*; *réaliser* (carry out) / *se rendre compte*; *rentrer*/*retourner*/*revenir*/*rendre*.
- **Use:** Picking the one word that fits; a C1 precision marker.
- **Pitfalls:** English speakers translate "time", "visit", "realise" with one word each. Spanish (*tiempo*/*vez*/*hora*) and Portuguese (*tempo*/*vez*/*hora*) speakers transfer the time split well, but Spanish *visitar* (people too) misleads. Mandarin and Hindi speakers have their own splits that do not align. *Réaliser* for "realise" is a widespread but criticised anglicism.
- **Teach and prove:** Contrast sets with a meaning test. Items: choose-the-word, typed fill-blank, translate. One productive use = the right member of a set in context.
- **Sources:** Académie française, *Dire, ne pas dire* (on *réaliser*) [I]; Okiri map row `synonym-precision`, `docs/curriculum/fr.md` [V-doc].

### `expressive-intonation`
- **Form:** Contours beyond statement and question: continuation rise, finality fall, exclamative high fall, implication rise-fall, doubt, irony (flattened or exaggerated range); the *accent d'insistance* (emphatic stress on the first consonant-initial syllable of the word; vowel-initial words: the second syllable, or the first with a liaison consonant or glottal stop; often with a lengthened onset consonant) [V, resolver, read 2026-12-09: https://en.wikipedia.org/w/index.php?title=French_phonology&action=raw §Emphatic stress, citing Tranel 1987].
- **Use:** Carrying irony, doubt, irritation or delight; key to understanding films and conversation.
- **Pitfalls:** English speakers put emphatic stress on the lexical stress syllable (often word-initial in English, which can coincide with French emphatic stress but misplaces it in long words). Mandarin speakers transfer lexical tone patterns; Hindi speakers transfer their own focus intonation. Spanish and Portuguese speakers use wider pitch ranges in some contours [I]. Transcript matching cannot score intonation (D8).
- **Teach and prove:** Listening contrasts first. Items: choose the attitude from audio, Say-it practice (not graded). Proving use = correctly identifying the attitude from intonation in listening; production is practice only under D8.
- **Sources:** Delattre, P. (1966), "Les dix intonations de base du français", *The French Review* 40(1) [I]; Okiri D8, `docs/curriculum-map.md` §4 [V-doc]; Okiri map row `expressive-intonation`, `docs/curriculum/fr.md` [V-doc].

### `idiomatic-fluency`
- **Form:** High-frequency idioms in dictionary form: *valoir le coup*, *être égal à* (indifference), *avoir du mal à*, *se débrouiller*, *avoir l'air*, *faire semblant*, *en avoir marre* (familiar), *tenir à*, *s'en sortir*, *avoir intérêt à*, *ne pas valoir la peine*.
- **Use:** Saying it the way it is said rather than the way it translates.
- **Pitfalls:** English speakers calque (*faire sens* for "make sense", widespread but criticised; standard *avoir du sens*). Spanish and Portuguese speakers calque their own idioms, often close enough to be understood but not idiomatic. Mandarin and Hindi speakers avoid idioms or over-use one. All learners mix registers inside idioms.
- **Teach and prove:** Idioms in context from clips, with register label. Items: choose-the-idiom, typed fill-blank, scene target. One productive use = an idiom used with correct form and register in a scene, judged by LLM (D7).
- **Sources:** Okiri map row `idiomatic-fluency`, `docs/curriculum/fr.md` [V-doc]; Académie française, *Dire, ne pas dire*, on *faire sens* [I].

### `irony-and-understatement`
- **Form:** Litote (*pas mal*, *pas bête*, *pas mauvais* as praise), the reverse case *pas terrible* (= poor), antiphrase (*bravo*, *malin* said of a mistake), euphemism, hyperbole, the *second degré* (saying something not meant literally). Cues: intonation, context, and register.
- **Use:** Understanding French conversation and media, where understatement and irony are frequent.
- **Pitfalls:** English speakers read *pas terrible* as "not bad"; all learners read litotes literally. Spanish *no está mal* and Portuguese *nada mal* are close to *pas mal*, a positive transfer. Mandarin and Hindi speakers may read irony literally, especially in writing. The map's "means it's very good" for *pas mauvais* overstates it: litote means "good", with the strength set by context.
- **Teach and prove:** Literal vs intended meaning, with audio. Items: choose the intended meaning, listening. One productive use = an appropriate litote in a Talk scene; otherwise recognition of intended meaning.
- **Sources:** Riegel, Pellat & Rioul, *Grammaire méthodique du français*, figures of speech (litote) [I]; Okiri map row `irony-and-understatement`, `docs/curriculum/fr.md` [V-doc].

### `written-cohesion`
- **Form:** Anaphora by pronoun, by *celui-ci*/*celle-ci*, *ce dernier*/*cette dernière* (the latter), *le premier*… *le second*; demonstrative + general noun (*cette mesure*, *ce phénomène*); hypernyms and synonyms; possessives; connectors; tense consistency.
- **Use:** Avoiding repetition, which French writing norms penalise strongly [I], and keeping referents clear.
- **Pitfalls:** English speakers tolerate repetition and use "the former/the latter" less. Mandarin speakers drop pronouns (zero anaphora) and leave referents implicit; Hindi speakers may do the same. Spanish and Portuguese speakers transfer well but mis-agree *ce dernier* in gender. All learners create ambiguous *il*/*elle* with two same-gender referents.
- **Teach and prove:** Rewrite repetitive paragraphs. Items: choose the referring expression, transform (remove repetition), error-spotting. One productive use = a correct anaphoric expression replacing a repeated noun in a written item.
- **Sources:** Riegel, Pellat & Rioul, *Grammaire méthodique du français*, text grammar and anaphora [I]; Okiri map row `written-cohesion`, `docs/curriculum/fr.md` [V-doc].

### `debate-and-persuasion`
- **Form:** Conceding (*certes*, *admettre*, *accorder*), refuting (*réfuter*, *ne pas tenir* of an argument, *au contraire*, *c'est faux*), holding the floor (*finir*, *terminer*, *permettre* in requests to continue), interrupting politely (*interrompre* with an apology), emphasis (*précisément*, *justement*), rhetorical questions.
- **Use:** Arguing a case in discussion, conceding a point and refuting another while keeping the turn.
- **Pitfalls:** English speakers wait for a gap that never comes in French overlapping debate [I]. Spanish and Portuguese speakers transfer turn-taking habits well. Mandarin and Hindi speakers may be uncomfortable with open refutation. All learners misuse *justement* (it signals relevance, "precisely because").
- **Teach and prove:** Debate scenes with AI opponents. Items: choose the move for a situation, scene target. One productive use = a concession followed by a refutation in one turn, judged by LLM (D7).
- **Sources:** CEFR Companion Volume (formal discussion, `cando.c1.speaking`, `cando.c1.interaction`) through `docs/curriculum/can-do.md` [V-doc]; Okiri map row `debate-and-persuasion`, `docs/curriculum/fr.md` [V-doc].

### `storytelling-and-anecdote`
- **Form:** Tense architecture (passé composé for events, imparfait for background, plus-que-parfait for flashback, *présent de narration* for vividness); markers *un jour*, *tout à coup*, *soudain*, *à ce moment-là*, *et là*, *finalement*, *bref*, familiar *du coup*; spoken fillers; dislocation for topic; reported dialogue.
- **Use:** Pacing an anecdote and keeping a listener with you.
- **Pitfalls:** English speakers misuse the progressive ("was doing") and mix tenses. Spanish and Portuguese speakers transfer pretérito/imperfecto well; Portuguese speakers may avoid the passé composé. Mandarin and Hindi speakers under-mark tense. All learners switch to the present inconsistently.
- **Teach and prove:** Story scaffolds (beginning, event, twist, end). Items: choose the tense, order the story, scene target (tell an anecdote). One productive use = an anecdote with correct tense contrast and at least one pacing marker, judged by LLM (D7).
- **Sources:** Okiri map row `storytelling-and-anecdote` and prerequisites `sequencing-a-story`, `spoken-fillers`, `cleft-and-dislocation`, `docs/curriculum/fr.md` [V-doc]; narrative tense use [I].

### `register-switching`
- **Form:** The levers: *tu*/*vous*, *on*/*nous*, *ne* kept or dropped, question form, lexical doublets, discourse markers (*du coup*, *genre* vs *donc*, *ainsi*), pronunciation (optional liaisons, schwa).
- **Use:** Moving between registers as the room moves (a meeting that turns friendly, a switch to email), without a false note.
- **Pitfalls:** All learners mix a soutenu structure with a familiar word. English speakers struggle with when to switch *vous* to *tu* (often proposed with *se tutoyer*). Spanish and Portuguese speakers switch *tú*/*usted* or *você*/*o senhor* faster or differently. Mandarin and Hindi speakers mark register lexically and miss grammar markers.
- **Teach and prove:** Scenes where the situation changes. Items: transform (register shift), scene target. One productive use = a register shift that changes at least two levers consistently, judged by LLM (D7).
- **Sources:** Gadet, F., *La variation sociale en français* [I]; Okiri map row `register-switching`, `docs/curriculum/fr.md` [V-doc].

### `argot-and-familiar-speech`
- **Form:** Familiar lexicon: *boulot*, *bagnole*, *fric*, *pognon*, *mec*, *nana*, *gosse*, *bouquin*, *flic*, *truc*, *machin*, *bouffer*, *piger*, *se marrer*, *crevé*, *bosser*; truncations *ciné*, *resto*, *appart*, *apéro*, *ado*, *prof*; suffixes *-os* (*craignos*), *-oche* (*cinoche*).
- **Use:** Understanding everyday familiar speech in films and conversation; knowing what using it says about you.
- **Pitfalls:** All learners misjudge offensiveness (*con* is stronger than learners think) and use familiar words with strangers. *Gosse* is a vulgar word in Québec [I]. English, Spanish and Portuguese speakers bring their own slang levels; Mandarin and Hindi speakers may lack the register sense. Gender of slang nouns (*une bagnole*, *un truc*).
- **Teach and prove:** Familiar ↔ standard pairs with register labels. Items: match to standard equivalent, listening from clips. Productive use = a familiar word used appropriately in a familiar Talk scene; recognition is the main target.
- **Sources:** Okiri map row `argot-and-familiar-speech` (can-do `cando.c1.listening`), `docs/curriculum/fr.md` [V-doc]; familiar lexicon [I].

### `verlan-and-youth-language`
- **Form:** Verlan reverses syllables, drops or adds a final vowel, often [ø] for monosyllables: *femme* → *meuf*, *lourd* → *relou*, *louche* → *chelou*, *fou* → *ouf*, *fête* → *teuf*, *flic* → *keuf*, *bizarre* → *zarbi*, *énervé* → *vénère*, *merci* → *cimer*, *pourri* → *ripou*; some are dated. Youth markers: *grave*, *trop* (very), *genre*, *wesh*, *chanmé*, Arabic-origin *seum*, *wallah*.
- **Use:** Recognising urban and youth speech in films, music and social media; knowing who says it and what it signals.
- **Pitfalls:** All learners use dated items as current or use youth forms out of place. Some verlan forms are ethnic labels and should not be taught as neutral. English, Spanish, Portuguese, Mandarin and Hindi speakers are equally unfamiliar with the process; Mandarin and Hindi speakers may not hear the syllable reversal.
- **Teach and prove:** Build-the-verlan exercise from the source word, then recognition in clips. Items: match to source word, choose the meaning. Productive use = a widespread verlan form (*meuf*, *relou*, *chelou*, *ouf*) used appropriately in a familiar Talk scene; recognition is the main target.
- **Sources:** Goudaillier, J.-P., *Comment tu tchatches ! Dictionnaire du français contemporain des cités* (Maisonneuve & Larose) [I]; Okiri map row `verlan-and-youth-language`, `docs/curriculum/fr.md` [V-doc].

### `strong-language-awareness`
- **Form:** The common taboo words by strength: interjections *putain*, *merde*, *bordel*; *foutre* derivatives (*s'en foutre*, *foutu*); insults *con*, *connard*, *salaud* and the strongly offensive and sexist ones; mild substitutes *mince*, *zut*, *punaise*, *purée*, *la vache*. Québec *sacres* are built on church words [I].
- **Use:** Recognising what is said and how strong it is; recognition beats use.
- **Pitfalls:** All learners underestimate how vulgar *putain* is because it is frequent. English speakers map strength from their own taboo scale. Spanish and Portuguese speakers map from *joder*/*porra* scales that do not match. Mandarin and Hindi speakers have different taboo domains and misjudge.
- **Teach and prove:** A strength scale with mild substitutes. Items: rate the strength, choose the mild substitute for a context, listening. Strong forms are recognition only; productive use = choosing an appropriate mild substitute in a scene.
- **Sources:** Okiri map row `strong-language-awareness` (can-do `cando.c1.listening`), `docs/curriculum/fr.md` [V-doc]; strength judgements [I].

### `literary-and-journalistic-register`
- **Form:** Novel: passé simple with imparfait, dialogue tags with inversion (*dit-il*), free indirect discourse (*style indirect libre*), *présent de narration*. Journalism: nominal headlines, conditional of report, reporting verbs, journalistic metonymy (*l'Hexagone* = France, *l'Élysée* = the presidency, *Matignon* = the prime minister's office, *le Quai d'Orsay* = foreign ministry, *Bercy* = finance ministry). Editorial: first person, rhetorical questions.
- **Use:** Reading and writing to the conventions of a novel, an editorial and a news report.
- **Pitfalls:** All learners miss metonymies and *style indirect libre*. English speakers expect English headline grammar. Spanish and Portuguese speakers know similar metonymy (*La Moncloa*, *o Planalto*), a positive transfer for the idea. Mandarin and Hindi speakers miss the narrative tense system.
- **Teach and prove:** Annotated genre samples (quoted from cited sources only). Items: identify the convention, match metonymy to meaning, transform (neutral → journalistic). One productive use = a short written piece using two conventions of a named genre, judged by LLM (D7).
- **Sources:** Okiri map row `literary-and-journalistic-register`, `docs/curriculum/fr.md` [V-doc]; journalistic metonymies [I].

### `absolute-participial-clauses`
- **Form:** A participle clause with its own subject: noun phrase + past participle agreeing with that noun; noun phrase + *ayant*/*étant* + participle; noun phrase + present participle. Fixed forms *cela dit*, *ceci étant*, *une fois* + participle, *sitôt* + participle. Before a noun, *étant donné*, *vu*, *excepté*, *compris*, *passé* behave as prepositions and stay invariable.
- **Use:** Formal written narrative and reports; compactness.
- **Pitfalls:** English speakers produce dangling participles (a participle whose implied subject is not the main subject), which French norms reject outside the absolute construction. Spanish and Portuguese have absolute participles (*dicho esto*, *dito isso*), a positive transfer. Mandarin and Hindi speakers need the structure and agreement from scratch. All learners forget agreement with the clause's own subject.
- **Teach and prove:** Transform a time clause into an absolute clause. Items: transform, choose-the-form (agreement), error-spotting (dangling participle). One productive use = an absolute participle clause with correct agreement in a written item.
- **Sources:** Grevisse & Goosse, *Le Bon Usage*, the absolute participle clause (*proposition participe*) and invariable *vu*, *excepté*, *étant donné* [I]; Okiri new concept (D3), `docs/curriculum-map.md` §7 C1 [V-doc].

### `wordplay-and-humour`
- **Form:** Homophone sets exploited in puns (*vers*/*verre*/*vert*/*ver*; *mer*/*mère*/*maire*; *sans*/*sang*/*cent*), *calembour*, double meanings, the *contrepèterie* (sound-swapping spoonerism, often risqué: recognition only), punning headlines in the press [I].
- **Use:** Recognising and making puns and plays on words; a large part of French humour and headline writing.
- **Pitfalls:** All learners who learnt from writing cannot hear the second meaning. English speakers expect stress-based puns. Mandarin speakers know homophone puns from their own culture, a conceptual help; Hindi, Spanish and Portuguese speakers know the idea but not the French homophone sets.
- **Teach and prove:** Homophone set, then the pun explained. Items: identify the double meaning, supply the homophone that makes the pun. One productive use = supplying the right homophone to complete a pun in a typed item.
- **Sources:** Okiri map row `wordplay-and-humour` and prerequisite `written-homophones`, `docs/curriculum/fr.md` [V-doc]; homophone sets [I].

### `synthesis-of-sources`
- **Form:** Source-reporting verbs and *selon*; comparing (*de même*, *à l'inverse*, *contrairement à*, *tous deux*); thematic organisation; nominalisation; the French *synthèse de documents* convention: neutral, no personal opinion, a thematic plan that cites the documents [I].
- **Use:** Summarising and combining several documents into one coherent account (DALF C1 includes such a task [I]).
- **Pitfalls:** All learners summarise document by document instead of by theme, insert opinions, and copy sentences. English speakers bring the English "literature review" voice. Mandarin and Hindi speakers may copy source wording more readily. Spanish and Portuguese speakers transfer the reporting verbs well.
- **Teach and prove:** Two or three short sources → one thematic plan. Items: group points by theme, choose the reporting verb, mediation task. One productive use = a synthesis paragraph that combines two sources around one theme without copying, judged by LLM (D7).
- **Sources:** France Éducation international, DALF C1 written production (synthesis) [I]; CEFR mediation through `docs/curriculum/can-do.md` (`cando.c1.mediation`) [V-doc]; Okiri new concept (D3, D9), `docs/curriculum-map.md` §7 C1 [V-doc].

### `online-tone-and-register`
- **Form:** Abbreviations (*mdr*, *ptdr*, *stp*/*svp*, *slt*, *cc*, *bjr*, *dsl*, *jsp*, *tkt*, *pk*, *bcp*), emoji, capitals as shouting, *tu* on forums and social media vs *vous* in professional channels, a cold *Cordialement* in a tense exchange [I], typographic spaces before *!* and *?*.
- **Use:** Reading intent behind online messages and matching register to platform and reader.
- **Pitfalls:** English speakers use *lol* and English abbreviations. Spanish *jaja* and Portuguese *kkkk* do not transfer (French uses *mdr*, *ptdr*, *haha*). Mandarin and Hindi speakers transfer their platform norms. All learners misread terse professional messages as hostile or friendly.
- **Teach and prove:** Message-to-intent reading, then reply. Items: choose the intent, choose the reply for a platform, Text scene. One productive use = a reply whose register fits the platform and reader, judged by LLM (D7).
- **Sources:** CEFR online interaction through `docs/curriculum/can-do.md` (`cando.c1.online`) [V-doc]; Okiri new concept (D9), `docs/curriculum-map.md` §7 C1 [V-doc]; abbreviation list [I].

### `steering-a-discussion`
- **Form:** Summarising (*récapituler*, *résumer*, *si j'ai bien compris*), weighing (*d'un côté*… *de l'autre*, *peser*), finding common ground (*s'accorder sur*), redirecting (*revenir à*, *pour en revenir à*), proposing (*proposer que* + subjunctive, *il faudrait que* + subjunctive, *et si on* + imparfait as a suggestion).
- **Use:** Weighing viewpoints, summarising and tactfully steering a group towards a conclusion.
- **Pitfalls:** All learners put *proposer que* with the indicative. English speakers steer with blunt imperatives. Spanish and Portuguese speakers transfer *proponer que*/*propor que* + subjunctive, a positive transfer. Mandarin and Hindi speakers may defer rather than steer.
- **Teach and prove:** Group Talk scenes where the learner chairs. Items: choose the steering move, scene target. One productive use = a summary followed by a redirecting proposal with the correct mood, judged by LLM (D7).
- **Sources:** CEFR mediation through `docs/curriculum/can-do.md` (`cando.c1.mediation`) [V-doc]; Okiri new concept (D9), `docs/curriculum-map.md` §7 C1 [V-doc].

### `explaining-cultural-references`
- **Form:** Explaining moves: *faire référence à*, *c'est une allusion à*, *en gros*, *vouloir dire*, comparison with the listener's culture (*c'est un peu comme*), *au second degré*; the reference content comes from `proverbs-and-references`.
- **Use:** Explaining a reference or implicit meaning and heading off a misunderstanding.
- **Pitfalls:** All learners over-explain or pick a misleading analogue. English, Spanish and Portuguese speakers often share European references and assume others do; Mandarin and Hindi speakers need analogues from their own cultures, which should be accurate. Condescension risk in tone.
- **Teach and prove:** Reference → explanation for a named audience. Items: choose the best explanation, mediation scene. One productive use = an explanation of a reference adapted to a named listener, judged by LLM (D7).
- **Sources:** CEFR mediation (`cando.c1.mediation`, `cando.c1.online`) through `docs/curriculum/can-do.md` [V-doc]; Okiri new concept (D9), `docs/curriculum-map.md` §7 C1 [V-doc].

## C2

### `regional-accents`
- **Form:** Recognition cues per area: southern France (schwa pronounced where the north drops it, nasal vowels with a consonantal nasal release, different mid-vowel distribution); Québec (affrication of /t/ and /d/ before /i/, /y/ and the glides, laxed high vowels in closed syllables, diphthongised long vowels, a back /ɑ/); Belgium (*brin*/*brun* contrast kept, more vowel length, *huit* with [w] in some speakers); Switzerland (vowel length contrasts, slower tempo); West and Central Africa (apical or trilled r, syllable timing with fewer reductions). All [I], to be checked against the reference below.
- **Use:** Following French that does not come from the news. Under D12 the feed carries no regional audio, so proving content comes from lesson audio only; the learner keeps producing standard European French.
- **Pitfalls:** All learners mistake an accent feature for a different word (Québec affricates heard as [ts], southern schwa as an extra syllable). Spanish speakers may find trilled r and syllable timing easier to follow; English, Mandarin, Hindi and Portuguese speakers have no particular advantage. Learners may imitate a regional feature in graded production, which D12 does not accept.
- **Teach and prove:** Listening pairs (standard vs regional rendering of the same word), then short regional passages. Items: listening comprehension, identify the region, dictation with the standard spelling. Recognition: one proving use = correct comprehension or transcription of a regionally accented item; pronunciation stays outside level-up (D8).
- **Sources:** Detey, S., Durand, J., Laks, B. & Lyche, C. (eds.), *Les variétés du français parlé dans l'espace francophone* (Ophrys, 2010) [I]; Okiri D8, D12 and placement M19, `docs/curriculum-map.md` §4–§5 [V-doc].

### `written-narrative-tenses`
- **Form:** Active use of the passé simple in all persons with the imparfait for background, the passé antérieur after *quand*, *lorsque*, *dès que*, *après que*, *à peine*… *que*, and the plus-que-parfait for anterior background; dialogue inside the narrative keeps spoken tenses. Irregular stems (*prit*, *mit*, *vint*, *tint*, *fit*, *dit*, *vit*, *sut*, *put*, *voulut*, *courut*, *naquit*, *mourut*).
- **Use:** Writing a literary or historical narrative consistently in the written tense system.
- **Pitfalls:** All learners build regular-looking wrong forms (\*prena, \*vena, \*mettirent, \*courit). Spanish and Portuguese speakers, used to a spoken simple past, mix the passé simple and the passé composé in one narrative. English speakers do not know which stem type a verb takes. Mandarin and Hindi speakers under-mark the background/foreground contrast.
- **Teach and prove:** Stem types by verb, then rewriting a passé composé narrative. Items: typed fill-blank of forms, transform (passé composé → passé simple narrative), error-spotting. One productive use = a short written narrative with correctly formed passé simple verbs and consistent imparfait background, judged by pattern match plus LLM (D7).
- **Sources:** Bescherelle, *La conjugaison pour tous* [I]; Grevisse & Goosse, *Le Bon Usage*, narrative tenses [I]; Okiri new concept (D1), `docs/curriculum-map.md` §7 C2 [V-doc].

### `literary-concession-and-hypothesis`
- **Form:** *Quelque* + adjective + *que* + subjunctive (*quelque* adverb, invariable); *quelque(s)* + noun + *que* + subjunctive (determiner, agrees); *quel que* + *être* subjunctive (*quel*, *quelle*, *quels*, *quelles* agreeing with the subject); *quoi que* (whatever) vs *quoique* (although); *qui que*, *où que*; *si* + adjective + *que* + subjunctive; *pour* + adjective + *que* (literary); *tout* + adjective + *que* + indicative (subjunctive also found). Hypothetical inversion with the conditional or imperfect subjunctive (*dût-il*, *fût-ce*, *serait-il*: "even if"), pluperfect subjunctive in *si* clauses (*s'il eût su*), *n'eût été* (had it not been for).
- **Use:** Formal writing, literature, speeches; recognition first, controlled production in formal writing.
- **Pitfalls:** All learners confuse *quoi que* and *quoique*, and *quel que* and *quelque*. Spanish (*por muy* + adjective + *que*, *por más que* + subjunctive) and Portuguese (*por mais que*) speakers have a parallel structure, a positive transfer for the mood. English, Mandarin and Hindi speakers need the forms from scratch.
- **Teach and prove:** One pattern at a time, with agreement rules. Items: choose-the-form (*quoique*/*quoi que*, *quelque*/*quel que*), typed fill-blank with agreement, recognition of inverted hypotheticals. One productive use = a correctly agreed concessive (*quel que*, *quelque*… *que*) with the subjunctive in a written item.
- **Sources:** Grevisse & Goosse, *Le Bon Usage*, concessive subordinates and *quelque*/*quel que* [I]; Okiri new concept (D1), `docs/curriculum-map.md` §7 C2 [V-doc].

### `nominal-style`
- **Form:** Verbless sentences and noun-heavy phrasing: nominalised verb + *de* + agent or patient, prepositions replacing clauses (*lors de*, *après*, *en raison de*, *suite à*, which normative sources criticise [I], *en vue de*), adjectives replacing relative clauses; headline structures (noun + participle, noun + prepositional phrase); the verbless sentence for literary effect.
- **Use:** Headlines, notes, minutes and formal reports, and a deliberate stylistic effect in prose.
- **Pitfalls:** English speakers build noun-noun compounds, impossible in French (French links with *de*, *à*, *en*, *pour*). All learners stack *de* chains that become ambiguous. Mandarin speakers transfer nominal chains without the prepositions. Spanish and Portuguese speakers transfer the prepositional linking well. Hindi speakers use genitive chains with *kā*, a partial help.
- **Teach and prove:** Clause → noun phrase transformation, then headline writing. Items: transform, choose the linking preposition, rewrite a note as a headline. One productive use = a correct nominal rewrite of a clause (noun, gender, linking preposition) in a written item.
- **Sources:** Riegel, Pellat & Rioul, *Grammaire méthodique du français*, verbless sentences (*phrase nominale*) [I]; Académie française, *Dire, ne pas dire*, on *suite à* [I]; Okiri new concept (D1), `docs/curriculum-map.md` §7 C2 [V-doc].

### `connotation-and-nuance`
- **Form:** Pejorative suffixes *-ard* (*chauffard*, *vantard*), *-asse* (*fadasse*), *-âtre* (*rougeâtre*, *bellâtre*), *-aille* (*marmaille*), *-ailler*, *-oter* (*vivoter*); evaluative pairs *mince*/*maigre*, *tenace*/*têtu*, *économe*/*avare*, *parfum*/*odeur*/*puanteur*; *individu* (often pejorative); dated or ironic items. Bands from 5,001 to beyond 12,000.
- **Use:** Choosing near-synonyms by social and emotional charge, and reading an author's slant.
- **Pitfalls:** English speakers read *individu* as neutral "individual". Spanish (*individuo*) and Portuguese (*indivíduo*) speakers know the pejorative tone, a positive transfer, but over-generalise their productive diminutives (*-ito*, *-inho*); French *-et*/*-ette* are mostly lexicalised and not productive. Mandarin and Hindi speakers lack the suffix cues.
- **Teach and prove:** Scales from appreciative to pejorative. Items: rank by connotation, choose the word for a stance, transform (neutral → pejorative or appreciative). One productive use = a word chosen for its connotation to match a given stance.
- **Sources:** Riegel, Pellat & Rioul, *Grammaire méthodique du français*, evaluative suffixes [I]; `docs/vocabulary-frequency-plan.md` §3.7 [V-doc]; Okiri new concept (D1), `docs/curriculum-map.md` §7 C2 [V-doc].

### `rare-and-literary-lexicon`
- **Form:** The C2-owned band 8,001–12,000 and beyond in its literary slice: defective and archaic verbs (*choir*, *gésir*, *seoir*, *ouïr*, *quérir*), adverbs *naguère* (not long ago), *jadis* (long ago), *céans*, *nonobstant*, determiners *maint*, *moult* (often ironic), literary adjectives and nouns met in demanding reading.
- **Use:** Recognised in reading rather than produced, as the map states.
- **Pitfalls:** All learners confuse *naguère* and *jadis* (native writers too). English speakers over-trust cognates of rare Latinate words. Spanish and Portuguese speakers recognise many Latinate items, a positive transfer, with false friends. Mandarin and Hindi speakers rely on context and need gloss support.
- **Teach and prove:** Reading with tap-to-gloss. Items: choose the meaning, match synonyms. Recognition: one proving use = correct meaning of a rare word in context (the map describes it as recognised rather than produced). Interim productive slice until the owner decides on `recognitionOnlyIds` (map judgement call 11): choosing the literary word that fits a given register in a writing item.
- **Sources:** `docs/vocabulary-frequency-plan.md` §3.7 (band 8,001–12,000, proposed) [V-doc]; Okiri new concept (D1), `docs/curriculum-map.md` §7 C2 [V-doc]; word list [I].

### `prosody-for-precision`
- **Form:** Focus by emphatic stress combined with syntax (clefts preferred), contrastive emphasis, lowered pitch and faster tempo for parentheticals, pauses and rhythm-group boundaries that disambiguate attachment, list intonation (rising continuation, final fall).
- **Use:** Making finer points of meaning clear in speech, so that listeners notice and remember key points (C2 speaking descriptor).
- **Pitfalls:** English speakers shift lexical stress for contrast instead of using a cleft or emphatic stress. Mandarin speakers keep lexical tones; Hindi speakers transfer their focus prosody. Spanish and Portuguese speakers transfer phrase-final stress patterns reasonably [I]. Transcript matching cannot score prosody (D8).
- **Teach and prove:** Listening to minimal prosodic contrasts, then imitation. Items: choose the meaning from the contour, Say-it practice (not graded). Proving use = identifying the intended meaning from prosody in listening; production is practice only (D8).
- **Sources:** Delattre (1966), "Les dix intonations de base du français" [I]; Okiri D8, `docs/curriculum-map.md` §4 [V-doc]; Okiri new concept (D1), `docs/curriculum-map.md` §7 C2 [V-doc].

### `fine-modification`
- **Form:** Degree adverbs (*quasi*, *guère*, *à peine*, *tout à fait*, *pleinement*, *plutôt*, *assez*, *quelque peu*, *relativement*, *foncièrement*, *nettement*, *sensiblement*); limiting clauses (*dans la mesure où*, *pour autant que* + subjunctive, *du moins*, *en tout cas*, *tant que*, *sauf*, *hormis*); epistemic modals (*devoir* = must be, *il se peut que*, *vraisemblablement*, *a priori*).
- **Use:** Pinning a claim down exactly in speech and writing.
- **Pitfalls:** English speakers read *sensiblement* as "sensibly" (it means noticeably or approximately); Spanish *sensiblemente* is close, a positive transfer. *Assez* means both "fairly" and "enough". All learners use *pour autant que* with the indicative. Mandarin and Hindi speakers use fewer graded adverbs and may over- or under-modify.
- **Teach and prove:** Scales of degree and scope. Items: choose the modifier for a precise meaning, transform (tighten a claim), typed fill-blank with mood. One productive use = a modifier or limiting clause that correctly narrows a claim, judged by LLM (D7).
- **Sources:** Riegel, Pellat & Rioul, *Grammaire méthodique du français*, degree adverbs and modalisation [I]; Okiri new concept (D1), `docs/curriculum-map.md` §7 C2 [V-doc].

### `genre-conventions`
- **Form:** The French genres and their parts: *dissertation* (introduction with *amorce*, *problématique*, *annonce du plan*; two or three parts with transitions; conclusion with *bilan* and *ouverture*), *commentaire de texte*, *compte rendu*, *critique*, *rapport*, *synthèse*, *lettre formelle* (sender top left, addressee right, place and date, *Objet*, salutation, closing formula), *lettre de motivation* [I].
- **Use:** Writing each genre to its conventions; summaries and reviews of professional or literary works (C2 writing).
- **Pitfalls:** English speakers bring the five-paragraph essay and thesis-first structure. Spanish and Portuguese speakers know similar academic conventions, a partial help. Mandarin and Hindi speakers bring their own essay conventions that differ in where the thesis sits [I]. All learners omit the *problématique* and the announced plan.
- **Teach and prove:** Genre skeletons with labelled parts (no invented model texts in the notes). Items: order the parts, identify the genre, write a section to the convention. One productive use = a piece with the required parts of a named genre in order, judged by LLM (D7).
- **Sources:** French school and DALF writing conventions [I]; Okiri new concept (D1), `docs/curriculum-map.md` §7 C2 [V-doc].

### `self-repair-and-restructuring`
- **Form:** Repair markers *enfin*, *je veux dire*, *ou plutôt*, *disons*, *comment dire*, *en fait*, *bref*, *c'est-à-dire*; restructuring by switching to dislocation or a cleft, turning a noun into a clause or the reverse, circumlocution with *une espèce de*, *un truc qui*, *le machin*; the French hesitation filler *euh* [ø].
- **Use:** Backtracking and rebuilding a sentence so smoothly that listeners hardly notice (C2 interaction).
- **Pitfalls:** English speakers use *um*/*uh*, which sound foreign; Mandarin speakers use *nàge*; Hindi speakers *matlab*; Spanish *este* and Portuguese *tipo*/*né* likewise transfer. All learners restart from scratch or switch language instead of restructuring.
- **Teach and prove:** Scenes with planted difficulties (a missing word, a wrong start). Items: choose the repair move, scene target. One productive use = a mid-utterance repair with a French marker and a restructured continuation, judged by LLM (D7).
- **Sources:** CEFR C2 interaction descriptor through `docs/curriculum-map.md` §7 C2 and `docs/curriculum/can-do.md` [V-doc]; filler inventory [I].

### `allusion-and-wordplay`
- **Form:** *Détournement* of set phrases, proverbs and titles; allusions to films, songs, literature and history; *contrepèterie* (recognition only); punning headlines and advertising.
- **Use:** Catching and making allusions and jokes that rely on shared references; satire, comedy and the press.
- **Pitfalls:** All learners miss twisted set phrases because they do not know the original. English, Spanish and Portuguese speakers share some European references; Mandarin and Hindi speakers share fewer. Literal translation destroys the play.
- **Teach and prove:** Original → twisted version, explained. Items: identify the original, explain the twist, complete a twist. One productive use = completing a twisted set phrase so that the play works, in a typed item; otherwise recognition.
- **Sources:** Okiri new concept (D1) and prerequisites `wordplay-and-humour`, `proverbs-and-references`, `docs/curriculum-map.md` §7 C2 [V-doc]; examples to be quoted from cited media only [I].

### `social-meaning-of-variation`
- **Form:** Variables that carry social meaning: *ne* retention, optional liaisons (more in formal, older and educated speech) [I], schwa, the receding *patte*/*pâte* /a/–/ɑ/ and *brin*/*brun* contrasts (largely merged in Paris) [I], *on* vs *nous*, question forms, verlan and youth vocabulary, dated slang, regional and *banlieue* accents.
- **Use:** Hearing what word choice, grammar and pronunciation signal about a speaker's age, background and attitude, without turning observations into judgements.
- **Pitfalls:** All learners read stereotypes into variation or take one feature as a fixed identity marker. English, Spanish and Portuguese speakers map their own class and region cues. Mandarin and Hindi speakers map honorific and dialect cues that do not transfer. Teaching must describe, not rank speakers.
- **Teach and prove:** Paired clips with features labelled. Items: identify the feature, choose what it signals (with "can't tell" allowed). Proving use = correct identification of a variable and its typical social meaning in listening.
- **Sources:** Gadet, F., *La variation sociale en français* (Ophrys) [I]; Okiri new concept (D1), `docs/curriculum-map.md` §7 C2 [V-doc].

### `institutional-and-diplomatic-register`
- **Form:** Formulas built on *avoir l'honneur de*, *savoir gré*, *prendre acte*, *se féliciter de*, *déplorer*, *condamner fermement*, *appeler à*, *exprimer sa préoccupation*, *réaffirmer*, *dans un esprit de*; euphemisms (*plan de sauvegarde de l'emploi* for layoffs, *demandeur d'emploi*, *personne en situation de handicap*) [I]; protocol titles (*Monsieur le Président*, *Madame la Ministre*, *Excellence*); the *note verbale* in the third person [I].
- **Use:** Reading and writing official speeches, institutional statements and diplomatic letters, euphemism included.
- **Pitfalls:** All learners take euphemisms at face value. English speakers read *se féliciter de* as self-praise (it means "welcome, be pleased about"). Spanish and Portuguese speakers transfer much of the formula stock (*felicitarse*, *congratular-se*), a positive transfer. Mandarin and Hindi speakers know their own official registers but not the French formulas.
- **Teach and prove:** Statement analysis (what is said vs meant). Items: decode the euphemism, choose the formula, write a short institutional statement. One productive use = an official formula used correctly in a written statement, judged by LLM (D7).
- **Sources:** Okiri new concept (D1), prerequisites `administrative-french`, `impersonal-soutenu`, `docs/curriculum-map.md` §7 C2 [V-doc]; formulas and euphemisms [I].

### `explaining-how-a-text-works`
- **Form:** Analytical metalanguage: *le ton*, *le registre*, *la tonalité* (*ironique*, *polémique*, *lyrique*, *satirique*), *le point de vue*, *le champ lexical*, *la connotation*, *l'implicite*, *le sous-entendu*, *le présupposé*, *la modalisation*, distancing quotation marks, *la litote*, *l'euphémisme*, *l'antiphrase*, *l'hyperbole*; verbs *souligner*, *insinuer*, *suggérer*, *laisser entendre*, *minimiser*, *dramatiser*.
- **Use:** Explaining how a text presents its facts and arguments, including slant, register, understatement and irony (C2 mediation).
- **Pitfalls:** English speakers misuse *prétendre* and *suggérer* nuances. Spanish and Portuguese speakers share much of the metalanguage through school traditions, a positive transfer. Mandarin and Hindi speakers know analysis traditions with different categories. All learners paraphrase content instead of analysing technique.
- **Teach and prove:** Short cited texts (quoted only from sources) with guided analysis. Items: identify the device, choose the right metalanguage term, mediation task. One productive use = an explanation that names a device and its effect in a cited text, judged by LLM (D7).
- **Sources:** French *commentaire de texte* tradition [I]; CEFR mediation through `docs/curriculum/can-do.md` (`cando.c2.mediation`) [V-doc]; Okiri new concept (D1, D9), `docs/curriculum-map.md` §7 C2 [V-doc].

### `building-consensus`
- **Form:** Drawing out reasoning (*expliquer*, *justifier*, *préciser*), summarising and evaluating (*recevable*, *mériter réflexion*), finding agreement (*s'accorder sur*, *point de convergence*), proposing compromise (*envisager*, *compromis*, *terrain d'entente*, *faire un pas vers*), checking agreement (*convenir à*); *proposer que*, *il faudrait que* + subjunctive.
- **Use:** Guiding a discussion of complex, abstract topics towards agreement (C2 mediation).
- **Pitfalls:** All learners force consensus too early or with blunt imperatives. English speakers over-use *d'accord* as a filler. Spanish and Portuguese speakers transfer the subjunctive after *proponer*/*propor*, a positive transfer. Mandarin and Hindi speakers may prefer indirect consensus moves that French participants read as vague [I].
- **Teach and prove:** Multi-party scenes with conflicting AI participants. Items: choose the move, scene target. One productive use = a summary that links two contributions and proposes a compromise with the correct mood, judged by LLM (D7).
- **Sources:** CEFR mediation through `docs/curriculum/can-do.md` (`cando.c2.mediation`) [V-doc]; Okiri new concept (D1, D9), `docs/curriculum-map.md` §7 C2 [V-doc].

### `cross-cultural-mediation`
- **Form:** Explaining norms (*la bise*, *le tutoiement*, greeting on entering a shop, meal times) [I]; reframing; avoiding stereotypes with hedges; explaining culturally loaded words as descriptions, not equivalents (*laïcité*, *terroir*, *la rentrée*, *système D*).
- **Use:** Mediating between French speakers and people from another community, allowing for sociocultural and sociolinguistic differences.
- **Pitfalls:** All learners give one-word equivalents (*laïcité* = secularism) that mislead. English, Spanish and Portuguese speakers assume European norms are shared; Mandarin and Hindi speakers face larger norm gaps (address, directness, hospitality) and should mediate them explicitly. Stereotyping in either direction.
- **Teach and prove:** Scenes with a French speaker and a speaker of the learner's language. Items: choose the explanation, mediation scene. One productive use = an explanation of a norm or loaded word adapted to the other party, judged by LLM (D7).
- **Sources:** CEFR mediation through `docs/curriculum/can-do.md` (`cando.c2.mediation`) [V-doc]; Okiri new concept (D1, D9), `docs/curriculum-map.md` §7 C2 [V-doc].

### `managing-online-friction`
- **Form:** De-escalation moves (*clarifier*, *préciser*, *ne pas être l'intention*, apologising for a misunderstanding with *désolé si*), redirection (*revenir au sujet*), moderation (*rester courtois*, *nétiquette*), group redrafting in shared documents (*reformuler*, *proposer une version*, *mode révision*, *commentaire*); *comprendre que* + subjunctive when acknowledging feelings.
- **Use:** Anticipating and defusing misunderstandings, friction and emotional reactions online, and guiding a group's redrafting.
- **Pitfalls:** All learners use irony that cannot be read online and capitals that read as shouting. A switch from *vous* to *tu* (or back) can escalate. English speakers transfer "per my last email" coldness to *Cordialement* without knowing its tone. Spanish and Portuguese speakers transfer warmth markers that may read as over-familiar in professional French [I]. Mandarin and Hindi speakers may avoid confrontation and leave friction unaddressed.
- **Teach and prove:** Thread scenarios with a rising conflict. Items: choose the de-escalating reply, Text scene. One productive use = a reply that acknowledges, clarifies and redirects in a fitting register, judged by LLM (D7).
- **Sources:** CEFR online interaction through `docs/curriculum/can-do.md` (`cando.c2.online`) [V-doc]; Okiri new concept (D1, D9), `docs/curriculum-map.md` §7 C2 [V-doc].
