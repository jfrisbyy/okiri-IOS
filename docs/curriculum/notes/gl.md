# Galician (gl): grammar and usage notes

```gate
language: gl
concepts: 202
written_by: workflow notes agents, 2026-12-09
```

This file holds one grammar and usage entry per concept of the Galician map
(`docs/curriculum/gl.md`), in map order and grouped by level, in the format of
`docs/languages/STANDARD.md` §2.2: Form, Use, Pitfalls (with the native languages en, es, zh-Hans,
hi, pt-BR and fr in mind), Teach and prove, and Sources. It was written by AI notes agents on
9 December 2026 from the RAG/ILG *Normas ortográficas e morfolóxicas do idioma galego* (2003
revision, "Normas"), the standard grammars (Álvarez and Xove, *Gramática da lingua galega*, 2002;
Freixeiro Mato, *Gramática da lingua galega* I–IV; "GLG Gramática"), Galician Wikipedia pages on
the inflected infinitive and the future subjunctive, the map ("map") and the readiness brief
`docs/languages/gl.md` ("brief"). Every factual claim carries an evidence tag: [V] verified today
with the source named, [V-doc] taken from an Okiri doc, [V-att] attested in a named corpus, [I] the
writer's own knowledge, not verified. No native speaker has checked this file; [I] claims should be
reviewed before they are treated as settled. Target-language material is limited to labels,
morphemes, function words and single forms; there are no invented example sentences.

**Review resolution, 2026-12-09** (`docs/curriculum/reviews/gl.md`). Findings of two independent AI
reviews were applied here. Where an entry's Pitfalls name no issue for a native language (often
hi or fr), no specific transfer issue is known for that group [I]; this is a statement, not an
oversight. Frequency bands in vocabulary Forms follow `docs/curriculum/frequency/gl.md`
§Lessons and feed [V-doc].

## A1

### `noun-gender`
- **Form:** Two genders, masculine and feminine, shown on the article (o, a; un, unha). Tendencies: -o masculine, -a feminine; feminine -axe nouns (viaxe, paisaxe, mensaxe), masculine -ume nouns (lume, costume, legume), feminine learned -se and -ite nouns (crise, análise, hepatite). Words in -e and in consonants must be learnt with the article.
- **Use:** Gender drives the article, the contractions (do, da; no, na), adjectives, possessives and object pronouns, so every noun is taught with its article from the first lesson.
- **Pitfalls:** Spanish speakers carry Spanish gender across: o leite, o sal, o nariz, o costume, o cume (masculine in Galician) and a árbore, a cor, a dor, a ponte, a orde, a viaxe (feminine in Galician) against the opposite Spanish gender. Portuguese speakers mostly transfer well but meet the same -axe/-agem split (Galician feminine, Portuguese -agem also feminine, a positive transfer). English and Chinese speakers have no grammatical gender and leave the article out or default to o; Hindi speakers have two genders that do not map.
- **Teach and prove:** Noun plus article cards, choose-the-article, then typed fill-blank with the article or a contraction. One productive use: the correct article (or contraction) typed or said with a noun not shown with its article in the prompt.
- **Sources:** Normas §9.5, §9.6, §9.13 (the -se, -ite, -axe and -ume endings) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; the gender of each listed noun and the Spanish contrasts [I]; contrast notes in `docs/curriculum/gl.md` §5 [V-doc].

### `plural-formation`
- **Form:** -s after a vowel or diphthong (mesa, mesas; lei, leis) and after -n (can, cans; irmán, irmáns); -es after -r and -z (mar, mares; luz, luces) and after stressed -s (compás, compases); unstressed -s and -x words do not change (lapis, martes, xoves, mércores; also luns); -l: monosyllables add -es (sol, soles), stressed polysyllables change -l to -is (animal, animais; papel, papeis; azul, azuis; civil, civís), unstressed -l words add -es (difícil, difíciles), and -bel gives -beis.
- **Use:** Needed for every count noun and adjective from A1; the -l plurals and the -ns plural are the Galician-specific forms.
- **Pitfalls:** Spanish speakers write the Spanish -nes plural (*canciones for cancións, *irmanes for irmáns) and -les (*animales for animais, *papeles for papeis). Portuguese speakers write -ões, -ães or -ns with Portuguese vowels, and -éis (papéis) with an accent the Galician norm does not use. English and Chinese speakers forget plural agreement on the article and adjective.
- **Teach and prove:** Choose-the-plural and transform (singular to plural) on known nouns, grouped by ending. One productive use: a correct plural typed for a noun ending in -n, -l or -r that was given only in the singular.
- **Sources:** Normas §11.1–§11.5 (formation of the plural) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; learner errors [I].

### `definite-articles`
- **Form:** o, a, os, as. The variant lo, la, los, las is obligatory after por (polo, pola) and after the adverb u; after an infinitive or verb form ending in -r or -s, and after the pronouns nos, vos, lles, the norm allows writing the variant (with a hyphen) and says the lo/la pronunciation is the only recommended one even when the plain form is written. The norm also allows writing the variant (b) after the tonic nós and vós followed by a number (nó-los dous) and (c) after ambos, entrambos, todos, the preposition tras and the conjunction mais (tódolos, ámbalas, tralos, e mailo) [V, Normas §14.1.1]; these are recognition items, and tódolos and ámbolos are frequent in texts.
- **Use:** The article is used much as in Spanish (with general nouns, days, body parts), and also before possessives (`possessives-with-article`) and, in speech, before first names (`article-before-names`, A2).
- **Pitfalls:** Spanish speakers write el and la for o and a, and lo as a neuter article (Galician uses o for that). Portuguese speakers transfer o, a well. English speakers leave out the article with general nouns; Chinese and Hindi speakers omit it altogether. Learners who see the hyphenated lo, la forms in older texts may think they are required; they are optional in writing.
- **Teach and prove:** Choose-the-article, typed fill-blank, and listening items where the lo/la form after -r or -s is heard. Production target: the plain forms o, a, os, as; the lo/la variant is recognition only except in polo and pola. One productive use: a correct article typed with a noun of known gender.
- **Sources:** Normas §14.1.1 (forms and the lo, la variant) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; spoken frequency of the variant [I].

### `article-contractions`
- **Form:** a + o = ao or ó, a + a = á, a + os = aos or ós, a + as = ás; con + article = co, coa, cos, coas; de = do, da, dos, das; en = no, na, nos, nas; por = polo, pola, polos, polas. With the indefinite: cun, cunha, cuns, cunhas; dun, dunha; nun, nunha. Written as one word. The preposition does not contract when it does not govern the noun (before the subject of an inflected infinitive). The comparative ca also meets the article: có, cá, cós, cás or ca o, ca a (taught in `comparatives-superlatives`; Normas §14.1.2.2) [V].
- **Use:** Obligatory, in almost every sentence; town names with an article contract too (da Coruña, ao Carballiño). Both spellings ao and ó are accepted and both are pronounced as an open o.
- **Pitfalls:** Spanish speakers write con el, con la, en el, en la, a la, de la (no contraction exists in Spanish for those) and confuse á (contraction) with a (preposition or article). Portuguese speakers write com o, com a, num, numa, pelo, pela. English, Chinese and Hindi speakers find the fused forms hard to segment when listening.
- **Teach and prove:** Build-the-contraction tiles, choose-the-form, then typed fill-blank inside a phrase, and listening segmentation. One productive use: a correct contraction typed or said where the preposition and article are not both given.
- **Sources:** Normas §14.1.2.1 and §14.2.2 (contractions with the definite and indefinite article) and §2.7.1 (á, ó, co, do, no in the diacritic list), §14.1.2.2 (có, cá) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; `docs/curriculum/gl.md` §5 [V-doc]; learner errors by native language [I].

### `indefinite-articles`
- **Form:** un, unha, uns, unhas; nh in unha is the velar nasal (`nh-velar-nasal`). Contractions cun, dun, nun and their forms (`article-contractions`). No article for an unqualified job, nationality or religion after ser.
- **Use:** First mention, one of a kind; uns and unhas also mean some or about (with numbers).
- **Pitfalls:** Spanish speakers write una for unha. Portuguese speakers write uma and umas. English speakers add the article before a job after ser ("a teacher"). Chinese speakers omit it, or use un as a number everywhere.
- **Teach and prove:** Choose-the-article and typed fill-blank, contrasted with o and a in pair items. One productive use: unha typed correctly before a feminine noun, or the article correctly left out before a job.
- **Sources:** Normas §14.2.1 (forms) and §14.2.2 (contractions) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; no article before jobs [I].

### `subject-pronouns`
- **Form:** eu, ti, el, ela, nós, vós, eles, elas; the courtesy forms vostede and vostedes take a third person verb. The longer nosoutros, vosoutros are also standard.
- **Use:** Mostly left out (`subject-pronoun-dropping`); used for contrast, emphasis and after prepositions in the tonic set (min, ti, el; comigo, contigo, connosco, convosco). The register choice is in `ti-vostede-vos`.
- **Pitfalls:** Spanish speakers write yo, tú, nosotros, usted; tu without an accent is not Galician (the form is ti). Portuguese speakers write tu, você, nós with Portuguese spelling, and ele. French speakers use the pronoun on every verb.
- **Teach and prove:** Matching pronoun to person, then choose-the-pronoun with verb forms. One productive use: the correct pronoun typed in a contrastive slot or after a preposition (con + ti = contigo).
- **Sources:** Normas §15.1.1 (tonic series, courtesy forms, contigo, connosco) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; learner errors by native language [I].

### `present-regular`
- **Form:** Three conjugations: -ar (ando, andas, anda, andamos, andades, andan), -er (varro, varres, varre, varremos, varredes, varren), -ir (parto, partes, parte, partimos, partides, parten). The second person plural ends in -ades, -edes, -ides. In -er verbs with e or o in the stem, the stressed vowel is open in the second and third persons singular and the third plural (bebes, comes) and closed elsewhere (bebo, como); this is not written. Some -ir verbs alternate the stem vowel in the present (Normas §17.2.5.2) [V]: e to i where the root is stressed and in the whole present subjunctive (advertir: advirto, advirtes; also pedir, repetir, vestir); a triple pattern in servir, sentir, mentir, seguir (sirvo, serves, serve); and u to open o in the 2nd and 3rd singular and 3rd plural in fuxir, subir, cubrir, durmir, sufrir and others (fuxo, foxes, foxe, foxen; subo, sobes, sobe).
- **Use:** Present facts, habits and, with a time word, the near future.
- **Pitfalls:** Spanish speakers produce *sube for sobe and *siento for sinto [I], and -áis, -éis, -ís for the vós form (Galician -ades, -edes, -ides) and Spanish stem changes (*quiero, *puedo, *duermo; Galician quero, podo, durmo). English, Chinese and Hindi speakers drop endings or overuse the infinitive. Everyone ignores the unwritten vowel opening; it is feedback, not a grading point.
- **Teach and prove:** Paradigm tables for recognition, then choose-the-form and typed fill-blank by person, then Say-it. Include at least one typed fill-blank on an alternating -ir verb (subir, sentir, servir). One productive use: a correctly inflected present form for a person other than the one shown.
- **Sources:** Normas §17.1 (regular paradigms) §17.2.5.1 (open and closed stem vowels in -er verbs) and §17.2.5.2 (vowel alternation in -ir verbs: advertir, servir, fuxir) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; the durmo form [I].

### `subject-pronoun-dropping`
- **Form:** No new forms: the verb ending identifies the subject, so eu, ti and nós are normally absent.
- **Use:** The pronoun is added only for contrast, emphasis, or to avoid ambiguity in third person forms; vostede is used more often than other pronouns, for politeness.
- **Pitfalls:** English, French and Chinese speakers put a pronoun before every verb, which sounds insistent. Spanish and Portuguese speakers transfer the pattern well (Brazilian speakers less so, since spoken Brazilian Portuguese uses pronouns more often [I]).
- **Teach and prove:** Translate items marked for no pronoun, and Say-it prompts; contrast items where the pronoun is required. One productive use: a sentence produced with a correct verb form and no redundant pronoun.
- **Sources:** Álvarez and Xove, *Gramática da lingua galega*, chapter on personal pronouns [I]; Brazilian usage [I].

### `irregular-present-frequent`
- **Form:** ser: son, es, é, somos, sodes, son. estar: estou, estás, está, estamos, estades, están. ter: teño, tes, ten, temos, tendes or tedes, teñen. ir: vou, vas, vai, imos, ides, van. facer: fago, fas, fai, facemos, facedes, fan. dicir: digo, dis, di, dicimos, dicides, din. poder: podo, podes, pode. querer: quero, queres, quere. saber: sei, sabes, sabe. vir: veño, vés, vén, vimos, vindes or vides, veñen. dar: dou, dás, dá, damos, dades, dan. ver: vexo, ves, ve, vemos, vedes, ven. poñer (also pór): poño, pos, pon, poñemos, poñedes, poñen. ver and poñer are far more frequent than dar (ver rank 94, vexo 339, ves 363, pon 692, poñer 779, against dou 1,328) [V computed 2026-12-09 from gl_full.txt, frequency/gl.md].
- **Use:** These verbs carry most A1 sentences; taught in frequency order (ser, estar, ter, ir, facer first).
- **Pitfalls:** Spanish speakers say *soy (Galician son, the same form as the third plural), *vamos for imos, *hago, *tengo, *vengo, *estoy, *veo for vexo, *pongo for poño. Portuguese speakers say sou, vamos, faço, tenho, venho. Learners confuse vén (comes) with ven (sees), and vimos (we come) with vimos (we saw).
- **Teach and prove:** One verb at a time, choose-the-form then typed fill-blank; a mixed review drill. One productive use: a correct irregular form typed or said for a person not shown.
- **Sources:** Normas §17.3.4, §17.3.5, §17.3.7, §17.3.8, §17.3.10, §17.3.15, §17.3.18, §17.3.21, §17.3.23, §17.3.24, §17.3.28, §17.3.16 (poñer), §17.3.27 (ver) (irregular paradigms) and §2.7.1 (vén, ven) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; frequency order [I, to be confirmed by the frequency plan].

### `ser-vs-estar`
- **Form:** ser (son, es, é) and estar (estou, estás, está).
- **Use:** ser for identity, origin, profession, time, material and lasting characteristics; estar for location of a known thing or person and for current states. The distribution is close to Spanish.
- **Pitfalls:** English, Chinese and Hindi speakers have one verb and pick at random. French speakers over-use ser. Spanish speakers transfer the contrast well but carry Spanish forms (*soy, *estoy). Location of events uses ser in Spanish and Galician alike [I].
- **Teach and prove:** Choose ser or estar in contexts, then transform and typed fill-blank, then a scene target (describe yourself and where you are). One productive use: a correct choice and form of ser or estar where both were offered.
- **Sources:** Álvarez and Xove, *Gramática*, chapter on copulative verbs [I]; forms: Normas §17.3.7 and §17.3.23 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101].

### `hai-existential`
- **Form:** hai (from haber, third person form ha or hai) for there is and there are, invariable; past había, houbo.
- **Use:** hai introduces something new or unknown (with un, unha, a number or no article); estar locates something already known (with o, a).
- **Pitfalls:** Spanish speakers write hay; Portuguese speakers use tem or há; English speakers pluralise it. Learners of all groups use hai with the definite article where estar is needed.
- **Teach and prove:** Choose hai or está/están with a picture, then typed fill-blank. One productive use: hai or estar chosen and typed correctly according to the article.
- **Sources:** Normas §17.3.9 (haber: ha, hai) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; the hai/estar contrast [I].

### `ter-expressions`
- **Form:** ter (teño, tes, ten) plus a noun: fame, sede, calor, frío, medo, sono, présa; ter plus number plus anos for age.
- **Use:** Possession and physical or emotional states that English expresses with be.
- **Pitfalls:** English speakers say ser or estar plus adjective (hungry, cold, afraid). French speakers transfer avoir well. Spanish speakers write tengo for teño and hambre for fame. Portuguese speakers may use estar com.
- **Teach and prove:** Picture matching, choose-the-verb, typed fill-blank with teño or ten. One productive use: a ter expression produced for a state shown only as a picture or English gloss.
- **Sources:** Forms of ter: Normas §17.3.24 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; présa: Normas §2.7.1 [V, same source]; the expressions and nouns [I].

### `querer-poder-infinitive`
- **Form:** A conjugated modal or volition verb plus a bare infinitive: querer, poder, saber (know how), necesitar, preferir, deber.
- **Use:** Wanting, ability, permission and need; the core of requests and plans at A1.
- **Pitfalls:** English speakers insert a preposition (to). Spanish speakers use quiero, puedo forms (Galician quero, podo). Learners conjugate both verbs.
- **Teach and prove:** Choose-the-form and typed fill-blank with two slots (modal plus infinitive). One productive use: a correctly conjugated modal plus infinitive in a request or plan.
- **Sources:** Forms: Normas §17.3.15, §17.3.18 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; construction [I].

### `ir-future-without-a`
- **Form:** Present of ir (vou, vas, vai, imos, ides, van) directly followed by an infinitive, with no preposition.
- **Use:** The everyday way to speak of plans and the future in speech; the synthetic future (`future-simple`, A2) is more written.
- **Pitfalls:** Spanish speakers insert a (the Spanish ir a pattern) and use vamos for imos. French speakers transfer aller plus infinitive well. English speakers translate going to with a preposition.
- **Teach and prove:** Error-spotting (remove the extra a), choose-the-form, typed fill-blank, Say-it about weekend plans. One productive use: a plan produced with a correct form of ir plus infinitive and no a.
- **Sources:** Forms of ir: Normas §17.3.10 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; absence of a in the standard and in speech [I]; `docs/curriculum/gl.md` A1 placement note [V-doc].

### `estar-a-progressive`
- **Form:** estar (estou, estás, está) plus a plus infinitive. estar plus gerund (-ando, -endo, -indo) is also heard and is recognised.
- **Use:** An action in progress now, or a temporary ongoing activity; the most frequent progressive in Galician speech.
- **Pitfalls:** Spanish speakers use only estar plus gerund; it is not wrong, but the a plus infinitive form is the target. Brazilian Portuguese speakers use the gerund (the a form is European Portuguese). English speakers overuse the progressive for habits.
- **Teach and prove:** Picture description, choose between present and progressive, typed fill-blank with estar a. One productive use: a correct estar a plus infinitive for an action shown in progress.
- **Sources:** Álvarez and Xove, *Gramática*, chapter on verbal periphrases [I]; frequency relative to the gerund form [I, to be checked against CORILGA]; gerund forms Normas §17.1 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101].

### `preterite-frequent`
- **Form:** Fixed simple past forms of the commonest verbs, first and third person first: fun, foi (ser and ir); estiven, estivo; tiven, tivo; fixen, fixo; dixen, dixo; vin, viu (ver).
- **Use:** Finished events, including today and recent ones: Galician has no compound perfect to use instead (`past-without-perfect`, A2). Enough for a short post about what you did.
- **Pitfalls:** Spanish speakers use he ido, he hecho (no such tense in Galician) and Spanish forms fui, hice, tuve. French speakers reach for the passé composé. English speakers use a perfect for recent events.
- **Teach and prove:** Chunks first (recognition in clips), then choose-the-form and typed fill-blank in first and third person. One productive use: a correct preterite form of one of these verbs in a sentence about a past event.
- **Sources:** Normas §17.3.7, §17.3.8, §17.3.5, §17.3.10, §17.3.23, §17.3.24, §17.3.27 (preterite forms) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; absence of a compound perfect [I].

### `clitic-enclisis`
- **Form:** Unstressed object and reflexive pronouns (me, te, che, o, a, lle, se, nos, vos, os, as, lles) follow a finite verb in a plain affirmative main clause and are written joined to it: chámome, gústame. Spelling adjustments: after -r or -s the pronoun is lo, la and the -r or -s drops (cantalo, cántala); after a diphthong it is no, na (faino, comeuna); the first plural loses -s before nos (vémonos). The written accent follows the whole word.
- **Use:** The default placement, from the very first phrases (my name is, I like). The rules that move the pronoun before the verb come at A2 (`proclisis-triggers`).
- **Pitfalls:** Spanish speakers put the pronoun before the verb (*me chamo, *me gusta); this is the most frequent error of Spanish speakers [I]. Brazilian Portuguese speakers do the same. French speakers put pronouns before the verb. English and Chinese speakers have no attached pronouns. Accent placement after attachment is missed by everyone.
- **Teach and prove:** Chunks (chámome, gústame), then reorder tiles, then transform (add the pronoun) and typed fill-blank. One productive use: a correctly attached and spelled enclitic in a plain main clause.
- **Sources:** Normas §15.1.2 (lo, no, o variants), §17.2.2 (assimilation) and §2.7.2 (accent with enclitics) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; placement rules: Álvarez and Xove, *Gramática*, chapter on clitic placement [I].

### `gustar-type-verbs`
- **Form:** Indirect pronoun plus third person verb agreeing with the thing liked: gústame, gústache, gústalle, gústanos, gústavos, gústalles; plural gústanme. Same pattern for encantar, interesar, apetecer, doer.
- **Use:** Likes, dislikes and interests; the person is in the pronoun, the thing liked is the subject.
- **Pitfalls:** Spanish speakers put the pronoun first (*me gusta) and use te for to you (Galician che). English, Chinese, Hindi and French speakers make the person the subject (*eu gusto). Portuguese speakers say gosto de.
- **Teach and prove:** Chunks, choose singular or plural verb, choose the pronoun, Say-it about likes. One productive use: a correct pronoun-verb form with agreement in number.
- **Sources:** Dative forms me, che, lle, nos, vos, lles: Normas §15.1.2 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; the construction [I].

### `negation-non`
- **Form:** non before the verb; nin (nor, not even), nunca, tampouco. After non an unstressed pronoun goes before the verb; at A1 this is taught as a chunk (non + pronoun + verb, as in the Normas example non o vexo), so that `likes-and-dislikes` can use it from the start; the full trigger list is A2 (`proclisis-triggers`).
- **Use:** Plain negation; with nunca, nada, ninguén after the verb a non is required (double negation, A2 `indefinite-and-negative-words`).
- **Pitfalls:** Spanish speakers write no; Portuguese speakers write não. Learners keep the enclitic after non (*non chámome) under the A1 enclisis rule. English speakers put the negator after an auxiliary.
- **Teach and prove:** Transform affirmative to negative, then typed fill-blank, with the pronoun-before-verb chunk from A1 (non + me + gusta-type items) and the wider pronoun movement at A2. One productive use: a correct negative with non placed before the verb.
- **Sources:** non, nin, tampouco listed as negation adverbs: Normas §18.6; non o vexo as a pronoun-before-verb example: §15.1.2 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; placement rule [I].

### `question-words`
- **Form:** que, quen, onde, cando, como, canto (canta, cantos, cantas), cal (cales), por que. No written accent on question words in direct or indirect questions, except to avoid ambiguity. Yes/no questions keep statement word order and use intonation. After a question word an unstressed pronoun goes before the verb; at A1 this is taught as a chunk for asking someone's name (como plus pronoun plus verb), and the full trigger list is A2 (`proclisis-triggers`) [I].
- **Use:** Asking for basic information; por que (why) is written in two words, porque (because) in one [I].
- **Pitfalls:** Spanish speakers write qué, cómo, dónde, cuándo, quién, cuál, cuánto with accents. Brazilian Portuguese speakers may write quê or porquê; Galician uses que and por que with no accent (Normas §2.7.4) [V]. Learners keep the pronoun after the verb after a question word [I]. English speakers invert subject and verb or add do. Chinese speakers put the question word in the statement position, which is often fine in Galician.
- **Teach and prove:** Match question word to answer, choose-the-word, typed questions (accent-free graded). One productive use: a correctly formed question with the right question word and no inversion error.
- **Sources:** Normas §2.7.4 (no accent on interrogatives) and §15.5 (que, quen, cal, canto) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; por que and porque [I]; learner errors by native language [I].

### `adjective-agreement`
- **Form:** Adjectives agree in gender and number. -o/-a (novo, nova); -án/-á (irmán, irmá; alemán, alemá), but pejorative -án gives -ana (folgazán, folgazana; lacazán, lacazana; mentirán, mentirana); -ón gives -oa where -ón is not a suffix (campión, campioa; león, leoa; patrón, patroa) and -ona where it is an augmentative or pejorative suffix (lambón, lambona; abusón, abusona); -és/-esa (portugués, portuguesa); -ín/-ina; some invariable (grande, común, ruín); bo/boa, mao/má. Most adjectives follow the noun.
- **Use:** Description from A1; a few common adjectives can precede the noun with a change of nuance [I].
- **Pitfalls:** Spanish speakers produce -ana for -á in non-pejorative words (*alemana, *irmana; but folgazana and lacazana are correct, so the grader accepts -ana for pejorative -án words) and -ona for -oa (*leona, *campiona) and buena for boa. Portuguese speakers write -ã (alemã, irmã). English and Chinese speakers forget agreement; Hindi speakers agree but with different genders.
- **Teach and prove:** Choose-the-form for gender and number, transform (change the noun), typed fill-blank. One productive use: an adjective typed with correct agreement for a noun of different gender or number from the prompt.
- **Sources:** Normas §9.14, §9.15 (pejorative -án / -ana), §9.16 (-ón / -oa, -ona), §12.1–§12.3 (feminine of -án, -ón, -ín, -és, vowel-final words), §12.2 (má, boa via mao/má) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; placement before the noun [I].

### `possessives-with-article`
- **Form:** meu, miña, meus, miñas; teu, túa, teus, túas; seu, súa, seus, súas; noso, nosa; voso, vosa; usually after the article (o meu, a túa). A respect possessive mi accompanies madre, padre, occasionally tío, and forms of address such as amo, señor (Normas §15.2) [V]; recognition only.
- **Use:** The article is normal before a possessive in Galician; seu, súa is ambiguous between his, her, their and your (vostede), so del, dela, deles clarify.
- **Pitfalls:** Spanish speakers leave out the article and use the short Spanish forms (*mi casa, *tu casa, *su casa). Brazilian Portuguese speakers often omit the article and write minha, tua. English speakers translate his/her by the owner's gender, while Galician agrees with the thing owned.
- **Teach and prove:** Choose-the-form (agreement with the thing owned), typed fill-blank with article and possessive. One productive use: article plus correctly agreeing possessive typed or said.
- **Sources:** Normas §15.2 (paradigm, mi of respect, de seu) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; habitual use of the article [I].

### `demonstratives`
- **Form:** este, esta, estes, estas, neuter isto; ese, esa, eses, esas, iso; aquel, aquela, aqueles, aquelas, aquilo. They contract with de and en: deste, neste, desa, nesa, daquel, naquilo. Combined with outro: estoutro, esoutra, aqueloutro. Never written with an accent.
- **Use:** Three distances (near the speaker, near the listener, far); the neuter forms point to things not named or to ideas.
- **Pitfalls:** Spanish speakers write esto, eso, aquello for isto, iso, aquilo and de este for deste; they may also accent the pronoun use (éste). Portuguese speakers write isso. English speakers have two distances.
- **Teach and prove:** Picture-distance items, choose-the-form, build-the-contraction. One productive use: a correctly agreeing demonstrative or contraction typed for a known noun.
- **Sources:** Normas §15.3.1–§15.3.3 (paradigm, outro compounds, contractions) and §2.7.4 (no accent) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; learner errors by native language [I].

### `basic-prepositions`
- **Form:** a, en, de, con, desde or dende, ata (also até), para, por; the contractions with articles are in `article-contractions`.
- **Use:** a for direction and indirect objects, en for location, de for origin and possession, con for company, dende/desde and ata for from and until, para for destination and purpose, por for through and cause (A2 `por-para-basic`).
- **Pitfalls:** Spanish speakers write hasta for ata and con el for co. Portuguese speakers write até, em, com; até is also allowed in Galician. English speakers use en for movement (a is needed after ir). Chinese speakers use few prepositions.
- **Teach and prove:** Choose-the-preposition by picture, typed fill-blank with contraction. One productive use: a correct preposition, contracted where needed, in a place or time phrase.
- **Sources:** Normas §19 (list of prepositions: ata, até, dende, desde) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; uses [I].

### `everyday-vocab`
- **Form:** The top of the frequency list, bands 1–2 (the top 1,000 lemmas) [V-doc: frequency/gl.md], of everyday Galician, in standard form: function words, the commonest nouns (casa, home, muller, día, cousa), adverbs (agora, aquí, xa, aínda, tamén) and connectors.
- **Use:** The vocabulary of every A1 lesson; order follows the spoken frequency list (`docs/curriculum/frequency/gl.md`).
- **Pitfalls:** Spanish speakers substitute Spanish words (todavía for aínda, ahora for agora, cosa for cousa). Portuguese speakers use Portuguese spellings (coisa, agora is shared). Gender traps as in `noun-gender`.
- **Teach and prove:** Flashcards with audio, choose-the-meaning, typed recall. One productive use: the word recalled and typed (or said) from a picture or native-language gloss.
- **Sources:** agora, aínda, xa, tamén in the adverb lists of Normas §18.2, §18.5 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; ranks from the frequency plan [V-doc: `docs/curriculum/gl.md` §3]; Spanish substitutions [I].

### `numbers-time`
- **Form:** cero, un/unha, dous/dúas, tres … dez, once, doce, trece, catorce, quince, dezaseis, dezasete, dezaoito, dezanove, vinte, vinte e un/unha, trinta, corenta, cincuenta, sesenta, setenta, oitenta, noventa, cen, cento un, douscentos/duascentas and the agreeing hundreds, quiñentos, mil. Telling the time with ser and the article (as dúas, a unha), prices in euros, dates. Ordinals 1st–10th: primeiro, segundo, terceiro, cuarto, quinto, sexto, sétimo, oitavo, noveno, décimo, agreeing in gender and number (primeira, segundas) (Normas §16.2) [V].
- **Use:** Prices, times, ages, phone numbers and dates. In speech vinte e sete fuses the vowels into one open e.
- **Pitfalls:** Spanish speakers say dos for both genders (Galician dous/dúas), doscientas, cuarenta, quinientos. Portuguese speakers say duas, quarenta. Everyone forgets the feminine of the hundreds with a feminine noun.
- **Teach and prove:** Listening dictation of numbers, choose-the-form with gender, typed prices and times, and one date or floor item with an agreeing ordinal. One productive use: a number with correct gender agreement typed or said for a price or time.
- **Sources:** Normas §16.1 (cardinals, dous/dúas, the hundreds, vowel fusion in vinte e) and §16.2 (ordinals) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; time expressions [I].

### `family-vocab`
- **Form:** Bands 1–2, topic words up to band 3 [V-doc: frequency/gl.md]: pai, nai, fillo, filla, irmán, irmá, avó, avoa, tío, tía, curmán, curmá, neto, neta, home, muller, parella, sogro, cuñado.
- **Use:** Introductions, describing your family, talking about people in clips.
- **Pitfalls:** Spanish speakers say hermano, abuela, primo (Galician irmán, avoa, curmán) and padre, madre (pai, nai). The feminine of irmán is irmá, not *irmana. Portuguese speakers write irmã, avó for grandmother (Galician avoa; avó is grandfather).
- **Teach and prove:** Family tree items, choose-the-word, typed recall. One productive use: a family word recalled and typed with its article.
- **Sources:** irmán/irmá, curmán/curmá: Normas §9.14; avó/avoa: §12.2 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; the rest of the field [I].

### `food-drink-vocab`
- **Form:** Bands 1–2, topic words up to band 3 [V-doc: frequency/gl.md]: pan, auga, leite, viño, café, queixo, peixe, carne, ovo, mazá, polbo, empanada, marisco, caldo, almorzo, xantar, cea.
- **Use:** Ordering, shopping, meals; Galician dishes and produce for local settings.
- **Pitfalls:** Spanish speakers: o leite is masculine (la leche); almorzo is breakfast, xantar is lunch, cea is dinner, so Spanish almuerzo misleads; polbo (octopus) against Spanish pulpo. Portuguese speakers: almoço is lunch in Portuguese but almorzo is breakfast in Galician [I].
- **Teach and prove:** Picture flashcards, menu reading, typed recall with article. One productive use: a food word with correct article produced in an ordering scene.
- **Sources:** mazá: Normas §2.2 example; auga: §2.7.2 example [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; meanings of almorzo, xantar, cea and the rest [I].

### `home-vocab`
- **Form:** Bands 1–2, topic words up to band 3 [V-doc: frequency/gl.md]: casa, cociña, cuarto, baño, sala, porta, fiestra or ventá, mesa, cadeira, cama, chan, teito.
- **Use:** Describing where you live, finding things in the house.
- **Pitfalls:** Spanish speakers say silla (cadeira), suelo (chan), techo (teito), cocina (cociña). Portuguese speakers write janela, cozinha, chão.
- **Teach and prove:** Labelled picture, choose-the-word, typed recall with article. One productive use: a home word recalled and typed with its article.
- **Sources:** Field contents [I]; mesa as a plural example: Normas §11.1 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101].

### `colors-vocab`
- **Form:** Bands 1–2, topic words up to band 3 [V-doc: frequency/gl.md]: branco, negro, vermello, azul, verde, amarelo, laranxa, rosa, gris, marrón, morado. Agreement as in `adjective-agreement`; azul plural azuis.
- **Use:** Clothes, objects, describing.
- **Pitfalls:** Spanish speakers say rojo, blanco, amarillo (vermello, branco, amarelo) and azules for azuis. Portuguese speakers say preto, vermelho, amarelo, azuis.
- **Teach and prove:** Colour swatches, choose-the-form with agreement, typed recall. One productive use: a colour word with correct agreement for a known noun.
- **Sources:** azul, azuis: Normas §11.5 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; field contents [I].

### `body-vocab`
- **Form:** Bands 1–2, topic words up to band 3 [V-doc: frequency/gl.md]: cabeza, ollo, orella, nariz, boca, dente, man (plural mans), brazo, perna, pé, costas.
- **Use:** Health and description; body parts take the article, not a possessive (A2 `health-vocab`).
- **Pitfalls:** Spanish speakers: o nariz is masculine (la nariz); a man is feminine with plural mans (las manos); pé has an accent. Portuguese speakers write mão, olho. English speakers use the possessive with body parts.
- **Teach and prove:** Picture labelling, choose-the-word, typed recall with article. One productive use: a body word with its article in a short description.
- **Sources:** pé: Normas §2.7.1 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; field and genders [I].

### `clothing-vocab`
- **Form:** Bands 1–2, topic words up to band 3 [V-doc: frequency/gl.md]: camisa, camiseta, pantalón, saia, vestido, zapatos, chaqueta, abrigo, calcetíns, gorro.
- **Use:** Shopping and describing what someone wears.
- **Pitfalls:** Spanish speakers say falda (saia), calcetines (calcetíns, -ns plural). Portuguese speakers say saia, which is shared.
- **Teach and prove:** Picture flashcards, shop scene items, typed recall. One productive use: a clothing word with article and colour agreement.
- **Sources:** zapatos: Normas §15.2 example [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; field contents [I].

### `weather-vocab`
- **Form:** Bands 1–2, topic words up to band 3 [V-doc: frequency/gl.md]: chuvia, chover (chove), orballo (fine drizzle), sol, vento, néboa, frío, calor, nubes, treboada; the many rain words are a cultural feature.
- **Use:** Small talk, forecasts on TVG.
- **Pitfalls:** Spanish speakers say lluvia, llover (chuvia, chover), niebla (néboa). Portuguese speakers write chuva, névoa.
- **Teach and prove:** Weather icons, forecast listening, typed recall. One productive use: a weather phrase recalled for a pictured situation.
- **Sources:** sol: Normas §11.5 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; field contents and rain words [I].

### `places-town-vocab`
- **Form:** Bands 1–2, topic words up to band 3 [V-doc: frequency/gl.md]: rúa, praza, igrexa, mercado, tenda, farmacia, hospital, estación, parada, concello, praia, porto.
- **Use:** Finding your way; reading Galician and bilingual signs.
- **Pitfalls:** Spanish speakers say calle (rúa), iglesia (igrexa), ayuntamiento (concello), playa (praia). Portuguese speakers write igreja, câmara.
- **Teach and prove:** Map items, sign reading, typed recall. One productive use: a place word recalled with the right article in a directions scene.
- **Sources:** Field contents [I]; concello: `docs/curriculum/gl.md` B1 table [V-doc].

### `directions-vocab`
- **Form:** Bands 1–2, topic words up to band 3 [V-doc: frequency/gl.md]: esquerda, dereita, recto or dereito, preto, lonxe, diante, detrás, enfronte, xirar, seguir, cruzar.
- **Use:** Asking for and giving simple directions.
- **Pitfalls:** Spanish speakers say izquierda, derecha, cerca, lejos. Portuguese speakers say perto, longe. Learners confuse dereita (right) with dereito (straight, right as in law).
- **Teach and prove:** Map tasks, listen-and-follow, typed recall. One productive use: a direction phrase produced for a map route.
- **Sources:** preto, lonxe, diante, detrás, en fronte: Normas §18.1 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; the rest [I].

### `jobs-vocab`
- **Form:** Bands 1–2, topic words up to band 3 [V-doc: frequency/gl.md], with feminine forms: mestre, mestra; médico, médica; camareiro, camareira; enfermeiro, enfermeira; avogado, avogada; dependente, dependenta; presidente, presidenta.
- **Use:** Saying what you do; no article after ser (`indefinite-articles`).
- **Pitfalls:** Spanish speakers say -ero for -eiro (camarero) and maestro for mestre. Portuguese speakers write -eiro but advogado. Feminine forms in -enta (presidenta) are standard.
- **Teach and prove:** Picture flashcards, choose masculine or feminine, typed recall. One productive use: a job word with correct gender after ser.
- **Sources:** presidente/presidenta: Normas §12 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; field contents [I].

### `days-months-seasons`
- **Form:** luns, martes, mércores, xoves, venres, sábado, domingo; xaneiro, febreiro, marzo, abril, maio, xuño, xullo, agosto, setembro, outubro, novembro, decembro; primavera, verán, outono, inverno. Written in lower case.
- **Use:** Dates, plans, schedules.
- **Pitfalls:** Spanish speakers say lunes, miércoles, jueves, viernes, enero, junio, julio. Portuguese speakers use segunda-feira and so on for weekdays. English speakers capitalise.
- **Teach and prove:** Calendar items, listening, typed recall (lower case accepted only). One productive use: a day or month typed correctly in a date or plan.
- **Sources:** luns, martes, xoves, mércores (invariable plurals): Normas §11.3; xaneiro: §1.9; verán: §9.14; inverno: §1.6 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; the other names and the lower-case rule [I].

### `common-adjectives`
- **Form:** Bands 1–2 (the top 1,000 lemmas) [V-doc: frequency/gl.md], in opposite pairs: bo/mao (fem. boa, má), grande/pequeno, novo/vello, longo/curto, alto/baixo, caro/barato, fácil/difícil, quente/frío.
- **Use:** Description at A1; comparatives at A2.
- **Pitfalls:** Spanish speakers say bueno, malo, viejo, largo; Galician largo means wide and longo means long [I]. Portuguese speakers say bom, mau, velho. Plural of difícil is difíciles.
- **Teach and prove:** Opposite pairs, choose-the-form, typed recall with agreement. One productive use: a correctly agreeing adjective recalled from a picture.
- **Sources:** bo, malo or mao, grande, pequeno: Normas §13; mao/má: §12.2; difícil/difíciles: §11.5 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; largo/longo [I].

### `common-verbs`
- **Form:** Bands 1–2 (the top 1,000 lemmas) [V-doc: frequency/gl.md], as infinitive plus present: falar, comer, vivir, traballar, estudar, coñecer, levar, traer, chegar, saír, durmir, mercar, coller, deixar, gustar.
- **Use:** The verbs of every A1 scene.
- **Pitfalls:** Spanish speakers say hablar, comprar, dormir, coger (Galician falar, mercar, durmir, coller). Portuguese speakers say dormir, comprar, conhecer.
- **Teach and prove:** Flashcards with present forms, choose-the-form, typed recall. One productive use: a verb recalled and conjugated in the present.
- **Sources:** Field contents [I]; coller as an enclitic example: Normas §15.1.2 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101].

### `seven-vowels`
- **Form:** Stressed /a/, /ɛ/, /e/, /i/, /ɔ/, /o/, /u/; open and closed e and o are written the same (e, o) except in a few diacritic pairs. Unstressed vowels are not reduced to a murmur.
- **Use:** The open/closed distinction distinguishes some words and verb forms and is a large part of a native-sounding accent.
- **Pitfalls:** Spanish speakers have five vowels and say every e and o mid. English speakers reduce unstressed vowels. Portuguese speakers reduce unstressed vowels (European more than Brazilian) and nasalise. French speakers have the open/closed pairs, a positive transfer, but different distributions.
- **Teach and prove:** Listening discrimination, Say-it with feedback. Pronunciation is excluded from level-up; open/closed vowels are feedback only, never scored.
- **Sources:** Normas §2.7.1 (diacritic accent marks the open vowel) and §17.2.5.1 (open/closed alternation) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; Regueira, "Galician", *JIPA* (1996), vowel chart and word list with ter, berro, corro, nos [V JIPA 1996, https://doi.org/10.1017/S0025100300006162, read 2026-12-09]; scoring policy `docs/curriculum/gl.md` §4 [V-doc].

### `x-and-sh-sound`
- **Form:** x is /ʃ/ (sh) in native words (xente, xaneiro, eixe); in learned words it is [ks] (sexo, taxativo), with a general tendency to [s] (exame, éxito), especially before a consonant (exterior).
- **Use:** One of the most frequent letters; xoves, xa, xente from day one.
- **Pitfalls:** Spanish speakers say the Spanish j sound [x]; this is the classic error. English speakers say [ks] everywhere. Chinese speakers: pinyin x is close, a positive transfer [I].
- **Teach and prove:** Listening, minimal-contrast drills (x against the Spanish j sound), Say-it scored by the recogniser. Pronunciation is excluded from level-up.
- **Sources:** Normas §1.9 (values of x) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; Chinese transfer [I].

### `nh-velar-nasal`
- **Form:** nh spells the velar nasal /ŋ/ between vowels in unha, algunha, ningunha. Word-final n is velar before a vowel or a pause (can, irmán, non); it is alveolar before the article or pronoun o, a, os, as after a verb form and after quen, alguén, ninguén, ben, non, tamén, sen, nin (Normas §1.6) [V].
- **Use:** Very frequent (unha is the feminine article); the velar quality is a strong accent marker.
- **Pitfalls:** Spanish speakers say [n] in una-like fashion. Portuguese speakers read nh as the palatal [ɲ] (as in Portuguese), which is ñ in Galician. English speakers have ng (a positive transfer) but put a g after it.
- **Teach and prove:** Listening and Say-it with recogniser feedback; spelling items nh against ñ. Pronunciation is excluded from level-up.
- **Sources:** Normas §1.7 (nh = velar nasal) and §1.5 (ñ = palatal nasal) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; §1.6 (final n velar, alveolar exception) [V, read 2026-12-09 in the 2012 23rd edition, https://publicacions.academia.gal/index.php/rag/catalog/download/252/248/152?inline=1].

### `letter-sound-correspondences`
- **Form:** h is silent (home, horta); ll is the palatal lateral (in standard pronunciation), ñ the palatal nasal; c and qu before e, i; g and gu before e, i; r and rr; b and v are the same sound; m before b and p only. j, k, w, y appear only in foreign words.
- **Use:** Reading aloud and spelling dictation.
- **Pitfalls:** Spanish speakers write j and y in native words (*jamón, *yo); Portuguese speakers write lh, nh, ç. English speakers pronounce h and distinguish b and v.
- **Teach and prove:** Read-aloud, dictation, spelling choose-the-form. Pronunciation is excluded from level-up; spelling slips are shown with the RAG form.
- **Sources:** Normas §1.1, §1.3–§1.9 (b and v, g, h, ll and ñ, implosive n and m, nh, r and rr, x) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; the j, k, w, y statement [V-doc: `docs/languages/gl.md` §1, tagged I there]; learner errors by native language [I].

### `theta-and-seseo`
- **Form:** Standard z and c before e, i are /θ/ (th). In seseo areas (western dialects: S1, p. 119 [V-doc: phonology/gl.md §Varieties, S1 read 2026-12-09]) they are /s/.
- **Use:** The th sound is taught; seseo is accepted everywhere, never marked wrong.
- **Pitfalls:** Latin American Spanish speakers, Portuguese, French, Hindi and Chinese speakers use /s/ (accepted). English speakers produce th easily.
- **Teach and prove:** Listening to both variants; Say-it gives feedback only. Pronunciation is excluded from level-up; seseo is never scored as an error.
- **Sources:** Map policy `docs/curriculum/gl.md` header and §4 [V-doc]; Regueira, *Dicionario de pronuncia* [I]; seseo areas: Regueira 1996 (S1), p. 119 [V-doc: phonology/gl.md, S1 read 2026-12-09].

### `stress-and-written-accent`
- **Form:** Acute accent only. Oxytones are accented when polysyllabic and ending in vowel, vowel + n, vowel + s or vowel + ns (café, irmán, algúns), but not when ending in a falling diphthong (papeis, cantou); paroxytones are accented when ending in other consonants (móbil, carácter); all proparoxytones are accented; stressed i, u in hiatus are accented (aínda, saír); diacritic accents separate pairs (é/e, dá/da, só/so, máis/mais, nós/nos, vén/ven, pór/por, cómpre/compre).
- **Use:** Reading stress correctly and writing typed answers.
- **Pitfalls:** Spanish speakers accent monosyllables and diphthong-final words by Spanish rules and write papéis or papéles; they miss é (is). Portuguese speakers use circumflex and grave accents (ê, à) that Galician does not have.
- **Teach and prove:** Stress-marking items, choose the accented form, dictation; missing accents get a gentle prompt in typed answers. Pronunciation is excluded from level-up.
- **Sources:** Normas §2.1–§2.5 (accent rules) and §2.7.1 (diacritic accents) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; grading policy [V-doc: `docs/languages/gl.md` §1]; learner errors by native language [I].

### `alphabet-and-spelling-aloud`
- **Form:** The letter names (a, be, ce, de, e, efe, gue, hache, i, ele, eme, ene, eñe, o, pe, que, erre, ese, te, u, uve, xe, zeta) and the symbols arroba, punto, guión, barra.
- **Use:** Spelling a name, an email address or a surname on the phone.
- **Pitfalls:** Spanish speakers say jota and i griega, which are not in the native alphabet; the names of g and x differ from Spanish. Everyone confuses e and i names across languages.
- **Teach and prove:** Listen-and-type dictation of names, spell-aloud Say-it. Pronunciation is excluded from level-up.
- **Sources:** Letter names and 23-letter count [I]; the alphabet statement [V-doc: `docs/languages/gl.md` §1, tagged I there]; guión as a term: Normas §3 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101].

### `question-intonation`
- **Form:** Yes/no questions keep statement word order; the melody (rising, or the rising-falling patterns typical of Galician) marks the question.
- **Use:** Asking without question words; the Galician melody is a strong regional identity marker.
- **Pitfalls:** Spanish speakers use a Spanish final rise, intelligible but non-native. English speakers invert word order. Chinese speakers add a particle or tone-like pitch.
- **Teach and prove:** Listening (question or statement?), imitation. Feedback only, never scored; pronunciation is excluded from level-up.
- **Sources:** Regueira, Galician phonetics descriptions [I]; scoring policy `docs/curriculum/gl.md` §4 [V-doc].

### `introducing-yourself`
- **Form:** chámome plus name, son de plus place, vivo en, teño plus number plus anos, falo plus language, the greetings of `greetings-politeness`.
- **Use:** First meetings, online profiles, class introductions.
- **Pitfalls:** Spanish speakers say *me chamo (pronoun before the verb) and *soy. English speakers say *o meu nome é every time (correct but stiff). Portuguese speakers say chamo-me with a hyphen and sou.
- **Teach and prove:** Model chunks, gap-fill, then a scene target (introduce yourself in four facts). One productive use: a self-introduction with chámome and at least one other fact, correctly formed.
- **Sources:** CEFR shared id, `docs/curriculum/can-do.md` §2 [V-doc]; chunks [I].

### `likes-and-dislikes`
- **Form:** gústame, gústanme, non me gusta, encántame, prefiro; agreeing with tamén (me too) and tampouco (me neither), and disagreeing with eu si, eu non.
- **Use:** Small talk, preferences, reacting to clips. non me gusta relies on the A1 chunk of `negation-non` (pronoun before the verb after non), now a prerequisite.
- **Pitfalls:** Spanish speakers say a mí también, *me gusta. Learners use tamén after a negative (tampouco is needed). English speakers make the person the subject.
- **Teach and prove:** Choose the reply (tamén or tampouco), Say-it about preferences, scene target. One productive use: a like or dislike correctly formed and an agreement reply with tamén or tampouco.
- **Sources:** tamén, tampouco: Normas §18.5, §18.6 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; CEFR shared id [V-doc: `can-do.md` §2]; usage [I].

### `everyday-transactions`
- **Form:** Requests with quero, podo, poñer; canto custa, canto é; numbers and prices; vostede to staff; por favor, grazas.
- **Use:** Cafés, markets, shops, tickets.
- **Pitfalls:** Spanish speakers use Spanish prices and ¿cuánto cuesta? Learners use ti with staff (acceptable among young people in casual settings [I], but vostede is the safe default).
- **Teach and prove:** Scene target (order and pay), listening to prices, Say-it. One productive use: completing an order with a correctly formed request and price question.
- **Sources:** CEFR shared id [V-doc: `can-do.md` §2]; chunks and politeness norms [I].

### `simple-online-posts`
- **Form:** Short past-tense statements with `preterite-frequent`, reactions with gústame and encántame, and form fields: nome, primeiro apelido, segundo apelido, enderezo, correo electrónico.
- **Use:** A post about what you did, a comment, filling in a form with two surnames.
- **Pitfalls:** Spanish speakers write apellido (apelido) and dirección (enderezo). Brazilian Portuguese speakers: apelido means nickname in Brazil [I]. English speakers expect one surname field.
- **Teach and prove:** Fill in a form, write a two-line post (checked by the grader). One productive use: a short post with one correct preterite form.
- **Sources:** CEFR shared id [V-doc: `can-do.md` §2]; form vocabulary [I].

### `relaying-simple-information`
- **Form:** hai, é ás plus time, custa plus price, está en plus place; di que for reporting.
- **Use:** Passing a time, price or place from a sign or a person to someone else.
- **Pitfalls:** Learners copy the whole notice instead of the key fact; Spanish speakers say dice que (di que).
- **Teach and prove:** Read a sign, then type or say the key fact for another person. One productive use: one fact relayed correctly in Galician.
- **Sources:** CEFR shared id [V-doc: `can-do.md` §2]; di as the third person of dicir: Normas §17.3.5 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; learner errors by native language [I].

### `greetings-politeness`
- **Form:** ola, bos días, boas tardes, boas noites, grazas, moitas grazas, de nada, por favor, desculpe, perdón, ata logo, ata mañá, adeus.
- **Use:** Opening and closing every exchange; bos días until about lunch, boas tardes after.
- **Pitfalls:** Spanish speakers say buenos días, gracias, hasta luego. Portuguese speakers say bom dia, obrigado, até logo (até is also standard in Galician; ata is more common [I]). English speakers skip greetings in shops.
- **Teach and prove:** Scene openings, choose the greeting by time of day, Say-it. One productive use: a time-appropriate greeting and leave-taking in a scene.
- **Sources:** ata and até as standard prepositions: Normas §19 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; greetings and time ranges [I].

### `ti-vostede-vos`
- **Form:** ti (second singular verb), vostede (third singular), vós (second plural verb: -ades, -edes, -ides), vostedes (third plural).
- **Use:** ti with friends, family and peers; vostede with strangers, older people and service; vós is the everyday plural you, even to strangers in a group; vostedes is formal plural.
- **Pitfalls:** Spanish speakers from Latin America use ustedes for every plural; Spanish speakers write tú and usted. Brazilian Portuguese speakers use você with a third person verb. Hindi speakers map aap, tum, tu onto three levels where Galician has two in the singular.
- **Teach and prove:** Choose the address form for a scene, transform between ti and vostede. One productive use: an appropriate address form with the matching verb person.
- **Sources:** Normas §15.1.1 (courtesy forms with third person verbs) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; social use [I]; contrast notes `docs/curriculum/gl.md` §5 [V-doc].

## A2

### `preterite-regular`
- **Form:** -ar: andei, andaches, andou, andamos, andastes, andaron; -er: varrín, varriches, varreu, varremos, varrestes, varreron; -ir: partín, partiches, partiu, partimos, partistes, partiron. The second person singular ends in -ches; the first persons of -er and -ir end in stressed -ín.
- **Use:** Every finished past event, including today and recent ones (`past-without-perfect`).
- **Pitfalls:** Spanish speakers say -aste, -iste for -aches, -iches, -é for -ei, -ó for -ou, and -asteis for -astes. Portuguese speakers say -aste and -ou is shared. English, Chinese and Hindi speakers mark past with time words only.
- **Teach and prove:** Paradigm recognition, choose-the-form by person, typed fill-blank, then retelling a day. One productive use: a correct regular preterite form typed for a person not shown, the -ches form included in review.
- **Sources:** Normas §17.1 (preterite of andar, varrer, partir) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; learner errors [I].

### `preterite-irregular`
- **Form:** Strong preterites with stressed first and third persons: fun, foi (ser and ir); estiven, estivo; tiven, tivo; fixen, fixo; dixen, dixo; puiden, puido; souben, soubo; quixen, quixo; trouxen, trouxo; puxen, puxo; vin, viu (ver); vin, veu (vir); dei, deu; houbo. The other persons: -eches, -emos, -estes, -eron on the strong stem (tiveches, tivemos, tivestes, tiveron).
- **Use:** The commonest past forms in narration.
- **Pitfalls:** Spanish speakers use tuve, hice, dije, pude, supe, quise, traje, puse (Galician tiven, fixen, dixen, puiden, souben, quixen, trouxen, puxen). vin is both I saw and I came; context decides. Portuguese speakers say tive, fiz, disse, pude, soube, quis, trouxe, pus, vi, vim.
- **Teach and prove:** Stem cards, choose-the-form, typed fill-blank, story retelling. One productive use: a correct irregular preterite produced in context.
- **Sources:** Normas §17.3.4–§17.3.28 (irregular paradigms of dar, dicir, estar, facer, haber, ir, poder, poñer, querer, saber, ser, ter, traer, ver, vir) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; learner errors by native language [I].

### `past-without-perfect`
- **Form:** No new forms: the simple preterite. ter plus participle (with the participle agreeing with the object [I]) is not a past perfect but expresses a repeated or accumulated action. Participles: -ado for -ar verbs, -ido for -er and -ir verbs, agreeing in gender and number in ter plus participle and in the ser passive (`passive-and-impersonal-se`, B1); irregular feito (facer), dito (dicir), visto (ver), posto (pór), escrito (escribir), aberto (abrir), vido (vir) [I, to check against the Normas §17.3 paradigms before items grade them].
- **Use:** Galician uses the preterite for actions just completed, today, already (xa), ever and not yet (aínda non), where English uses the present perfect and Spain Spanish uses he plus participle.
- **Pitfalls:** Spanish speakers (Spain) say *hei comido or calque he comido; English speakers look for have plus participle; French speakers carry the passé composé; Brazilian Portuguese speakers already use the simple past (positive transfer) but may read tenho feito as a perfect. Spanish speakers write Spanish participles (*hecho, *dicho, *puesto, *abierto) [I]; English, Chinese and Hindi speakers need the irregular list as items [I].
- **Teach and prove:** Translate items from English or Spanish perfects, error-spotting, choose between preterite and ter plus participle. One transform item (infinitive to participle, irregular verbs included). One productive use: a preterite form chosen and produced for a today or already context.
- **Sources:** Álvarez and Xove, *Gramática*, chapter on the verb (tense values) [I]; the Normas paradigms list no compound tenses (§17.1) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; `docs/curriculum/gl.md` A2 placement and §5 [V-doc].

### `imperfect`
- **Form:** -ar: andaba, andabas, andaba, andabamos, andabades, andaban; -er and -ir: varría, partía, partiamos, partiades. The first and second persons plural have no written accent (andabamos, partiamos). Irregular: era (ser), ía (ir), tiña (ter), viña (vir), puña (pór).
- **Use:** Description, habits in the past, background to events, polite softening (quería).
- **Pitfalls:** Spanish speakers accent the plural (*andábamos, *partíamos) and use íbamos for iamos. Portuguese speakers write andávamos, partíamos. Spelling: the 1st and 2nd plural of verbs in -aer, -oer, -aír, -oír and -uír take a diaeresis (caïamos, saïamos, traïamos, oïamos, constituïamos) that keeps them apart from the present subjunctive (caiamos); learners leave it out (Normas ch. 5) [V]. Hindi speakers mark past habit with the habitual participle and may pick the preterite for habits [I]. Chinese speakers mark the past with time words only and drop the imperfect ending [I]. French speakers transfer the imparfait well, a positive transfer [I]. English speakers use used to or would and pick the preterite.
- **Teach and prove:** Choose-the-form, typed fill-blank, describe a childhood picture. One productive use: a correct imperfect form for a habit or description.
- **Sources:** Normas §17.1 (copretérito) and §17.3.10, §17.3.23, §17.3.24, §17.3.28 (ía, era, tiña, viña) and ch. 5 (diaeresis in caïamos, traïamos) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; learner errors by native language [I].

### `preterite-vs-imperfect`
- **Form:** The preterite (`preterite-regular`, `preterite-irregular`) against the imperfect (`imperfect`).
- **Use:** Preterite for completed events that move the story; imperfect for the setting, ongoing states and habits. The split is the same as in Spanish and Portuguese.
- **Pitfalls:** English, Chinese and Hindi speakers choose by verb meaning rather than view of the event. Spanish and Portuguese speakers transfer well; French speakers map passé composé to the preterite correctly but overuse the imperfect.
- **Teach and prove:** Story items with two choices per verb, typed short narratives. One productive use: a correct tense choice in a narrative context where both forms were possible.
- **Sources:** Álvarez and Xove, *Gramática*, chapter on tense and aspect [I].

### `direct-object-pronouns`
- **Form:** me, te, o, a, nos, vos, os, as. Third person variants: o, a after most forms; lo, la after verb forms ending in -r or -s, which drop the consonant (collelo, cóllelo); no, na after a diphthong (faino, comeuna, deixouna). Placed after the verb in plain clauses (`clitic-enclisis`).
- **Use:** Replacing a known object; obligatory in many answers.
- **Pitfalls:** Spanish speakers put the pronoun first, use lo for o, and use le for a male person object (leísmo). Portuguese speakers write -lo with a hyphen and keep the -r (comprar-lo is wrong in both). Everyone misses the no form after diphthongs. Spanish speakers add the personal a before a human direct object; it is much more restricted in standard Galician, and the grader accepts the bare object [I, to verify in Álvarez and Xove before items grade it]. Hindi speakers, used to verb-final order and object marking with ko, keep a full noun before the verb instead of a pronoun after it [I]. French speakers put the pronoun before the verb, as in French outside affirmative imperatives [I].
- **Teach and prove:** Transform (replace the noun with a pronoun), choose-the-variant by verb ending, typed fill-blank. One productive use: a correct third person variant attached to a verb form.
- **Sources:** Normas §15.1.2 (atonic series and o, lo, no variants) and §17.2.2 (assimilation of -r, -s); personal a and learner errors by native language [I] [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101].

### `indirect-object-pronouns`
- **Form:** me, che, lle, nos, vos, lles. che is to you (indirect); te is you (direct object). Placement as for other clitics.
- **Use:** Recipients and people affected: giving, telling, liking (`gustar-type-verbs`).
- **Pitfalls:** Spanish speakers use te for both functions; mixing te and che is also common in native speech and is recognised, never mocked, but the standard distinction is the production target. Portuguese speakers use te or lhe. English speakers use a preposition (to you). Hindi speakers mark the recipient with ko and use a full noun or a tonic pronoun instead of lle [I]. French speakers place lui, leur before the verb and have no te/che split [I].
- **Teach and prove:** Choose che or te by verb (dar, dicir against ver, chamar), typed fill-blank. One productive use: che or te chosen and placed correctly.
- **Sources:** Normas §15.1.2 (dative che, accusative te) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; learner errors by native language [I]; native variation [V-doc: `docs/curriculum/gl.md` A2 placement note].

### `proclisis-triggers`
- **Form:** The unstressed pronoun goes before the verb after: non and other negatives (nunca, ninguén, nada); question and exclamation words; subordinators and relatives (que, se, cando, porque); certain adverbs and quantifiers (xa, aínda, tamén, só, sempre, ben, mal, quizais, todos, alguén); and in wishes.
- **Use:** The second half of the pronoun system; errors here mark a non-native quickly.
- **Pitfalls:** Spanish speakers overgeneralise the A1 enclisis and say *non chámome; then, having learnt proclisis, put the pronoun first everywhere. Brazilian Portuguese speakers put it first everywhere. English and Chinese speakers need the list as chunks. Hindi speakers have no clitics and need both positions as chunks [I]. French speakers find proclisis after triggers natural but carry it into plain clauses too [I].
- **Teach and prove:** Sort items (before or after?), transform (add non, add que), typed fill-blank. One productive use: a correct pronoun position after a trigger, in a sentence not seen before.
- **Sources:** Examples non o vexo, mal o vexo: Normas §15.1.2 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; trigger list: Álvarez and Xove, *Gramática*, chapter on clitic placement [I].

### `reflexive-verbs`
- **Form:** me, te, se, nos, vos, se with the verb: lavarse (lávome), erguerse, deitarse, chamarse, sentarse. The first plural drops -s before nos (lavámonos, vémonos).
- **Use:** Daily routine, name, many change-of-state verbs.
- **Pitfalls:** Spanish speakers put se first and say levantarse where erguerse is more Galician [I]; some verbs reflexive in Spanish are not in Galician and vice versa [I]. English speakers omit the reflexive. French speakers transfer the reflexive well but put the pronoun first [I]. Hindi speakers use apnā or khud and leave out the clitic [I]. Chinese speakers have no reflexive clitic and leave it out [I].
- **Teach and prove:** Routine timeline, choose-the-form, typed fill-blank. One productive use: a reflexive verb correctly conjugated and placed.
- **Sources:** Normas §15.1.2 (reflexive se) and §17.2.2 (loss of -s before nos) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; lexical choices [I].

### `imperative`
- **Form:** ti: the third singular present (anda, varre, parte); vós: -ade, -ede, -ide (andade, varrede, partide); vostede and vostedes: present subjunctive (ande, anden). Irregular: sé, sede; vai, ide; fai, facede; di, dicide; ven, vinde; pon, poñede; ten, tende. Pronouns attach (dime, dálle, cómeo). Negative commands use the subjunctive with the pronoun before (`present-subjunctive`, B1). At A2 the vostede and vostedes forms are taught as fixed chunks (póñame, desculpe), before their B1 concept.
- **Use:** Instructions, recipes, directions, invitations.
- **Pitfalls:** Spanish speakers use -ad, -ed, -id (Galician -ade, -ede, -ide) and haz, dime, ven; vamos as a command is Galician too. Portuguese speakers use -ai, -ei. Everyone forgets the vós form.
- **Teach and prove:** Transform (statement to command), choose ti or vós or vostede form, Say-it in a directions scene. One productive use: a correct imperative with an attached pronoun.
- **Sources:** Normas §17.1 (imperative) and §17.3 (irregular imperatives sé, vai, fai, di, ven, pon, ten) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; negative commands [I].

### `obligation-ter-que-haber-que`
- **Form:** ter que plus infinitive (personal; ter de also standard [I]); haber que plus infinitive in the form hai que (impersonal); deber plus infinitive (advice, should).
- **Use:** What someone must do, what one must do in general, what is advisable.
- **Pitfalls:** Spanish speakers write tengo que, hay que. Portuguese speakers write tenho de or tenho que. English speakers use deber for must and ter que for should interchangeably.
- **Teach and prove:** Choose the structure by context (person or general), typed fill-blank, a rules-of-the-house scene. One productive use: a correct obligation structure with the right person.
- **Sources:** Forms of ter, haber: Normas §17.3.9, §17.3.24 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; uses and ter de [I].

### `comparatives-superlatives`
- **Form:** máis and menos plus adjective plus ca or que; tan plus adjective plus coma or como; synthetic mellor, peor, maior (also meirande), menor; relative superlative with the article (o máis); absolute -ísimo (altísimo), -bilísimo for -ble.
- **Use:** Comparing, choosing, describing extremes; ca is the typical comparative word before a noun or pronoun [I]. ca meets the article as có, cá, cós, cás, or written ca o, ca a (Normas §14.1.2.2) [V]; learners meet có and cá at once (see `article-contractions`).
- **Pitfalls:** Spanish speakers use que only and como for tan comparisons; más without the accent. Portuguese speakers use do que. English speakers use máis bo for mellor.
- **Teach and prove:** Compare two pictures, choose-the-form, typed fill-blank. One productive use: a correct comparative with máis or menos and ca or que, or a synthetic form.
- **Sources:** Normas §13 (mellor, peor, maior, meirande, menor; -ísimo) §20.12 (comparative ca, coma, como, que) and §14.1.2.2 (có, cá) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; distribution of ca and que [I].

### `moito-vs-moi`
- **Form:** moi (invariable adverb) before adjectives and adverbs; moito (adverb) after verbs; moito, moita, moitos, moitas before nouns.
- **Use:** Intensifying; very against much or many.
- **Pitfalls:** Spanish speakers use muy and mucho; Portuguese speakers use muito for both, so they say *moito bo. English speakers confuse very and much.
- **Teach and prove:** Choose moi or moito by slot, typed fill-blank. One productive use: moi or a correctly agreeing moito in a new sentence.
- **Sources:** moi and moito in the quantity adverbs: Normas §18.3; moito, moita among quantifiers: §15.4.1 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; distribution [I].

### `duration-hai-dende`
- **Form:** hai plus time (ago); dende or desde (since, from); levar plus time (how long so far); dende hai plus time.
- **Use:** When something happened and how long it has lasted.
- **Pitfalls:** Spanish speakers use hace (Galician hai) and llevar. English speakers use for and since with a perfect tense. Portuguese speakers use há and desde.
- **Teach and prove:** Timeline items, choose hai or dende, typed fill-blank. One productive use: a duration or time-ago phrase correctly built.
- **Sources:** dende, desde: Normas §19; hai: §17.3.9 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; temporal uses [I].

### `indefinite-and-negative-words`
- **Form:** algo, nada; alguén, ninguén; algún, algunha, ningún, ningunha (plural algúns, ningúns); sempre, nunca, xamais; tamén, tampouco. Contractions nalgún, dalgún. A negative word after the verb needs non before it (double negation); before the verb it replaces non.
- **Use:** Some, any, none, nobody, never.
- **Pitfalls:** Spanish speakers say alguien, nadie, ningún without the -ns plural. Portuguese speakers say alguém, ninguém, nenhum. English speakers avoid double negation (*vexo nada).
- **Teach and prove:** Transform to negative, choose-the-word, typed fill-blank. One productive use: a correct double negation or algún/ningún form.
- **Sources:** Normas §15.4.1 (quantifier forms) and §15.4.3 (contractions nalgún, dalgún) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; double negation [I].

### `por-para-basic`
- **Form:** por (contracted polo, pola, polos, polas) and para (often reduced pra in speech [I]).
- **Use:** para for purpose, destination, recipient and deadline; por for cause, means, route, exchange and approximate time.
- **Pitfalls:** Spanish speakers transfer the split well but write por el, por la for polo, pola. English and French speakers use one preposition (for, pour) for both. Portuguese speakers write pelo, pela.
- **Teach and prove:** Choose por or para in context, contraction items. One productive use: correct por or para, contracted where needed.
- **Sources:** polo, pola as obligatory lo/la forms after por: Normas §14.1.1 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; uses and pra [I].

### `relative-que-onde`
- **Form:** que (invariable relative for people and things), onde (place).
- **Use:** Combining two clauses; describing people and places. After que the pronoun goes before the verb (`proclisis-triggers`).
- **Pitfalls:** English speakers omit the relative (Galician never does). Spanish speakers write donde. Learners keep the pronoun after the verb after que. Hindi speakers use the correlative pattern (jo … vo) and may add a demonstrative or resumptive pronoun in the main clause [I]. French speakers transfer que well and need only learn that Galician que also covers the French qui [I].
- **Teach and prove:** Combine two sentences, choose que or onde, typed fill-blank. One productive use: a relative clause with que or onde correctly formed.
- **Sources:** Normas §15.5 (que as relative) and §20.9 (onde) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; learner errors by native language [I].

### `adverbs-mente`
- **Form:** Feminine singular adjective plus -mente (rapidamente, facilmente); never accented, because they are paroxytones ending in a vowel; when coordinated, only the last carries -mente and the first keeps its accent.
- **Use:** Manner and attitude.
- **Pitfalls:** Spanish speakers keep the adjective's accent (*fácilmente, *rápidamente). Portuguese speakers transfer well. English speakers form from the masculine.
- **Teach and prove:** Transform adjective to adverb, typed spelling items (accent-free). One productive use: a correctly spelt -mente adverb in context.
- **Sources:** Normas §2.7.3 (no accent on -mente adverbs; coordination) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; learner errors by native language [I].

### `future-simple`
- **Form:** Infinitive plus -ei, -ás, -á, -emos, -edes, -án (andarei, andarás); irregular stems: direi (dicir), farei (facer); others regular on the infinitive (terei, virei, poderei, quererei, saberei).
- **Use:** More frequent in writing, news and promises than in speech, where ir plus infinitive is the spoken future; also probability in the present (A2 recognition).
- **Pitfalls:** Spanish speakers use irregular Spanish stems (*tendrei, *podrei, *querrei, *sabrei, *vendrei); in Galician these are regular. Portuguese speakers use -ão, -ei.
- **Teach and prove:** Recognition in news clips first; production only in written tasks (choose-the-form, typed fill-blank) after the recognition items are passed; spoken tasks never require it (map header, policy 4). One productive use: a correct future form of a regular-stem verb that is irregular in Spanish.
- **Sources:** Normas §17.1 (future) and §17.3 (direi, farei; regular terei, poderei, quererei, saberei, virei) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; spoken frequency [I].

### `acabar-de-recent-past`
- **Form:** acabar (present: acabo, acabas, acaba) plus de plus infinitive.
- **Use:** Something has just happened; a natural alternative to the missing perfect.
- **Pitfalls:** English speakers use xusto (just) with a preterite only; French speakers transfer venir de as vir de, which is not the standard construction [I]. Spanish and Portuguese speakers transfer well.
- **Teach and prove:** Translate items, typed fill-blank. One productive use: a correct acabar de plus infinitive.
- **Sources:** Álvarez and Xove, *Gramática*, chapter on verbal periphrases [I].

### `article-before-names`
- **Form:** o or a before a first name in everyday speech (o Xan, a Uxía); contracts with prepositions (co Xan, da Uxía).
- **Use:** Natural and neutral in speech across Galicia; not used in formal writing, news, or direct address.
- **Pitfalls:** Spanish speakers associate it with rural or vulgar speech in Spanish and avoid it or mock it; Portuguese speakers know it (European Portuguese uses it). English, Chinese and Hindi speakers find it odd.
- **Teach and prove:** Recognition in clips; production in casual-speech scenes only, never graded wrong if left out. Recognition only (map, review 2026-12-09): production in casual scenes is accepted but never required or counted.
- **Sources:** Map policy `docs/curriculum/gl.md` header and A2 placement [V-doc]; usage and register [I].

### `quantifiers`
- **Form:** moito, moita, moitos, moitas; pouco, pouca; bastante, bastantes; demasiado, demasiada; todo, toda, todos, todas; varios, varias; cada (invariable); abondo; un pouco de. todo plus article (todos os días).
- **Use:** Amounts with nouns; agreement where the word varies.
- **Pitfalls:** Spanish speakers write mucho, poco, varios is shared; Portuguese speakers write muito, pouco. English speakers forget agreement and the article after todo.
- **Teach and prove:** Choose the agreeing form, typed fill-blank. One productive use: a quantifier agreeing correctly with a noun of different gender or number.
- **Sources:** Normas §15.4.1 (quantifier forms, including abondo, cada, varios) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; usage [I].

### `shopping-money-vocab`
- **Form:** Band 3, topic words up to band 4 [V-doc: frequency/gl.md]: tenda, mercado, prezo, euro, céntimo, tarxeta, diñeiro, cambio, recibo, oferta, caro, barato, mercar, pagar, custar.
- **Use:** Shops, markets, paying.
- **Pitfalls:** Spanish speakers say comprar (mercar is the common Galician verb; comprar also exists [I]), dinero, tarjeta. Portuguese speakers say dinheiro, cartão.
- **Teach and prove:** Shop scene, prices listening, typed recall. One productive use: a shopping word used correctly in a transaction scene.
- **Sources:** CEFR shared id [V-doc: `can-do.md` §2]; field contents [I].

### `travel-transport-vocab`
- **Form:** Band 3, topic words up to band 4 [V-doc: frequency/gl.md]: tren, autobús, estación, billete, andén, saída, chegada, viaxe (feminine), peregrino, albergue, Camiño.
- **Use:** Travel, timetables, announcements, the Camino.
- **Pitfalls:** Spanish speakers say el viaje (a viaxe), llegada (chegada), salida (saída). Portuguese speakers say comboio or trem, a viagem.
- **Teach and prove:** Announcement listening, ticket scene, typed recall. One productive use: a travel word correctly used in a ticket or timetable scene.
- **Sources:** autobús: Normas §2.6 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; viaxe ending: §9.13 [V, same]; field and gender [I].

### `health-vocab`
- **Form:** Band 3, topic words up to band 4 [V-doc: frequency/gl.md]: doer (dóeme, dóenme plus article plus body part), febre, tose, catarro, constipado, farmacia, centro de saúde, receita, médico.
- **Use:** Describing symptoms, at the pharmacy or health centre; body part with the article and dóeme.
- **Pitfalls:** Spanish speakers say salud (saúde), receta. English speakers: constipado means having a cold [I]. Learners use a possessive with the body part.
- **Teach and prove:** Symptom matching, pharmacy scene, Say-it. One productive use: a symptom described with doer and the article.
- **Sources:** CEFR shared id [V-doc: `can-do.md` §2]; field contents [I].

### `daily-routine-vocab`
- **Form:** Band 3, topic words up to band 4 [V-doc: frequency/gl.md]: espertar, erguerse, ducharse, almorzar, xantar, cear, traballar, deitarse; pola mañá, pola tarde, pola noite.
- **Use:** Describing a day, habits.
- **Pitfalls:** Spanish speakers say despertarse, levantarse, por la mañana (pola mañá). almorzar is to have breakfast [I].
- **Teach and prove:** Timeline ordering, typed recall, Say-it about your day. One productive use: a routine verb correctly conjugated with pronoun placement.
- **Sources:** CEFR shared id [V-doc: `can-do.md` §2]; field contents [I].

### `leisure-sports-vocab`
- **Form:** Band 3, topic words up to band 4 [V-doc: frequency/gl.md]: xogar, fútbol, praia, festa, romaría, concerto, ler, camiñar, nadar, saír.
- **Use:** Free time, festivals, going out.
- **Pitfalls:** Spanish speakers say jugar, fiesta, romería. Learners use tocar and xogar like Spanish (tocar an instrument, xogar a game is the same split [I]).
- **Teach and prove:** Picture flashcards, Say-it about hobbies. One productive use: a leisure word used with gustar or ir.
- **Sources:** CEFR shared id [V-doc: `can-do.md` §2]; field contents [I].

### `describing-people`
- **Form:** Band 3, topic words up to band 4 [V-doc: frequency/gl.md]: alto, baixo, delgado, gordo, loiro, moreno, rapaz, rapaza, simpático, intelixente, tímido, traballador.
- **Use:** Describing appearance and character with ser and ter.
- **Pitfalls:** Spanish speakers say chico for rapaz, inteligente (intelixente). Brazilian Portuguese speakers know rapaz but may avoid rapariga, which is vulgar in Brazil and neutral (girl) in Galician [I].
- **Teach and prove:** Describe a picture, choose-the-adjective, typed recall with agreement. One productive use: a description with two correctly agreeing adjectives.
- **Sources:** CEFR shared id [V-doc: `can-do.md` §2]; field contents and rapariga [I].

### `feelings-vocab`
- **Form:** Band 3, topic words up to band 4 [V-doc: frequency/gl.md]: contento, ledo, triste, canso, preocupado, nervioso, enfadado, medo, morriña, saudade.
- **Use:** Moods with estar; morriña as longing for home.
- **Pitfalls:** Spanish speakers say cansado, alegre is shared; ledo (happy) is unfamiliar. English speakers use ser for moods.
- **Teach and prove:** Emotion faces, choose-the-word, Say-it. One productive use: a feeling expressed with estar and correct agreement.
- **Sources:** CEFR shared id [V-doc: `can-do.md` §2]; morriña [V-doc: `docs/curriculum/gl.md` A2 table]; field contents [I].

### `nature-and-animals-vocab`
- **Form:** Band 3, topic words up to band 4 [V-doc: frequency/gl.md]: mar, ría, río, monte, praia, árbore (feminine), flor, can, gato, vaca, galiña, paxaro, peixe.
- **Use:** Landscape, the coast, animals.
- **Pitfalls:** Spanish speakers say el árbol (a árbore), perro (can), pájaro (paxaro). Portuguese speakers say cão, pássaro.
- **Teach and prove:** Picture flashcards, typed recall with article. One productive use: a nature word recalled with the right article.
- **Sources:** can, cans: Normas §11.4; galiña: §12.4 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; field contents [I].

### `vowel-opening-in-forms`
- **Form:** Unwritten changes between related forms: in -er verbs the stressed stem vowel is open in the second and third persons singular and third plural of the present indicative (bebes, comes with open vowels; bebo, como closed), and the imperative come is closed against the indicative open come (Normas §17.2.5.1) [V]. Noun and adjective pairs are left out until each is checked in Regueira's *Dicionario de pronuncia*; plural opening as in European Portuguese is not shown for standard Galician [I] (review 2026-12-09; the phonology file agrees).
- **Use:** Native-like pronunciation; some pairs distinguish meaning (`open-vowel-minimal-pairs`).
- **Pitfalls:** Spanish speakers keep one mid vowel; Portuguese speakers have similar alternations (a positive transfer) but different details.
- **Teach and prove:** Listening discrimination and imitation with feedback; never scored. Pronunciation is excluded from level-up.
- **Sources:** Normas §17.2.5.1 (open/closed alternation in -er verbs, with the verbs that do not alternate) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; Regueira, *Dicionario de pronuncia* [I].

### `linking-and-contractions-in-speech`
- **Form:** Final -e of short words drops before a vowel (the Normas examples desde América, este amigo, heard as one unit); the article after -r or -s is heard as lo, la (vender a casa heard with la); vinte e sete fuses to one open e.
- **Use:** Listening to natural speech; the norm recommends the lo/la pronunciation even when not written.
- **Pitfalls:** All learners fail to segment the merged forms; Spanish speakers pronounce every vowel separately.
- **Teach and prove:** Listening (how many words?), dictation from clips, imitation. Pronunciation is excluded from level-up.
- **Sources:** Normas §10.6 (vowel encounters and elision), §14.1.1 (recommended pronunciation of the article after -r, -s) and §16.1 (vinte e fusion) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; learner errors by native language [I].

### `everyday-connectors`
- **Form:** e, pero, mais, ou, porque, logo, despois, entón, así que; also tamén.
- **Use:** Linking simple sentences in speech and short texts.
- **Pitfalls:** Spanish speakers say y, o is shared, después, entonces, pues. mais without accent is but, máis with accent is more. Portuguese speakers say mas, depois, então.
- **Teach and prove:** Join two sentences, choose the connector, typed short texts. One productive use: two clauses correctly joined with a connector.
- **Sources:** Normas §2.7.1 (mais against máis), §20.6–§20.7 (porque, logo, entón, así que), §18.2 (despois, logo, entón) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; learner errors by native language [I].

### `invitations-and-arrangements`
- **Form:** queres plus infinitive, imos plus infinitive, apetéceche, vale is heard (contact form), de acordo, quedamos ás plus time, onde quedamos.
- **Use:** Inviting, accepting, declining politely, fixing time and place.
- **Pitfalls:** Spanish speakers say vamos a plus infinitive (imos plus infinitive) and quedamos a las. Learners decline too bluntly; a reason softens it.
- **Teach and prove:** Scene target (arrange a meeting), choose the reply. One productive use: an invitation or arrangement with a correct ir plus infinitive or querer form.
- **Sources:** CEFR shared id [V-doc: `can-do.md` §2]; vamos and imos forms: Normas §17.3.10 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; chunks [I].

### `online-transactions`
- **Form:** reservar, mercar en liña, cesta, pagar, contrasinal, usuario, enviar, confirmar.
- **Use:** Booking, ordering and paying online, reading Galician web interfaces.
- **Pitfalls:** Spanish speakers say contraseña (contrasinal), carrito. English loanwords are common in speech.
- **Teach and prove:** Simulated booking flow, reading items. One productive use: completing a booking task in Galician.
- **Sources:** CEFR shared id [V-doc: `can-do.md` §2]; field contents [I].

### `relaying-the-main-point`
- **Form:** di que, pon que, o aviso di que, basicamente, en resumo.
- **Use:** Passing on the main point of a notice, voicemail or message.
- **Pitfalls:** Learners translate word for word; Spanish speakers say dice que.
- **Teach and prove:** Read or hear a short notice, then type or say the main point. One productive use: one main point relayed correctly.
- **Sources:** CEFR shared id [V-doc: `can-do.md` §2]; chunks [I].

### `group-task-language`
- **Form:** que che parece, que vos parece, e se plus present, podemos plus infinitive, estou de acordo.
- **Use:** Asking what others think, suggesting, agreeing in a group.
- **Pitfalls:** Spanish speakers say qué te parece (che, not te; no accent). English speakers use the imperative too directly.
- **Teach and prove:** Group-planning scene, choose the reply. One productive use: a suggestion or opinion question correctly formed.
- **Sources:** CEFR shared id [V-doc: `can-do.md` §2]; chunks [I].

### `discourse-particles`
- **Form:** pois, ben, logo, entón, xa, home (to anyone, including women [I]), muller (to a woman), and reduced ho [I].
- **Use:** Constant in speech: softening, agreeing, showing surprise or mild disagreement; home and muller are softeners, not vocatives meaning man and woman literally.
- **Pitfalls:** Spanish speakers use pues, bueno, hombre; Spanish hombre is used similarly but home and muller have their own Galician distribution [I]. English speakers think home and muller are rude.
- **Teach and prove:** Listening in clips with function labels; recognition first, Say-it in casual scenes. One productive use: a particle used appropriately in a casual scene (not graded on choice).
- **Sources:** pois: Normas §20.6, §20.7 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; uses of home and muller [I, to be checked against CORILGA].

### `polite-requests`
- **Form:** por favor; podería plus infinitive; gustaríame; quería (imperfect for softening); póñame (imperative with vostede).
- **Use:** Polite requests to strangers and in service. At A2 podería and gustaríame are taught as fixed chunks, before the conditional (`conditional`, B1).
- **Pitfalls:** English speakers overuse por favor and translate could you literally. Spanish speakers say me gustaría (gustaríame), podría (podería).
- **Teach and prove:** Transform direct to polite, scene target. One productive use: a request with podería, gustaríame or quería.
- **Sources:** CEFR shared id [V-doc: `can-do.md` §2]; conditional of poder: Normas §17.3.15 (podería) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; learner errors by native language [I].

### `informal-messages`
- **Form:** Short messages with ola, que tal, bicos, apertas, ata logo; common chat abbreviations (q for que, xq or pq for porque [I, to be checked against real chat samples]).
- **Use:** Texting friends, quick replies.
- **Pitfalls:** Spanish speakers write besos (bicos), abrazos (apertas). Learners use formal closings with friends.
- **Teach and prove:** Write a short message, choose the closing. One productive use: an informal message with an appropriate greeting and closing.
- **Sources:** CEFR shared id [V-doc: `can-do.md` §2]; chunks and abbreviations [I].

### `diminutive-ino`
- **Form:** -iño, -iña (pequeniño, casiña), -ciño after some endings (cafeciño), plural -iños; spelling changes c to qu, g to gu before i [I].
- **Use:** Affection, politeness, smallness; heard constantly; softens requests (un cafeciño).
- **Pitfalls:** Spanish speakers use -ito or -illo (*cafecito); Portuguese speakers use -inho with nh (which is the velar nasal in Galician spelling, not the palatal). English speakers find the frequency excessive.
- **Teach and prove:** Recognition in clips, transform noun to diminutive. One productive use: a correctly formed diminutive in a casual or polite scene.
- **Sources:** Álvarez and Xove, *Gramática*, chapter on word formation [I]; spoken-usage note [V-doc: `docs/curriculum/gl.md` A2 table].

### `contact-forms-in-speech`
- **Form:** Frequent Spanish-origin words heard in Galician speech, such as bueno, vale, pues [I]; each paired with the standard Galician form (ben, de acordo, pois [I]).
- **Use:** Recognised in listening without judgement; production and written tasks teach the standard form; the grader never marks them wrong in spoken practice.
- **Pitfalls:** Spanish speakers rely on them and never learn the standard word; other learners think they are mistakes in the clip. Lesson writers must not mock speakers who use them.
- **Teach and prove:** Listening items with neutral labels ("heard in speech; standard form: ..."); written tasks suggest the standard form. Recognition only for the contact forms; the standard equivalent is productive vocabulary elsewhere.
- **Sources:** Map policy `docs/curriculum/gl.md` header, judgement call 1 [V-doc]; examples bueno, vale [V-doc: `docs/languages/gl.md` §1]; the Normas principle of a norm "limpo de canto de alleo innecesario" (Introdución) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; equivalents [I].

## B1

### `present-subjunctive`
- **Form:** Stem of the first person present plus -e (for -ar) or -a (for -er, -ir): ande, andes, ande, andemos, andedes, anden; varra; parta. Irregular: sexa (ser), estea (estar), teña (ter), vaia, vaiamos (ir), faga, diga, poida, queira, saiba, veña, dea, haxa, vexa, poña, traia.
- **Use:** After wishes, requests, doubt, emotion and denial (quero que, oxalá, dubido que, non creo que), after many conjunctions (`time-clauses`), and in negative commands and vostede commands.
- **Pitfalls:** Spanish speakers use Spanish stems (*sea for sexa, *tenga for teña, *vaya, *vayamos for vaiamos, *pueda for poida, *quiera for queira, *sepa for saiba). Portuguese speakers write seja, esteja, tenha, possa. English and Chinese speakers use the indicative after quero que.
- **Teach and prove:** Trigger-sorting items, choose indicative or subjunctive, typed fill-blank, transform to negative command. One productive use: a correct present subjunctive form after a trigger the learner chose.
- **Sources:** Normas §17.1 (present subjunctive) and §17.3 (sexa, estea, teña, vaia, faga, diga, poida, queira, saiba, veña, dea, haxa, vexa, poña, traia) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; uses: Álvarez and Xove, *Gramática*, chapter on mood [I].

### `conditional`
- **Form:** Infinitive plus -ía, -ías, -ía, -iamos, -iades, -ían (andaría, andariamos, andariades, without an accent in the first and second plural); direi gives diría, farei gives faría; podería, querería, sabería, tería and viría are regular.
- **Use:** Politeness (podería, gustaríame), advice (deberías), hypotheticals (`if-clauses`), future in the past (reported speech).
- **Pitfalls:** Spanish speakers accent -íamos, -íais and use Spanish irregular stems (*podría, *tendría, *querría, *sabría, *vendría). Portuguese speakers write poderia, teria. English speakers use would with an infinitive.
- **Teach and prove:** Transform requests to polite form, choose-the-form, typed fill-blank. One productive use: a correct conditional form of a verb that is irregular in Spanish but regular in Galician.
- **Sources:** Normas §17.1 (pospretérito) and §17.3 (diría, faría, podería, querería, sabería, tería, viría) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; learner errors by native language [I].

### `imperfect-subjunctive`
- **Form:** Third person plural preterite stem plus -se: andase, andases, andase, andásemos, andásedes, andasen; varrese; partise; fose (ser and ir), tivese, estivese, fixese, dixese, puidese, quixese, soubese, viñese, dese, houbese. The -se form is the norm's subjunctive preterite; the -ra form is the indicative pluperfect (`pluperfect-simple`), but the norm also lets -ra serve as a subjunctive preterite in a few constructions (its example: a counterfactual with fixéralo) and recommends keeping the two tenses apart [V Normas 23rd ed., publicacions.academia.gal, read 2026-12-09].
- **Use:** Unreal conditions with se (`if-clauses`), past wishes and requests (quería que), como se.
- **Pitfalls:** Spanish speakers use the -ra form (*tivera for tivese), which in Galician is normally the pluperfect (had had), although the norm tolerates -ra as a subjunctive in a few constructions: the most misleading Spanish transfer at B1 [V Normas 23rd ed., publicacions.academia.gal, read 2026-12-09]. Portuguese speakers write tivesse with double s. English speakers use the simple past.
- **Teach and prove:** Choose -se or -ra in context, typed fill-blank, transform from present to past wish. One productive use: a correct -se form in an unreal condition or past wish.
- **Sources:** Normas §17.1 (pretérito de subxuntivo in -se; antepretérito in -ra) and §17.3 (irregular forms) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; learner errors by native language [I].

### `if-clauses`
- **Form:** se plus present indicative plus present, future or imperative (real); se plus imperfect subjunctive plus conditional (unreal present or future). se is also the pronoun; context separates them. The norm lists many other conditional conjunctions (a non ser que, sempre que, con tal de que) [V].
- **Use:** Real and hypothetical conditions; advice and polite suggestions.
- **Pitfalls:** Spanish speakers use si (Galician se) and the -ra subjunctive (*se tivera for se tivese). English and French speakers put a conditional or future in the se clause. Hindi speakers (agar … to) may put the future in both clauses [I]. Portuguese speakers use se plus future subjunctive for real future conditions (Galician uses the present in speech; the future subjunctive is recognition only [I]).
- **Teach and prove:** Match halves, choose the tense pair, typed fill-blank, Say-it (what would you do if...). One productive use: a correct unreal conditional with -se plus conditional.
- **Sources:** Normas §20.5 (conditional conjunctions, se) and §17.1 (forms) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; tense pairings [I].

### `pluperfect-simple`
- **Form:** Third person plural preterite stem plus -ra: andara, andaras, andara, andaramos, andarades, andaran; varrera; partira; fora (ser and ir), tivera, fixera, dixera, estivera, puidera, quixera, soubera, viñera. No written accent on the first plural (andaramos).
- **Use:** An event before another past event (had done), frequent in writing and narrative, less in speech, where the preterite often replaces it [I]. Reading target at B1.
- **Pitfalls:** Spanish speakers read it as an imperfect subjunctive and produce it after se and quería que. Portuguese speakers know the form (positive transfer). English speakers expect had plus participle. Diacritic: fora (had been, had gone) against fóra (outside).
- **Teach and prove:** Reading comprehension with timeline questions; choose-the-meaning items; recognition items first; production only in written narrative tasks after them; spoken tasks never require it (map header, policy 4). One productive use: a -ra form used for a prior past event in a short narrative.
- **Sources:** Normas §17.1 (antepretérito) and §2.7.1 (fora against fóra) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; frequency in speech [I].

### `inflected-infinitive`
- **Form:** The infinitive with person endings: andar, andares, andar, andarmos, andardes, andaren (the same forms as the future subjunctive of regular verbs). Prepositions before an inflected infinitive with its own subject do not contract with that subject's article.
- **Use:** After prepositions and in impersonal phrases when the infinitive has its own subject or the speaker wants to mark it: para, ao, antes de, despois de, sen, por, de, é mellor, é importante.
- **Pitfalls:** Spanish, English, French, Chinese and Hindi speakers have no such form: they use a finite clause (para que plus subjunctive, correct but heavier) or a bare infinitive with a mismatched subject. Brazilian Portuguese speakers transfer well. Learners overuse the endings when the subject is the same as the main verb's [I].
- **Teach and prove:** Recognition in texts, choose bare or inflected, transform para que plus subjunctive into para plus inflected infinitive. One productive use: a correctly inflected infinitive with a subject different from the main clause.
- **Sources:** Normas §17.1 (infinitivo conxugado) and §14.1.2.1, §14.2.2 (no contraction when the preposition does not govern the noun) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; uses: Álvarez and Xove, *Gramática* [I].

### `clitic-contractions`
- **Form:** Indirect plus direct third person pronoun fuse: me + o = mo (ma, mos, mas); che + o = cho (cha, chos, chas); lle + o = llo (lla, llos, llas); nos + o = nolo (nola); vos + o = volo (vola); lles + o = llelo (llela, llelos, llelas). Diacritic: cha (che + a) against chá (flat), ma (me + a) against má (bad).
- **Use:** Answering with both objects replaced (I give it to you); very frequent in speech.
- **Pitfalls:** Spanish speakers use se lo for llo and put the pair before the verb. Portuguese speakers know mo, to, lho (lho against Galician llo). English speakers keep a preposition (to him).
- **Teach and prove:** Build-the-contraction tiles, transform (replace both nouns), typed fill-blank with placement. One productive use: a correct fused pronoun in the right position.
- **Sources:** Normas §15.1.2 (table of dative plus accusative combinations) and §2.7.1 (cha/chá, ma/má) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; learner errors by native language [I].

### `haber-de-future`
- **Form:** haber present (hei, has, ha, habemos, habedes, han) plus de plus infinitive.
- **Use:** Intention, promise, strong prediction or probability; frequent in speech, especially in the first person.
- **Pitfalls:** Spanish speakers read it as obligation (Spanish haber de) or archaic. Portuguese speakers write hei de, há de with different spellings. English speakers translate it as have to.
- **Teach and prove:** Recognition in clips, choose the meaning (promise, probability), typed fill-blank. One productive use: a correct hei de plus infinitive for a promise or intention.
- **Sources:** Forms: Normas §17.3.9 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; meanings and spoken frequency [I].

### `passive-and-impersonal-se`
- **Form:** ser plus agreeing participle (with por for the agent); se plus third person verb, agreeing with a plural object in the passive se (véndense pisos) and singular in the impersonal (dise que). The pronoun follows the rules of enclisis and proclisis.
- **Use:** ser passive in news and formal writing; se forms in signs, rules and general statements.
- **Pitfalls:** Spanish speakers put se first (*se vende for véndese). English speakers overuse the ser passive. Chinese speakers omit any marker.
- **Teach and prove:** Transform active to passive, sign-reading, typed fill-blank. One productive use: a correctly placed se passive or impersonal.
- **Sources:** Álvarez and Xove, *Gramática*, chapter on se constructions [I]; enclitic se in the examples métese, meteuse: Normas §2.7.2 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101].

### `gerund`
- **Form:** -ando, -endo, -indo (andando, varrendo, partindo); irregular sendo, indo, tendo, vindo, facendo, dicindo. Pronouns attach to it.
- **Use:** Manner and means, simultaneous action, and the estar plus gerund progressive (recognised; estar a plus infinitive is the target, `estar-a-progressive`).
- **Pitfalls:** Spanish speakers use Spanish forms (*siendo, *haciendo, *diciendo, *viniendo) and overuse the gerund for progress. English speakers use the gerund as a noun (Galician uses the infinitive).
- **Teach and prove:** Choose gerund or infinitive, typed fill-blank. One productive use: a correct gerund for manner or simultaneity.
- **Sources:** Normas §17.1 and §17.3 (xerundio forms: sendo, indo, tendo, vindo, facendo, dicindo) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; uses [I].

### `indirect-speech`
- **Form:** dicir que, preguntar se, preguntar plus question word, pedir que plus subjunctive; tense shifts (present to imperfect, preterite to pluperfect or preterite, future to conditional); pronoun and time-word shifts. Question words in indirect questions take no accent unless ambiguous.
- **Use:** Reporting what someone said, asked or requested.
- **Pitfalls:** Spanish speakers use dijo que and the -ra form as subjunctive in pedir que (Galician pedir que plus present or -se subjunctive). English speakers keep direct-question word order. Everyone forgets the pronoun shift (che becomes lle).
- **Teach and prove:** Transform direct to indirect, choose the tense, informal relay scene. One productive use: a reported statement or request with the correct verb form.
- **Sources:** Normas §2.7.4 (indirect questions without accent) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; tense shifts [I].

### `time-clauses`
- **Form:** cando, mentres, ata que, antes de que, despois de que, en canto, dende que; present subjunctive for future events, indicative for habitual or past ones; antes de and despois de plus infinitive (inflected where the subject differs).
- **Use:** Sequencing and conditions in time.
- **Pitfalls:** English, French and Chinese speakers use the future or present indicative after cando for future events. Spanish speakers write hasta que, mientras. Portuguese speakers use the future subjunctive (quando chegar), which in Galician is literary and recognition only [I].
- **Teach and prove:** Choose indicative or subjunctive by time reference, typed fill-blank. One productive use: a time clause about the future with a correct present subjunctive.
- **Sources:** Normas §20.10 (temporal conjunctions) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; mood choice [I].

### `relative-clauses-advanced`
- **Form:** o que, a que, os que, as que; quen (people, after prepositions); o cal, a cal, os cales, as cales (more formal); cuxo, cuxa (possessive, formal); prepositions before the relative contract with the article (do que, no que, coa que).
- **Use:** Relative clauses with prepositions, and headless relatives (o que = what).
- **Pitfalls:** English speakers strand the preposition at the end. Spanish speakers write el que, la cual, cuyo. Learners forget the contraction (de o que for do que).
- **Teach and prove:** Combine sentences with a preposition, choose the relative, typed fill-blank. One productive use: a preposition plus relative correctly contracted.
- **Sources:** Normas §15.5 (que, quen, cal and cales, canto, cuxo) and §14.1.2.1 (contractions) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; learner errors by native language [I].

### `verbs-with-prepositions`
- **Form:** Verbs with a fixed preposition: acordarse de, esquecerse de, pensar en, confiar en, casar con, soñar con, aprender a, comezar a, axudar a, depender de; the preposition contracts with a following article (penso no, acórdome da).
- **Use:** Very frequent verbs; the preposition must be learnt with the verb.
- **Pitfalls:** English speakers use English prepositions (think about, dream of). Spanish speakers mostly transfer, but write en el for no and use reflexive forms where Galician has none (Galician casar is commonly non-reflexive [I]). Portuguese speakers say pensar em.
- **Teach and prove:** Verb plus preposition cards, choose-the-preposition, typed fill-blank with contraction. One productive use: a correct verb plus preposition plus contraction in a new sentence.
- **Sources:** Álvarez and Xove, *Gramática*, chapter on verb complements [I]; contractions: Normas §14.1.2.1 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101].

### `work-and-study-vocab`
- **Form:** Band 4, topic words up to band 5 [V-doc: frequency/gl.md]: traballo, emprego, contrato, salario or soldo, xefe, compañeiro, entrevista, curso, materia, exame, universidade, instituto, colexio.
- **Use:** Jobs, interviews, studies, the education system in Galicia.
- **Pitfalls:** Spanish speakers say trabajo, empleo, examen (exame, plural exames). Portuguese speakers say emprego, exame (shared).
- **Teach and prove:** Scene targets (an interview, talking about studies), typed recall. One productive use: a work or study word used correctly in a scene.
- **Sources:** exame: Normas §9.13 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; CEFR shared id [V-doc: `can-do.md` §2]; field contents [I].

### `technology-internet-vocab`
- **Form:** Band 4, topic words up to band 5 [V-doc: frequency/gl.md]: móbil, ordenador, rede, wifi, aplicación, contrasinal, correo electrónico, ligazón, descargar, arquivo, pantalla.
- **Use:** Devices, apps, problems with technology; Galician terms appear in interfaces.
- **Pitfalls:** Spanish speakers say contraseña, enlace (ligazón), archivo. Spelling: móbil carries an accent (paroxytone ending in -l).
- **Teach and prove:** Interface reading, typed recall. One productive use: a technology word used correctly in a problem-reporting scene.
- **Sources:** móbil: Normas §2.3 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; CEFR shared id [V-doc: `can-do.md` §2]; field contents [I].

### `housing-vocab`
- **Form:** Band 4, topic words up to band 5 [V-doc: frequency/gl.md]: piso, aluguer, alugar, fianza, contrato, veciño, casa de aldea, reforma, avaría, fontaneiro, calefacción.
- **Use:** Renting, describing a home, reporting repairs.
- **Pitfalls:** Spanish speakers say alquiler (aluguer), vecino (veciño). Portuguese speakers say aluguel or arrendamento.
- **Teach and prove:** Flat-hunting scene, typed recall. One productive use: a housing word used correctly in a rental or repair scene.
- **Sources:** CEFR shared id [V-doc: `can-do.md` §2]; field contents [I].

### `everyday-admin-vocab`
- **Form:** Band 4, topic words up to band 5 [V-doc: frequency/gl.md]: concello, Xunta, formulario or impreso, solicitude, cita previa, empadroamento, banco, conta, sinatura, DNI.
- **Use:** Forms, banks, appointments, local administration.
- **Pitfalls:** Spanish speakers say ayuntamiento, solicitud, firma (sinatura), empadronamiento. English speakers expect one surname.
- **Teach and prove:** Form-filling tasks, reading official notices. One productive use: a correctly completed form or admin request.
- **Sources:** concello, Xunta [V-doc: `docs/curriculum/gl.md` B1 table]; field contents [I].

### `false-friends`
- **Form:** Pairs keyed by native language. es: largo (wide; long is longo), rato (mouse; a while is un anaco or un intre [I]), polvo (octopus is polbo; dust is po [I]), almorzo (breakfast). pt-BR: apelido (surname, not nickname), rapariga (girl, neutral in Galician), almorzo (breakfast, not lunch). en: actual (current), asistir (attend), librería (bookshop), constipado (with a cold), embarazada (pregnant). fr: restar (subtract, not stay). Positive transfer for fr: largo (wide), like French large.
- **Use:** Avoiding misunderstandings in reading and production.
- **Pitfalls:** Each native group meets its own list; Spanish speakers have the largest number of near-identical forms.
- **Teach and prove:** Choose-the-meaning items per native language, translation items. One productive use: the correct Galician word chosen where a false friend was tempting.
- **Sources:** CEFR shared id [V-doc: `can-do.md` §2]; every pair [I, to be checked against the RAG dictionary].

### `spanish-galician-doublets`
- **Form:** Everyday words where Galician differs from Spanish: cadeira (silla), fiestra or ventá (ventana), rúa (calle), mercar (comprar), coller (coger), xantar (almorzar or comer), cea (cena), aínda (todavía), agora (ahora), tamén (también), cousa (cosa), igrexa (iglesia), neno (niño), can (perro).
- **Use:** The core of not speaking Spanish with Galician spelling.
- **Pitfalls:** Spanish speakers produce the Spanish word with Galician spelling (*cosa, *perro, *todavía). Hyper-corrections (inventing a Galician-looking word that does not exist) also occur [I].
- **Teach and prove:** Translate from Spanish, choose the Galician word, typed recall. One productive use: the Galician word produced where the Spanish one was offered or tempting.
- **Sources:** RAG dictionary [I; site reachable per `docs/curriculum/gl.md` §7]; can: Normas §11.4; aínda: §2.5 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; the other pairs [I].

### `confusable-verb-pairs`
- **Form:** saber (facts, how to) and coñecer (people, places); levar (take away, carry, wear, spend time) and traer (bring here); ir and vir (direction relative to the speaker); pedir (ask for) and preguntar (ask a question); deixar (let, leave) and saír (go out); xogar and tocar.
- **Use:** Choosing the right verb for the situation and direction.
- **Pitfalls:** English speakers use one verb (know, ask, take). Spanish speakers transfer most pairs, but levar also covers wearing and duration [I]. Chinese speakers map by a different direction system.
- **Teach and prove:** Choose-the-verb in pictured situations, typed fill-blank. One productive use: the correct verb of a pair chosen and conjugated.
- **Sources:** Álvarez and Xove, *Gramática*, lexical notes [I]; forms of saber, traer, vir: Normas §17.3.21, §17.3.25, §17.3.28 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101].

### `open-vowel-minimal-pairs`
- **Form:** Pairs separated by an open or closed vowel, a few marked with the diacritic accent: óso (bone) and oso (bear), póla (branch) and pola (hen; por + a), bóla (ball) and bola (bread roll), présa (hurry) and presa (captured), cóme (he eats, open) and come (eat!, closed).
- **Use:** Recognition in context; context almost always disambiguates.
- **Pitfalls:** Spanish speakers do not hear the difference; Portuguese and French speakers hear it but map it to their own vowels.
- **Teach and prove:** Listening discrimination (which word?), reading the diacritic. Feedback only, never scored; pronunciation is excluded from level-up.
- **Sources:** Normas §2.7.1 (diacritic list: óso/oso, póla/pola, bóla/bola, présa/presa) and §17.2.5.1 (cóme/come) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; learner errors by native language [I].

### `gheada-awareness`
- **Form:** Chiefly in the western half of the Galician-speaking area (S1, pp. 119–120 [V-doc: phonology/gl.md §Varieties, S1 read 2026-12-09]), g (before a, o, u and in gu) is pronounced as a voiceless fricative similar to h or the Spanish j sound, instead of a stop or approximant [I].
- **Use:** Recognised as a real, respected feature heard on radio and TV; never marked wrong and never produced as a target.
- **Pitfalls:** Learners may think it is a mistake or a Spanish influence, or confuse it with the j sound in Spanish words. Lesson writers must not frame it as incorrect.
- **Teach and prove:** Listening to speakers with and without gheada, matching. Recognition only; pronunciation is excluded from level-up.
- **Sources:** Map policy `docs/curriculum/gl.md` header and §4 [V-doc]; areas and phonetics: Regueira 1996 (S1), pp. 119–120 [V-doc: phonology/gl.md, S1 read 2026-12-09]; the Normas digraph table gives gu as [g] (or [ħ]) [V, 2012 ed. §1].

### `spoken-fillers`
- **Form:** pois, ben, a ver, é que, o caso é que, bueno (contact form, recognised), e logo.
- **Use:** Holding the turn, starting an explanation, buying time.
- **Pitfalls:** Spanish speakers fill with pues, bueno, o sea; English speakers with um and like. Overuse sounds nervous.
- **Teach and prove:** Listening for function, Say-it in conversation scenes. One productive use: a filler used appropriately while holding a turn.
- **Sources:** CEFR shared id [V-doc: `can-do.md` §2]; pois: Normas §20.6 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; filler inventory [I].

### `idioms`
- **Form:** The most frequent everyday idioms attested in the clip pool, quoted from their source; no idiom is taught that is not attested.
- **Use:** Understanding natural speech; producing a few common ones.
- **Pitfalls:** Learners translate Spanish or English idioms word for word; Spanish speakers assume the Spanish idiom exists in Galician.
- **Teach and prove:** Clip-based recognition, choose-the-meaning, then a scene where the idiom fits. One productive use: an attested idiom used appropriately.
- **Sources:** CEFR shared id [V-doc: `can-do.md` §2]; idiom list to be built from the clip pool with [V-att] tags at authoring time [I]. Interim (review 2026-12-09): until the pool exists, idioms may be quoted only from one citable source chosen by the owner after its licence is read (candidates [I]: RAG dictionary phraseology entries, Galician Wiktionary, Galician Wikiquote); minimum seed 30 idioms at B1, each tagged [V-att: source, entry]. Items for this concept wait for that source (map §6, item 11).

### `sequencing-a-story`
- **Form:** primeiro, despois, logo, entón, ao final, de súpeto, mentres; preterite for events, imperfect for background, pluperfect for earlier events.
- **Use:** Telling what happened in order.
- **Pitfalls:** Spanish speakers say después, de repente (also Galician), al final (ao final). English speakers overuse then (entón).
- **Teach and prove:** Order events, retell a clip, typed short narrative. One productive use: a three-event story with correct connectors and tenses.
- **Sources:** CEFR shared id [V-doc: `can-do.md` §2]; despois, logo, entón, de súpeto, de repente: Normas §18.2, §18.4 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; learner errors by native language [I].

### `expressing-opinion`
- **Form:** creo que, penso que, paréceme que, para min, na miña opinión; non creo que and non penso que plus subjunctive.
- **Use:** Giving and asking for opinions.
- **Pitfalls:** Spanish speakers say me parece (paréceme) and en mi opinión. English speakers use the indicative after a negated opinion.
- **Teach and prove:** Opinion scenes, choose indicative or subjunctive after creo and non creo. One productive use: an opinion with correct mood after a negated verb.
- **Sources:** CEFR shared id [V-doc: `can-do.md` §2]; chunks and mood rule [I].

### `cause-and-consequence`
- **Form:** porque, xa que, como (at the start), pois, dado que; por iso, polo tanto, así que, de xeito que, xa que logo.
- **Use:** Explaining reasons and results.
- **Pitfalls:** Spanish speakers say ya que, por eso, por lo tanto (polo tanto). Learners confuse xa que (since) with xa que logo (so).
- **Teach and prove:** Join cause and effect, choose the connector. One productive use: a cause or consequence correctly linked.
- **Sources:** Normas §20.6 (causal: como, pois, porque, dado que, xa que) and §20.7 (consecutive: polo tanto, así que, de xeito que, xa que logo) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; learner errors by native language [I].

### `complaints-and-problems`
- **Form:** hai un problema con, non funciona, queixarse de, sería posible, desculpe pero; conditional for politeness.
- **Use:** Explaining a problem in a shop, hotel or office and asking for a solution politely.
- **Pitfalls:** English speakers are too indirect or too blunt by Galician norms [I]; Spanish speakers say quejarse (queixarse).
- **Teach and prove:** Complaint scene target, choose the polite form. One productive use: a problem stated and a solution requested politely.
- **Sources:** CEFR shared id [V-doc: `can-do.md` §2]; chunks [I].

### `hopes-plans-ambitions`
- **Form:** oxalá plus subjunctive, agardo que plus subjunctive, espero que, gustaríame plus infinitive, teño pensado, vou plus infinitive, quero plus infinitive.
- **Use:** Plans, hopes and wishes.
- **Pitfalls:** Spanish speakers say ojalá, espero que is shared; agardar is the more Galician verb [I]. English speakers use the indicative after oxalá.
- **Teach and prove:** Talk-about-the-future scene, choose the mood. One productive use: a hope with oxalá or agardo que plus subjunctive.
- **Sources:** CEFR shared id [V-doc: `can-do.md` §2]; chunks [I].

### `online-comments-and-replies`
- **Form:** Short opinion and reaction chunks, quoting (como dis), agreement and disagreement markers, emoji conventions.
- **Use:** Commenting and replying on social media and forums.
- **Pitfalls:** Learners write formal texts; Spanish speakers mix Spanish chunks.
- **Teach and prove:** Reply to a real (pool) post, graded for appropriacy. One productive use: a reply that states an opinion and reacts to the post.
- **Sources:** CEFR shared id [V-doc: `can-do.md` §2]; chunks [I].

### `summarising-a-short-text`
- **Form:** o texto trata de, fala de, en resumo, a idea principal é, segundo o autor.
- **Use:** Passing on the main ideas of a clear text.
- **Pitfalls:** Learners copy sentences instead of summarising; Spanish speakers say trata sobre.
- **Teach and prove:** Read a short text and write a two-sentence summary (graded for coverage). One productive use: a summary with the main idea in the learner's own words.
- **Sources:** CEFR shared id [V-doc: `can-do.md` §2]; chunks [I].

### `checking-understanding`
- **Form:** como?, perdoa or perdoe, repetir (as a request), querer dicir, é dicir, entender (checking back with entendín)
- **Use:** Asking for repetition and clarification, confirming.
- **Pitfalls:** Spanish speakers say ¿cómo dices?, o sea; learners use ti with strangers.
- **Teach and prove:** Scene with deliberately unclear input; choose the clarification. One productive use: a clarification request appropriate to the register.
- **Sources:** CEFR shared id [V-doc: `can-do.md` §2]; chunks [I].

### `informal-go-between`
- **Form:** di que, pregunta se, quere que plus subjunctive; reported speech of `indirect-speech`.
- **Use:** Relaying informally between two people.
- **Pitfalls:** Learners forget person and pronoun shifts (che to lle).
- **Teach and prove:** Three-party scene: relay a message. One productive use: a message relayed with correct person shifts.
- **Sources:** CEFR shared id [V-doc: `can-do.md` §2]; chunks [I].

### `formal-register`
- **Form:** vostede and vostedes with third person verbs; letter openings and closings (Estimado señor, Estimada señora; Atentamente; Un cordial saúdo [I]); conditional and imperfect for softening.
- **Use:** Formal letters and emails, institutional speech, service encounters.
- **Pitfalls:** Spanish speakers write saludo (saúdo); English speakers use first names. Learners mix ti and vostede in one text.
- **Teach and prove:** Write a formal email (graded for consistency of address), transform informal to formal. One productive use: a formal message with consistent vostede forms and an appropriate opening and closing.
- **Sources:** CEFR shared id [V-doc: `can-do.md` §2]; Normas §15.1.1 (courtesy forms) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101]; letter formulas [I].

### `solidarity-pronoun`
- **Form:** An extra second person dative che (or lle for vostede) attached to the verb that does not mark a participant but involves the listener emotionally; it combines with other clitics.
- **Use:** Warm, emphatic everyday speech; recognition only (map, review 2026-12-09).
- **Pitfalls:** Learners take it for a real object and mistranslate; Spanish speakers think it is an error. Using che with someone addressed as vostede is a register slip (lle is needed).
- **Teach and prove:** Recognition in clips (is che an object here?). Recognition only.
- **Sources:** Álvarez and Xove, *Gramática*, chapter on pronouns (dative of solidarity) [I]; map placement `docs/curriculum/gl.md` B1 note [V-doc].

## B2

### `subjunctive-in-all-clauses`
- **Form:** Present subjunctive (cante, cantes, cante, cantemos, cantedes, canten) and imperfect subjunctive in *-se* only (cantase, cantases, cantásemos, cantasen) [I]. Triggers: purpose *para que*, *a fin de que*; concession *aínda que*, *mesmo que*, *por moito que*; time *cando*, *en canto*, *antes de que*, *ata que*, *mentres* with future reference; relatives with an unknown or negated antecedent [I]. Sequence of tenses: present or future main verb takes the present subjunctive; past or conditional main verb takes the *-se* form [I].
- **Use:** Marks events as not asserted: aims, conditions, concessions about the unknown, and future time in subordinate clauses. *aínda que* with the indicative concedes a known fact, with the subjunctive a hypothetical or irrelevant one, a meaning contrast to teach explicitly [I]. Neutral across registers; the *-se* form is fully alive in speech [I].
- **Pitfalls:** Spanish speakers use the *-ra* form as an imperfect subjunctive; in Galician *cantara* is the simple pluperfect indicative (or a conditional in some speech), so the subjunctive must be *cantase* [I]. Brazilian Portuguese speakers carry over the future subjunctive after *cando* and *se* (*quando eu chegar* type), where Galician speech and the standard use the present subjunctive *cando chegue* [I]. French speakers put the future indicative after *cando* (French *quand* + future) [I]. English, Chinese and Hindi speakers lack a productive subjunctive and default to the indicative [I].
- **Teach and prove:** Choose-the-form in context (indicative or subjunctive, present or *-se*), typed fill-blank of the verb after a trigger, transform a main clause from present to past so the subordinate verb shifts tense. One productive use = a correct subjunctive form, correctly chosen tense, typed or said after a trigger in a free or semi-free answer.
- **Sources:** GLG Gramática, verb mood chapters [I]; Normas §17.1 (paradigms of the moods and tenses) [V Normas 23rd ed., https://publicacions.academia.gal/index.php/rag/catalog/download/252/248/152?inline=1, read 2026-12-09]; map B2 table [V-doc map].

### `inflected-infinitive-advanced`
- **Form:** Endings on the infinitive: zero, *-es*, zero, *-mos*, *-des*, *-en* (cantar, cantares, cantar, cantarmos, cantardes, cantaren) [V, gl.wikipedia Infinitivo_conxugado, 9 Dec 2026]. In regular verbs the forms coincide with the future subjunctive [V, same page]. Frames: preposition + inflected infinitive (*para*, *ao*, *antes de*, *despois de*, *sen*), and impersonal frames *é mellor*, *convén* + inflected infinitive [I].
- **Use:** Names the subject of an infinitive clause by its ending. It is used when the infinitive's subject differs from the main verb's, when its subject is expressed and separated from the main verb, and after a preposition [V, gl.wikipedia Infinitivo_conxugado]. When the subject is the same as the main verb's it is usually optional (and plain forms are common in speech) [I].
- **Pitfalls:** It is not used as part of a verb group: not on the infinitive after *querer*, *poder*, *saber*, *deixar*, whose subject is the whole verb group [V, gl.wikipedia Infinitivo_conxugado], nor after an auxiliary of a periphrasis [V, same page]. Brazilian Portuguese speakers know the form and may overuse it where Galician prefers the plain infinitive [I]. Spanish, French and English speakers avoid it and use *para que* + subjunctive everywhere, which is correct but unidiomatic in writing [I]. Chinese and Hindi speakers need the person endings drilled as a set [I].
- **Teach and prove:** Choose plain or inflected infinitive; typed fill-blank of the ending after a preposition; transform *para que* + subjunctive into preposition + inflected infinitive. One productive use = a correctly inflected infinitive in a required context (different subject after a preposition), typed or said.
- **Sources:** https://gl.wikipedia.org/wiki/Infinitivo_conxugado [V, read 9 Dec 2026]; GLG Gramática, infinitive chapter [I].

### `nominal-style`
- **Form:** Action nouns from verbs with *-ción* (plural *-cións*), *-mento*, *-axe* (feminine), *-dade*, *-anza*, *-dura*, plus noun chains with *de* and the contracted articles (*do*, *da*, *dos*, *das*) [I]. Typical news frames: noun + *de* + noun, passive *se*, participles as adjectives [I].
- **Use:** The dense style of news headlines, reports and administrative text, where a clause becomes a noun phrase; learners must read it at B2 and produce it in reports, not in speech [I]. Speech and informal writing prefer verbs [I].
- **Pitfalls:** Spanish speakers write *-ciones* for the plural (Galician *-cións*), *-dad* for *-dade* and make *-axe* nouns masculine (Galician *a viaxe*, *a paisaxe*, *a reportaxe*) [I]. Portuguese speakers write *-ção*/*-ções* [I]. English speakers overuse *de*-chains literally; Chinese and Hindi speakers find the noun-stacking hard to parse and need unpacking exercises [I].
- **Teach and prove:** Transform a verb into its action noun (typed), unpack a headline noun phrase into a clause (choose the paraphrase), spot the gender of *-axe* nouns. One productive use = a correctly formed and gendered action noun with its plural, typed in a report-style answer.
- **Sources:** GLG Gramática, word formation and noun phrase [I]; Normas §11 (plural rules) [V Normas 23rd ed., https://publicacions.academia.gal/index.php/rag/catalog/download/252/248/152?inline=1, read 2026-12-09].

### `relative-cuxo`
- **Form:** *cuxo*, *cuxa*, *cuxos*, *cuxas*, agreeing in gender and number with the thing possessed, not the possessor [I]. *o cal*, *a cal*, *os cales*, *as cales* after prepositions and in formal writing; neuter *o cal* / *o que* referring to a whole clause [I].
- **Use:** *cuxo* expresses possession in a relative clause (whose) and belongs to formal and written registers; *o cal* after longer prepositions (*segundo o cal*, *sen os cales*) and to avoid ambiguity [I]. In speech both are rare [I].
- **Pitfalls:** The spoken workaround *que* + possessive (*que o seu*) appears in natives' speech and in Spanish and Portuguese speakers' writing; teach it for recognition and *cuxo* for writing [I]. Spanish speakers write *lo cual* or *cuyo* spellings (Galician *o cal*, *cuxo* with *x*) [I]. English speakers make *cuxo* agree with the possessor, as English *whose* gives no cue [I]. Chinese and Hindi speakers, whose relative clauses work differently (pre-nominal *de*, *jo… vo*), need the structure built step by step [I].
- **Teach and prove:** Choose the form of *cuxo* by the possessed noun; combine two clauses with *cuxo* (choose the correct combination); typed fill-blank of *o cal*/*a cal* after a preposition. One productive use = a correctly agreeing *cuxo* or *o cal* form in a written answer.
- **Sources:** GLG Gramática, relatives [I]; Normas §15.5 (que, quen, cal, canto, cuxo) [V Normas 23rd ed., https://publicacions.academia.gal/index.php/rag/catalog/download/252/248/152?inline=1, read 2026-12-09].

### `clitic-placement-advanced`
- **Form:** Default enclisis (pronoun after the verb), proclisis after triggers (negation *non*, many adverbs such as *xa*, *tamén*, *aínda*, *só*, quantifiers, wh-words, subordinators) [I]. In verb groups the pronoun goes on the auxiliary or on the infinitive (pronoun on the infinitive or on the auxiliary) and before the auxiliary when a trigger precedes [I]. With an infinitive after a preposition both positions occur; proclisis is common with the inflected infinitive (proclisis with an inflected infinitive after *para*) [I]. Allomorphs: *lo*/*la* after verb forms in *-r* and *-s* (*facelo*), *no*/*na* after forms ending in a diphthong (*deuno*) [I].
- **Use:** Placement is grammatical, not stylistic, in plain clauses; in longer groups the choice of host is free, with written texts preferring the pronoun on the auxiliary [I]. Fronted focus elements trigger proclisis [I].
- **Pitfalls:** Spanish and French speakers put the pronoun before the conjugated verb in every plain clause (Spanish-style proclisis), the commonest error at all levels [I]. Brazilian Portuguese speakers do the same (Brazilian proclisis) [I]. Splitting the pronoun from the group or placing it after a gerund-auxiliary group wrongly is common for English, Chinese and Hindi speakers, who have no clitic model [I]. Learners forget the *-r* loss with *lo* (*facer* + *o* → *facelo*) [I].
- **Teach and prove:** Choose the pronoun position in sentences with and without triggers; typed fill-blank of verb + pronoun with allomorphs; transform a positive group into a negative one (pronoun moves). One productive use = a verb group with the pronoun correctly placed and spelled, typed or said, in a context that needs a placement decision.
- **Sources:** GLG Gramática, pronoun placement chapter [I]; Normas §15.1.2 (clitic allomorphs o/lo/no) [V Normas 23rd ed., https://publicacions.academia.gal/index.php/rag/catalog/download/252/248/152?inline=1, read 2026-12-09]; hyphen-free writing [I]; map contrast notes es, pt-BR, fr [V-doc map §5].

### `aspectual-periphrases`
- **Form:** *andar a* + infinitive (going around doing, repeatedly), *poñerse a* + infinitive and *botar a* + infinitive (start; *botar a* for sudden starts), *deixar de* + infinitive (stop), *volver* + infinitive, with or without *a* (again), *levar* + gerund (duration up to now), *levar* + participle (accumulated result, participle agreeing), *ir* + gerund (gradual change), *chegar a* + infinitive (culmination), *acabar de* + infinitive (just done) [I].
- **Use:** These groups carry aspect that Galician does not mark with a compound perfect; they are frequent in speech and media [I]. *levar* + gerund answers how long something has been going on, where English uses the present perfect continuous [I]. Pronouns may attach to the auxiliary or to the infinitive [I].
- **Pitfalls:** Spanish speakers use *empezar a* everywhere and *volver a* only; Galician also uses *volver* without *a* [I]. Spanish *llevar* + gerund transfers well, but Spanish *acabar de* and *dejar de* need the Galician spellings [I]. English and French speakers translate *have been doing* with a perfect that Galician lacks [I]. Brazilian Portuguese speakers use *estar* + gerund where Galician prefers *estar a* + infinitive (`estar-a-progressive`) [I]. Chinese and Hindi speakers map aspect particles (*le*, *zhe*; *rahā*) imperfectly onto these groups and need form-to-meaning drills [I].
- **Teach and prove:** Match each periphrasis to its meaning (choose); typed fill-blank of auxiliary plus preposition; Say-it scene targets about habits, starts and durations. One productive use = a correctly formed periphrasis (auxiliary, preposition, non-finite form) with the intended meaning, typed or said.
- **Sources:** GLG Gramática, verbal periphrases [I]; map B2 table [V-doc map].

### `past-unreal-conditions`
- **Form:** Protasis *se* + pluperfect subjunctive with *ter* or *haber* + participle (*tivese*, *houbese* + participle) [I]; apodosis compound conditional (*tería*, *habería* + participle) [I]. In some speech the simple pluperfect (*cantara*) can carry conditional meaning [I].
- **Use:** Counterfactual past (what would have happened). Compound tenses are much rarer in Galician than in Spanish or French; this is one of their core uses [I]. Speech often simplifies to the imperfect subjunctive and the simple conditional [I].
- **Pitfalls:** Spanish speakers use *-ra* in the protasis (*si hubiera* pattern) and write *hubiera*-type forms; Galician uses *tivese*/*houbese* [I]. English speakers put *would* in both clauses (*tería* after *se*) [I]. French speakers transfer the *plus-que-parfait* indicative after *se* [I]. Portuguese speakers carry over *tivesse* spelling (Galician *tivese*, single *s*) [I]. Chinese and Hindi speakers mark counterfactuality with particles and context and need the two-clause pattern drilled [I].
- **Teach and prove:** Choose-the-form for each clause; transform a real past condition into an unreal one; translate a short counterfactual from the native language. One productive use = a two-clause counterfactual with *se* + *tivese*/*houbese* + participle and a compound conditional, typed or said.
- **Sources:** GLG Gramática, compound tenses and conditional clauses [I]; map B2 table [V-doc map].

### `future-perfect-and-probability`
- **Form:** Future perfect *terei* / *haberei* + participle (rare in speech) [I]. Probability with the simple future for the present (*será*, *estará*) and the conditional for the past (*sería*, *estaría*) [I]. Also *haber de* + infinitive (*ha de*) and *deber de* + infinitive for probability [I].
- **Use:** Guessing ("it must be…", "it must have been…") is very frequent in speech and is mostly done with the simple future and conditional or *haber de*, not with compound forms [I]. The future perfect is a written and formal resource [I].
- **Pitfalls:** *ter* + participle in the present (*teño* + participle) means repeated action up to now, not a present perfect; English, Spanish and French speakers read it as *have done* [I]. Spanish speakers produce *habrá*-type forms (Galician *haberá*) [I]. Brazilian Portuguese speakers know *terei* + participle and overuse it [I]. Chinese and Hindi speakers express probability with adverbs (*yīnggāi*, *shāyad*) and need to see the tense doing the work [I].
- **Teach and prove:** Choose between certain and probable readings; transform an adverb-of-probability answer into a future or conditional of probability; recognition item for *teño* + participle meaning. One productive use = a probability guess with the future or conditional (or *haber de*) used appropriately in a typed or spoken answer.
- **Sources:** GLG Gramática, future and conditional, verbal periphrases [I]; map B2 table [V-doc map].

### `causative-facer-deixar`
- **Form:** *facer*, *deixar*, *mandar* + plain infinitive [I]. The causee is an object pronoun on the causative verb (*fíxoo*, *deixoulle*), with accusative or dative depending on whether the infinitive has its own object [I]. The infinitive here is not inflected (*deixar* is among the verbs whose infinitive complement takes no personal ending) [V, gl.wikipedia Infinitivo_conxugado, 9 Dec 2026].
- **Use:** Make someone do (*facer*), let (*deixar*), order or have something done (*mandar*); *mandar* + infinitive is the everyday way to have a service done [I]. Pronoun placement follows `clitic-placement-advanced` [I].
- **Pitfalls:** Spanish speakers use *hacer*-style dative patterns and proclisis; English speakers translate *have something done* with a participle [I]. Portuguese speakers may inflect the infinitive after *deixar* (possible in Portuguese) [I]. French speakers transfer *faire faire* well but place pronouns before *facer* [I]. Chinese speakers (*ràng*, *jiào*) and Hindi speakers (causative verb stems such as *-vā-*) need the separate causative verb pattern [I].
- **Teach and prove:** Choose the causative verb by meaning; typed fill-blank of causative + pronoun; translate a short causative from the native language. One productive use = a correctly formed causative with the right pronoun in the right place.
- **Sources:** GLG Gramática, causative constructions [I]; https://gl.wikipedia.org/wiki/Infinitivo_conxugado [V, 9 Dec 2026].

### `clefts-and-dislocation`
- **Form:** Clefts with *ser* + focus + relative: *quen* for people, *o que* / *a que* for things, *onde*, *cando*, *como* matching the focus [I]. *ser* agrees in tense with the main verb in careful style [I]. Dislocation: a fronted or postposed topic resumed by a clitic (object topic + *o*/*a*/*lle*) [I].
- **Use:** Focus on one element (contrast, correction) and topic marking, both frequent in speech and in TV news [I]. The resumptive clitic makes the fronted object grammatical [I].
- **Pitfalls:** French speakers use *que* for every cleft type (*é aquí que*, from *c'est ici que*), which Galician norm treats as non-standard [I]; Spanish speakers mostly transfer the matching frame (*es aquí donde*), with at most a colloquial tendency to *que* [I]. English speakers omit the resumptive pronoun after a fronted object [I]. Chinese speakers (topic-prominent) front topics easily but forget the clitic; Hindi speakers use focus particles (*hī*) and need the cleft frame [I].
- **Teach and prove:** Choose the correct relative for the focused element; transform a neutral clause into a cleft; spot the missing resumptive pronoun. One productive use = a cleft with matching relative or a dislocation with a correct resumptive clitic.
- **Sources:** GLG Gramática, focus and topic structures [I]; map B2 table [V-doc map].

### `news-and-media-vocab`
- **Form:** Band 5, topic words up to band 6 [V-doc: frequency/gl.md]: *xornal*, *xornalista*, *noticia*, *titular*, *reportaxe* (f.), *entrevista*, *informativo*, *cadea*, *emisión*, *rolda de prensa*, *enquisa* [I]. Media names as recognition: TVG, Radio Galega, G24 [V-doc brief §3.2].
- **Use:** Following TV and radio news and reading Galician outlets; production in summaries and opinion answers [I].
- **Pitfalls:** Spanish speakers use *periódico*, *reportaje* (m.) and *encuesta*; Galician prefers *xornal*, *a reportaxe*, *enquisa* [I]. Portuguese speakers spell *jornal*, *notícia* [I]. English *journal* is a false friend for *xornal* (newspaper) [I].
- **Teach and prove:** Match word to definition; typed fill-blank in a headline gap; Say-it summary of a clip. One productive use = the word used correctly (gender included) in a typed or spoken answer.
- **Sources:** Map §3 bands [V-doc map]; brief §3.2–3.3 [V-doc brief]; RAG dictionary for forms [I].

### `society-politics-vocab`
- **Form:** Band 5, topic words up to band 6 [V-doc: frequency/gl.md]: *Xunta*, *Parlamento*, *concello*, *deputación*, *alcalde*/*alcaldesa*, *goberno*, *eleccións*, *votación*, *lei*, *veciñanza*, *partido*, *sindicato*, *folga* [I]. Spanish-level institutions named in Galician (*Congreso*, *Goberno central*) [I].
- **Use:** Reading and listening to public debate; presented neutrally, with political topics never auto-published [V-doc brief §6].
- **Pitfalls:** Spanish speakers use *ayuntamiento*, *huelga*, *elecciones*; Galician *concello*, *folga*, *eleccións* [I]. English speakers confuse *concello* (municipality and its council) with a single council meeting [I]. Brazilian Portuguese *prefeito* does not map to *alcalde* by form [I].
- **Teach and prove:** Match institutions to roles; typed fill-blank in a news sentence frame; relay task from a clip. One productive use = correct use of the term in a summary or opinion answer.
- **Sources:** Brief §6 sensitivity notes [V-doc brief]; RAG dictionary [I].

### `business-and-economy-vocab`
- **Form:** Band 5, topic words up to band 6 [V-doc: frequency/gl.md]: *empresa*, *traballador*, *soldo*, *salario*, *paro*, *contrato*, *factura*, *cooperativa*, and Galicia's sectors: *pesca*, *lonxa*, *marisqueo*, *conserveira*, *gandería*, *estaleiro*, *téxtil* [I].
- **Use:** News about the economy and work; professional emails (`professional-writing-register`) [I].
- **Pitfalls:** Spanish speakers use *trabajador*, *sueldo*, *astillero* spellings; Galician uses *x*, *ll*, *ñ* spellings and its own words (*estaleiro*) [I]. Portuguese speakers write *empresa* correctly but *trabalhador* with *lh* [I]. English *factory* / *fábrica* is fine, but *a factura* is the bill (invoice) [I].
- **Teach and prove:** Word-to-picture or definition match; typed fill-blank; Say-it about a job. One productive use = the word used correctly in context.
- **Sources:** Map B2 description [V-doc map]; RAG dictionary [I].

### `science-environment-vocab`
- **Form:** Band 5, topic words up to band 6 [V-doc: frequency/gl.md]: *clima*, *cambio climático*, *contaminación*, *incendio*, *lume*, *monte*, *eucalipto*, *ría*, *marea*, *seca*, *enerxía eólica*, *aeroxerador*, *residuos* [I].
- **Use:** News about forest fires, the sea and energy, which are frequent Galician news topics [I].
- **Pitfalls:** *monte* in Galicia usually means hill or common woodland, not mountain only [I]. Spanish speakers write *energía*, *fuego*; Galician *enerxía*, *lume* [I]. *ría* is a specific coastal landform, not a river [I].
- **Teach and prove:** Definition match, typed fill-blank, short Say-it about weather or a fire report. One productive use = correct use in a summary.
- **Sources:** Map B2 description [V-doc map]; RAG dictionary [I].

### `arts-culture-vocab`
- **Form:** Band 5, topic words up to band 6 [V-doc: frequency/gl.md]: *literatura*, *poesía*, *novela*, *banda deseñada*, *gaita*, *pandeireta*, *festa*, *romaría*, *concerto*, *curtametraxe* (f.), *escritor*, *Día das Letras Galegas* [V-doc romance.md §6.1 for the day; I otherwise].
- **Use:** Talking about books, music and festivals; reading culture pages [I].
- **Pitfalls:** Spanish speakers say *cómic* and *cortometraje* (m.); Galician *banda deseñada* and *a curtametraxe* [I]. Portuguese speakers write *banda desenhada* [I]. *romaría* is a local religious-festive pilgrimage, not a romance [I].
- **Teach and prove:** Match, fill-blank, Say-it about a favourite artist. One productive use = correct use in context.
- **Sources:** docs/content-sources/by-language/romance.md §6.1 [V-doc]; brief §3.4 [V-doc]; RAG dictionary [I].

### `word-building`
- **Form:** Suffixes *-iño*/*-iña* (diminutive, affective), *-ón*/*-ona* (augmentative), *-eiro*/*-eira* (agent, container, tree), *-ción*, *-mento*, *-dade*, *-ble* (with *-bel* allowed: Normas §9.7) [V], *-aría* for the -ería suffix (Normas §9.20) [V]; prefixes *des-*, *re-*, *in-*/*im-*, *pre-*, *anti-* [I].
- **Use:** Recognising unknown words and building transparent ones; *-iño* is very frequent and affective in speech [I].
- **Pitfalls:** Spanish speakers use *-ito* and *-ero*; Galician *-iño*, *-eiro* [I]. Portuguese speakers use *-inho* (spelling *ñ* vs *nh*) [I]. English speakers miss the affective (not only small) meaning of *-iño* [I].
- **Teach and prove:** Build the derived word from a base (typed); choose the meaning of an affix. One productive use = a correctly formed derived word in context.
- **Sources:** GLG Gramática, word formation [I]; Normas §9.7 (*-bel*), §9.20 (*-aría*) [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101].

### `fast-speech-reductions`
- **Form:** Reduced *para* to *pra* and *para o* to *pro* in casual speech, vowel fusion at word boundaries, dropped final vowels, and shortened *está* in very casual speech [I]. Written contractions (*do*, *no*, *polo*, *co*, *cho*) are the base already taught [V-doc map A1–B1].
- **Use:** Understanding talk shows, podcasts and conversation at normal speed; production of *pra* is acceptable in casual speech [I].
- **Pitfalls:** Spanish speakers expect Spanish *pa* and *pal* and misparse *pra* [I]. Portuguese speakers recognise *pra* readily [I]. English, Chinese and Hindi speakers lose word boundaries in vowel fusion [I]. Not counted for level-up (pronunciation, D8) [V-doc map §1].
- **Teach and prove:** Listening-only items: transcribe a reduced chunk, choose the full form. Recognition only for scoring; speaking feedback only.
- **Sources:** Map §4 [V-doc map]; spoken-usage note [I].

### `sentence-intonation-galician`
- **Form:** Galician statement and question melodies, including a final rise-fall often heard in yes/no questions and the "sing-song" melody associated with western speech [I]. Described in Galician intonation studies (Fernández Rei; Regueira) [I].
- **Use:** Part of sounding natural; learners recognise the patterns and imitate them in Say-it [I].
- **Pitfalls:** Spanish speakers use a Spanish final rise for questions; English speakers transfer stress-timed rhythm; Chinese speakers may impose tone-like pitch on single syllables; Hindi speakers' final-rise questions may sound abrupt [I]. Pronunciation, not counted for level-up [V-doc map §1].
- **Teach and prove:** Listen-and-imitate with pitch contours shown; feedback only, never scored [V-doc map §4].
- **Sources:** Map §4 [V-doc map]; Regueira, ILG phonetics [I].

### `argument-connectors`
- **Form:** *en primeiro lugar*, *por unha banda… por outra banda*, *ademais*, *así mesmo*, *porén*, *non obstante*, *con todo*, *polo tanto*, *por conseguinte*, *xa que*, *dado que*, *en conclusión*, *en suma* [I].
- **Use:** Structure in essays, opinion pieces and formal speaking; *porén* and *non obstante* are written-formal, *con todo* is neutral [I].
- **Pitfalls:** Spanish speakers use *sin embargo*, *además*, *por lo tanto*, *por otra parte*; Galician *non obstante*/*con todo*, *ademais*, *polo tanto*, *por outra banda* [I]. Portuguese *porém* is spelled *porén* in Galician [I]. English and Chinese speakers overuse one connector [I].
- **Teach and prove:** Choose the connector for the relation; typed fill-blank in a paragraph; write a short argued paragraph. One productive use = a correctly chosen connector in a typed or spoken argument.
- **Sources:** GLG Gramática, connectors [I]; map B2 [V-doc map].

### `concession-and-opposition`
- **Form:** *aínda que* + indicative or subjunctive; *malia* + noun or infinitive and *malia que* + subjunctive; *a pesar de*; *mesmo que* + subjunctive; *por moito que* + subjunctive; *en cambio*, *pola contra* [I].
- **Use:** Conceding and contrasting in argument; mood after *aínda que* carries fact versus hypothesis [I].
- **Pitfalls:** *malia* is a preposition taking a noun directly, without *de*; Spanish speakers write *a pesar de* forms correctly but transfer *aunque* spelling [I]. Brazilian Portuguese speakers use *embora* (not Galician) [I]. French *malgré que* + subjunctive transfers [I].
- **Teach and prove:** Choose mood after *aínda que*; typed fill-blank with *malia*; join two clauses with a concessive. One productive use = a correct concessive frame with the right mood.
- **Sources:** GLG Gramática, concessive clauses [I].

### `facilitating-a-discussion`
- **Form:** Invitations and build-ons as short labels: *e ti?*, *que opinas?*, *que pensades?* (plural *vós*), *como dicías*, *seguindo con iso* [I].
- **Use:** Mediation in group talk; plural address to a group uses *vós* forms [I].
- **Pitfalls:** Spanish and Latin-American-trained speakers use *ustedes* forms; everyday plural is *vós* [V-doc map §5 es]. English speakers ask too directly; Hindi speakers may over-formalise [I].
- **Teach and prove:** Scene target: invite two characters to speak; choose-the-move item (which invitation fits). One productive use = a reply that contains at least one marker from the Form list, uses the *vós* plural for a group (or *vostede* where the scene requires it), and meets the LLM-rubric criterion "invites a named participant or builds on what they said".
- **Sources:** CEFR shared id [V-doc can-do.md]; map §5 [V-doc map].

### `hedging-and-nuance`
- **Form:** *poida que* + subjunctive, *quizais*/*quizá* + subjunctive or indicative, *ao mellor* + indicative, *se cadra* + indicative, *talvez*, conditional *diría*, *parece que* [I].
- **Use:** Softening claims in discussion; *se cadra* is very frequent and typically Galician in speech [I].
- **Pitfalls:** Spanish speakers use *a lo mejor* and *puede que*; Galician *ao mellor*, *poida que* [I]. Learners put the subjunctive after *ao mellor* (indicative) [I]. Portuguese speakers use *talvez* + subjunctive only [I].
- **Teach and prove:** Choose the mood after each hedge; Say-it a softened opinion. One productive use = a hedge with correct mood.
- **Sources:** GLG Gramática, modality [I].

### `online-collaboration`
- **Form:** *ligazón*, *arquivo*/*ficheiro*, *compartir*, *descargar*, *subir*, *editar*, *comentario*, *videochamada*, *anexo* [I].
- **Use:** Shared documents, chats and video calls with several people [I].
- **Pitfalls:** Spanish speakers use *enlace* and *archivo* spellings; Galician *ligazón*, *arquivo* [I]. Portuguese *ligação* means call, not link [I].
- **Teach and prove:** Scene target in a group chat; fill-blank. One productive use = a correct message in a collaboration scene.
- **Sources:** CEFR shared id [V-doc can-do.md]; RAG dictionary [I].

### `polite-disagreement`
- **Form:** *non estou de acordo*, *en parte*, *si, pero*, *con todo*, *entendo*, with conditional softening (*diría*) and *mais* (but, formal) [I].
- **Use:** Disagreeing without offence; Galician conversational style values indirectness (see `irony-and-understatement`) [I].
- **Pitfalls:** *mais* (but) vs *máis* (more) is a diacritic pair [I]. Spanish speakers say *estar de acuerdo*; Galician *estar de acordo* [I]. English speakers are too blunt with a bare *non* [I].
- **Teach and prove:** Scene target: disagree with a character's opinion; choose the softest acceptable reply. One productive use = a reply that contains a Form marker of partial agreement or softening (*en parte*, *si, pero*, conditional), the scene's address form, and meets the LLM-rubric criterion "states the disagreement and a reason without a bare *non*".
- **Sources:** CEFR shared id [V-doc can-do.md]; Normas §2.7.1 (diacritic accents) [V Normas 23rd ed., https://publicacions.academia.gal/index.php/rag/catalog/download/252/248/152?inline=1, read 2026-12-09].

### `reformulating`
- **Form:** *ou sexa*, *é dicir*, *mellor dito*, *isto é*, *quero dicir* [I].
- **Use:** Clarifying and correcting one's own or another's wording in speech and writing [I].
- **Pitfalls:** Spanish *o sea*, *es decir* produce *o sexa* or *es dicir* hybrids [I]. Portuguese *ou seja* gives *ou seja* spelling [I].
- **Teach and prove:** Choose the reformulation marker; Say-it a rephrasing. One productive use = a correct marker in context.
- **Sources:** CEFR shared id [V-doc can-do.md]; map B2 [V-doc map].

### `relaying-detailed-arguments`
- **Form:** Reporting verbs *afirmar*, *negar*, *sinalar*, *defender*, *argumentar*, *engadir*, *concluír*, *suxerir*, *recoñecer*, *asegurar*, *explicar*, with indirect speech tense shifts and *segundo* [I]; backshift of a reported preterite to the simple pluperfect (-ra form, `pluperfect-simple`) or to ter or haber plus participle [I]. This entry carries the B2 part of reported speech (coverage row g-reported-speech-full).
- **Use:** Mediation: passing on the arguments of a complex text or clip in Galician [I].
- **Pitfalls:** Tense backshift and *que* + subjunctive after reported requests; Spanish speakers use *según* spelling; English speakers repeat *dixo* only [I].
- **Teach and prove:** Summarise a short text's arguments (typed); choose the reporting verb. One productive use = a relayed argument with a correct reporting verb and tense.
- **Sources:** CEFR shared id [V-doc can-do.md].

### `structuring-an-argument`
- **Form:** Thesis, reasons, examples and conclusion, with the connectors of `argument-connectors` and *por exemplo*, *en definitiva* [I].
- **Use:** Opinion essays and spoken presentations [I].
- **Pitfalls:** Spanish speakers write *por ejemplo*; Galician *por exemplo* [I]. Chinese and Hindi essay structures (delayed thesis) may need the thesis-first convention made explicit [I].
- **Teach and prove:** Order the parts of an argument (choose); write a four-part paragraph. One productive use = a short argument with thesis and supported reason.
- **Sources:** CEFR shared id [V-doc can-do.md].

### `verb-noun-collocations`
- **Form:** *tomar unha decisión*, *facer unha pregunta*, *botar unha man*, *ter en conta*, *levar a cabo*, *prestar atención*, *dar un paseo*, *botar de menos* [I].
- **Use:** Fixed pairs that natives use in place of single verbs; essential for natural writing [I].
- **Pitfalls:** Spanish *echar* maps to Galician *botar* (*botar unha man*, *botar de menos*) [I]. English speakers translate *make a decision* (*facer unha decisión*) [I]. French *prendre une décision* transfers well [I].
- **Teach and prove:** Choose the verb for the noun; typed fill-blank. One productive use = a correct collocation in context.
- **Sources:** CEFR shared id [V-doc can-do.md]; RAG dictionary [I].

### `professional-writing-register`
- **Form:** Openings *Estimado/a*, *Prezado/a*; closings *Un cordial saúdo*, *Atentamente*; *Asunto*, *achegar* (attach, enclose), *en relación con*, *disposición* (offering availability); *vostede*/*vostedes* forms [I].
- **Use:** Work emails, reports and applications in Galician [I].
- **Pitfalls:** Spanish speakers write *adjunto* and *saludo*; Galician *achego*/*adxunto*, *saúdo* [I]. English speakers use first names too early [I]. Hindi speakers over-formalise [I].
- **Teach and prove:** Choose the opening and closing for a recipient; write a short work email. One productive use = a correctly framed professional message.
- **Sources:** CEFR shared id [V-doc can-do.md]; map formal-register (B1) [V-doc map].

## C1

### `regional-grammar-variation`
- **Form:** Plurals of nouns in *-n*: standard *-ns* (*camións*, *cans*), with regional types in *-s* (*camiós*) and *-is* (*camiois*) in western and central areas [I]. Second person singular preterite: standard *-ches* (*cantaches*), with regional *-che*, *-ste*, *-stes* [I]. Pronouns: regional *tu* beside standard *ti*; *che* used as a direct object in parts of the west and *te* as an indirect object in parts of the east [I]. The ILG describes three dialect blocs: western, central and eastern [I].
- **Use:** Understanding speakers from the whole territory in news interviews, series and conversation. Regional forms are accepted in grading and taught for recognition, never marked wrong [V-doc map header]. Production keeps the standard forms.
- **Pitfalls:** Learners of every native group take a regional form for an error, or copy it into formal writing [I]. Spanish speakers generalise *-stes* for the second person singular because of Spanish *-ste* [I]. Brazilian Portuguese speakers recognise *tu* readily and may prefer it to *ti* in production [I]. English, Chinese and Hindi speakers, who meet Galician mostly through standard learner audio, struggle most with the *-n* plural types [I].
- **Teach and prove:** Listening items: hear a regional form in a clip and choose its standard equivalent; sort forms by bloc. Recognition only for the regional forms; productive use is checked on the standard forms in other concepts.
- **Sources:** Variety note in map C1 [V-doc map]; ILG, *Atlas Lingüístico Galego* (ALGa), and Fernández Rei, *Dialectoloxía da lingua galega* [I].

### `norm-and-usage`
- **Form:** Points where common speech departs from the RAG norm: proclisis in plain clauses (pronoun before the verb), *te*/*che* confusion, Spanish-origin forms such as *bueno* and *vale* [V-doc brief §1], hypercorrections that avoid Spanish-looking forms that are in fact standard [I]. The normative forms: enclisis by default, *te* direct and *che* indirect object, standard words (*ben*, *de acordo*) [I].
- **Use:** The learner recognises common usage without judgement and applies the norm in formal writing, exactly the map's policy [V-doc map header]. In spoken practice the grader never marks frequent contact forms wrong; in written tasks it suggests the standard word [V-doc map header].
- **Pitfalls:** Spanish speakers do not notice contact forms because they coincide with Spanish [I]. Advanced learners of all groups over-apply the norm and "correct" native speech, which Okiri never does [V-doc brief §6]. Brazilian Portuguese speakers produce hypercorrect Portuguese-like forms in an effort to avoid Spanish [I].
- **Teach and prove:** Rewrite a casual message into normative written Galician (typed transform); spot-the-contact-form in a transcript (choose). One productive use = a normative form produced correctly in a formal-writing task where common speech differs.
- **Sources:** Normas [I]; brief §1 and §6 [V-doc]; map header policy and `contact-forms-in-speech` [V-doc map].

### `future-subjunctive-recognition`
- **Form:** Built on the preterite stem with the same endings as the inflected infinitive: *andar*, *andares*, *andar*, *andarmos*, *andardes*, *andaren*; in regular verbs it coincides with the inflected infinitive, not in verbs with an irregular preterite stem (*puxer*, *puxeres*, *puxermos*, *puxerdes*, *puxeren*) [V, gl.wikipedia Futuro_de_subxuntivo, 9 Dec 2026].
- **Use:** In Galician it has been displaced by other subjunctive forms and by the present indicative; it survives weakly in speech, in nineteenth-century literature, in formal language, and in fixed sayings and popular songs [V, same page]. Legal and administrative texts are where a learner most likely meets it [I].
- **Pitfalls:** Learners read *puxer*-type forms as misprints or infinitives; Spanish speakers know the category only from fossil legal phrases [I]. Brazilian Portuguese speakers know it as a living form and may produce it, where Galician speech uses the present subjunctive (see `subjunctive-in-all-clauses`) [I]. English, French, Chinese and Hindi speakers have no equivalent [I].
- **Teach and prove:** Reading items: identify the form in a cited legal or literary passage and choose its present-subjunctive equivalent. Recognition only.
- **Sources:** https://gl.wikipedia.org/wiki/Futuro_de_subxuntivo [V, read 9 Dec 2026]; Normas §17.1 (futuro de subxuntivo "desaparecido da fala viva", kept in legal language; forms in the paradigm) [V Normas 23rd ed., https://publicacions.academia.gal/index.php/rag/catalog/download/252/248/152?inline=1, read 2026-12-09].

### `formal-written-syntax`
- **Form:** Absolute participle clauses (participle agreeing with its noun, placed first); inflected infinitive clauses after *ao*, *logo de*, *despois de*, *tras*; proclisis after fronted elements; long noun phrases with *o devandito*, *o referido*, *conforme a*, *nos termos de*, *mediante* [I].
- **Use:** Legal, administrative and academic prose. Read fluently at C1 and produced in formal tasks; never needed in speech [I].
- **Pitfalls:** Spanish speakers write *dicho* or *susodicho* and *según lo dispuesto* calques, instead of *devandito* and Galician spellings [I]. Brazilian Portuguese speakers handle absolute participles and inflected infinitives well but misplace pronouns (proclisis everywhere) [I]. English speakers break long noun phrases at the wrong *de*; Chinese and Hindi speakers need parse-the-sentence practice for the right-branching noun phrases [I]. French speakers transfer absolute participles well [I].
- **Teach and prove:** Unpack a formal sentence (choose the plain paraphrase); transform a temporal clause into an absolute participle or an inflected-infinitive clause. One productive use = a correct absolute participle or inflected-infinitive clause in a typed formal text.
- **Sources:** GLG Gramática, subordinate clauses and non-finite forms [I]; map C1 [V-doc map].

### `academic-lexicon`
- **Form:** Band 6, topic words up to band 7 from the companion [V-doc: frequency/gl.md]: *análise* (f.), *hipótese* (f.), *eido* (field), *achega* (contribution), *salientar* (stress, point out), *abordar*, *ámbito*, *enfoque*, *xeito* [I].
- **Use:** Academic and specialist texts and formal presentations [I].
- **Pitfalls:** Spanish speakers make *análise* masculine (Spanish *el análisis*) and write *-sis* [I]. *achega* is a false friend for Spanish speakers, who read it as approach [I]. Brazilian Portuguese speakers get *análise* and *hipótese* right (feminine in Portuguese too), a positive transfer [I]. English speakers misread *eido* and *salientar* as unknown and need them glossed [I].
- **Teach and prove:** Definition match, gender choice, typed fill-blank in an abstract. One productive use = the word used correctly, gender included, in a formal answer.
- **Sources:** Map §3 bands [V-doc map]; RAG dictionary [I].

### `proverbs-and-references`
- **Form:** Labels *refrán* and *dito*; proverb families about weather, months, saints' days, farming and the sea; the widely known saying about *meigas* (witches) [I]. In lessons a proverb is quoted only from a cited source [V-doc STANDARD ground rules].
- **Use:** Recognising proverbs in conversation, media and literature, and using a few naturally [I].
- **Pitfalls:** Spanish speakers assume a shared proverb has the Spanish form and wording [I]. English, Chinese and Hindi speakers translate word by word and miss the figurative meaning [I]. Brazilian Portuguese speakers recognise many cognate proverbs, a positive transfer [I].
- **Teach and prove:** Match a cited proverb to its meaning; choose the situation it fits. Recognition first; one productive use = a cited proverb used in a fitting context.
- **Sources:** Map C1 [V-doc map]; romance.md §6 on the oral tradition [V-doc]; a proverb collection to be named and cited before content uses one [I]; interim source and licence as in `idioms` (owner decision, map §6 item 11), minimum seed 30 proverbs at C1.

### `synonym-precision`
- **Form:** Near-synonym sets with register or meaning differences: *ollar* / *mirar* / *ver*; *acadar* / *conseguir* / *lograr*; *rapaz* / *neno*; *abondo* / *moito*; *xeito* / *maneira* / *modo* [I].
- **Use:** Choosing the precise word for register and nuance in writing [I].
- **Pitfalls:** Spanish speakers pick the form closest to Spanish (*conseguir*, *mirar*, *manera*) and never the Galician-specific option [I]. English and Chinese speakers do not hear register differences between near-synonyms [I]. *abondo* means enough as well as a lot, a trap for all groups [I].
- **Teach and prove:** Choose the best word for a context; explain the difference (choose an explanation). One productive use = a context-appropriate choice in a typed answer.
- **Sources:** RAG dictionary [I].

### `portuguese-continuum`
- **Form:** Shared medieval Galician-Portuguese origin [I]. Spelling correspondences: Galician *ñ* / Portuguese *nh*, *ll* / *lh*, *z* or *c* / *ç*, *-ción* / *-ção*, *non* / *não* [I]. Words that differ: *grazas* / *obrigado* [I]. *rapariga* is shared: neutral (girl) in Galician and in Portugal [I].
- **Use:** Reading Portuguese texts and understanding the shared history; presented neutrally [V-doc brief §6].
- **Pitfalls:** Brazilian Portuguese speakers write Portuguese spellings, which the grader marks as spelling slips with the RAG form shown [V-doc brief §1]. *rapariga* is a neutral word for girl in Galician and Portugal but vulgar in Brazil [I], so Brazilian speakers avoid it. Spanish speakers overestimate how much Portuguese they understand [I]. English, French, Chinese and Hindi speakers benefit from the correspondence table as a reading key [I].
- **Teach and prove:** Read a short cited Portuguese text and answer in Galician; match spellings across the two norms. One productive use = a correct Galician equivalent produced for a Portuguese form.
- **Sources:** Map C1 [V-doc map]; brief §1 and §6 [V-doc].

### `expressive-intonation`
- **Form:** Pitch range, vowel lengthening and final contours for surprise, irony and warmth, often with interjections *home*, *muller*, *ai*, *vaia* [I].
- **Use:** Understanding attitude in speech, essential for *retranca* [I].
- **Pitfalls:** All groups miss irony carried by intonation alone [I]. Chinese speakers may hear pitch movement as lexical [I]. English speakers use a wider pitch range that sounds exaggerated [I]. Pronunciation, not counted for level-up [V-doc map §1].
- **Teach and prove:** Listening: choose the attitude of a line; Say-it imitation with feedback only, never scored [V-doc map §4].
- **Sources:** Map §4 [V-doc map]; Regueira, ILG phonetics [I].

### `debate-and-persuasion`
- **Form:** Rebuttal and persuasion markers: *pola contra*, *en realidade*, *con todo*, *de feito*, *non obstante*, rhetorical questions, the conditional for concessions [I].
- **Use:** Persuading and rebutting in a debate or opinion piece [I].
- **Pitfalls:** Spanish speakers use *por el contrario* and *de hecho*; Galician *pola contra*, *de feito* [I]. Portuguese speakers write *de fato* [I]. English speakers rebut too directly for a Galician panel [I]. Pragmatic: Chinese and Hindi speakers may soften a rebuttal until it reads as agreement; French speakers may rebut with a rhetorical question the panel reads as sarcasm [I].
- **Teach and prove:** Scene target: rebut a character's claim; choose the strongest rebuttal. One productive use = a reply that contains a Galician rebuttal marker from the Form list (not its Spanish form), and meets the LLM-rubric criterion "names the opposing claim and gives one reason against it".
- **Sources:** CEFR shared id [V-doc can-do.md].

### `explaining-cultural-references`
- **Form:** Reference labels: *morriña*, *retranca*, *Camiño de Santiago*, *queimada*, *magosto*, *Entroido*, *San Xoán*, *Día das Letras Galegas* (17 May) [V-doc romance.md §6.1 for the date; I otherwise].
- **Use:** Explaining Galician references and customs to outsiders (mediation) [I].
- **Pitfalls:** Over-romanticising or leaning on stereotypes (rain, never answering straight), which the brief tells Okiri to avoid [V-doc brief §6]. Spanish speakers assume Galician customs equal Spanish ones [I].
- **Teach and prove:** Mediation task: explain a custom in Galician to an outsider character; choose-the-explanation item. One productive use = a typed or spoken explanation that names the reference from the Form list, gives at least one factual element taken from the cited source, and meets the LLM-rubric criterion "no stereotype from the brief's avoid list".
- **Sources:** Brief §6 [V-doc]; romance.md §6.1 [V-doc].

### `idiomatic-fluency`
- **Form:** Galician adverbial idioms: *a esgalla* and *a cachón* (in plenty), *de cotío* (daily), *de socato* (suddenly), *ás agachadas* (secretly), and verb idioms such as *botar unha man* [I].
- **Use:** Natural colloquial speech and informal writing [I].
- **Pitfalls:** Spanish speakers substitute Spanish idioms in Galician spelling [I]. Learners overuse idioms in formal text [I]. Portuguese speakers know *às escondidas* and miss *ás agachadas* [I].
- **Teach and prove:** Match idiom to meaning; Say-it in a scene. One productive use = an idiom used naturally in a fitting context.
- **Sources:** RAG dictionary [I]; every idiom checked in the interim source named in `idioms` before items use it (owner decision, map §6 item 11).

### `irony-and-understatement`
- **Form:** *retranca*: ironic, ambiguous, non-committal humour [V-doc map C1]. Markers: answering a question with a question, *depende*, understatement, deadpan intonation [I].
- **Use:** Recognising retranca and, carefully, using it [I].
- **Pitfalls:** Literal readings by all groups; Chinese and Hindi speakers may read it as evasive or rude [I]. The stereotype of Galicians never answering straight is not reinforced [V-doc brief §6].
- **Teach and prove:** Listening: choose the intended meaning of a cited exchange. Recognition first; one productive use = an understated reply judged appropriate in a scene.
- **Sources:** Map C1 placement note [V-doc map]; brief §6 [V-doc].

### `steering-a-discussion`
- **Form:** *volvendo ao tema*, *en resumo*, *imos ao seguinte*, open questions to the group with *vós* forms (*que pensades?*) [I].
- **Use:** Guiding a group with open questions and summaries [I].
- **Pitfalls:** Spanish speakers use *ustedes* forms where everyday plural address is *vós* [V-doc map §5]. English speakers interrupt too directly [I].
- **Teach and prove:** Scene target: steer a group back to the topic and sum up; choose-the-move item. One productive use = a reply that contains a Form marker (*volvendo ao tema*, *en resumo*), uses the address form the scene requires, and meets the LLM-rubric criterion "returns to the stated topic or restates the points so far".
- **Sources:** CEFR shared id [V-doc can-do.md]; map §5 [V-doc map].

### `storytelling-and-anecdote`
- **Form:** Preterite for events, imperfect for background, simple pluperfect *-ra* for earlier events in written narrative, sequencing markers *entón*, *de socato*, *ao final* [I].
- **Use:** Telling anecdotes and *contos* with timing [I].
- **Pitfalls:** Spanish and French speakers use a compound past for recent events; Galician uses the simple preterite [V-doc map §5]. Spanish speakers read *-ra* as a subjunctive [V-doc map §5 es]. Chinese speakers under-mark tense [I].
- **Teach and prove:** Retell a cited story (Say-it); fill-blank of narrative tenses. One productive use = a well-sequenced anecdote with correct preterite/imperfect choices.
- **Sources:** CEFR shared id [V-doc can-do.md]; map §5 [V-doc map].

### `synthesis-of-sources`
- **Form:** *segundo*, *de acordo con*, *mentres que*, *por unha banda… por outra*, reporting verbs [I].
- **Use:** Combining several sources into one account [I].
- **Pitfalls:** Spanish speakers write *según*; Galician *segundo* [I]. English speakers chain quotations without synthesis [I]. Pragmatic: Chinese speakers may leave sources implicit through zero anaphora, and Hindi speakers may place the overall claim last; Galician academic synthesis states the overall point early and attributes each claim [I].
- **Teach and prove:** Write a synthesis of two short cited texts. One productive use = a synthesis attributing both sources correctly.
- **Sources:** CEFR shared id [V-doc can-do.md].

### `wordplay-and-humour`
- **Form:** Puns on Galician–Spanish doublets, on open and closed vowel homographs, and on diacritic pairs (*máis* / *mais*) [I].
- **Use:** Understanding comedy, satire and online humour [I].
- **Pitfalls:** Learners miss vowel-quality puns, which writing does not show [I]. Spanish speakers miss jokes built on doublets; Portuguese speakers miss jokes built on Galician-specific words [I].
- **Teach and prove:** Explain a cited joke (choose the explanation). Recognition first; one productive use = a pun explained correctly in the learner's own words.
- **Sources:** CEFR shared id [V-doc can-do.md].

### `written-cohesion`
- **Form:** Reference and linking devices: *o devandito*, *este último*, *o cal*, *deste xeito*, *en consecuencia*, *así mesmo* [I].
- **Use:** Linking ideas across long texts [I].
- **Pitfalls:** Repeating nouns instead of referring; Spanish speakers write *dicho* for *devandito* [I]. Chinese speakers, used to zero anaphora, omit referents [I].
- **Teach and prove:** Rewrite a choppy text with cohesive devices. One productive use = a correct cohesive device in a typed text.
- **Sources:** GLG Gramática, connectors and reference [I].

### `register-switching`
- **Form:** Address *ti* / *vostede* / *vós* / *vostedes*; softeners *home*, *muller*; diminutives; formal versus casual vocabulary [I].
- **Use:** Moving between formal, neutral and casual speech in one interaction [I].
- **Pitfalls:** Spanish speakers use *ustedes* for any group [V-doc map §5 es]. Hindi speakers map three levels of you onto two [V-doc map §5 hi]. English speakers stay in one register [I].
- **Teach and prove:** Rewrite a message for a different audience; Say-it the same request to two characters. One productive use = a correct register switch.
- **Sources:** CEFR shared id [V-doc can-do.md]; map §5 [V-doc map].

### `online-tone-and-register`
- **Form:** Sign-offs *unha aperta*, *bicos*; *grazas*; common abbreviations and emoji conventions [I].
- **Use:** Adapting tone to platform and audience [I].
- **Pitfalls:** Spanish speakers write *un abrazo*, Portuguese speakers *abraço*; Galician *unha aperta* [I]. Learners are too formal in chats and too familiar in comments to strangers [I].
- **Teach and prove:** Write the same message for two platforms. One productive use = an appropriately toned post.
- **Sources:** CEFR shared id [V-doc can-do.md].

### `strong-language-awareness`
- **Form:** Swear words heard in films and online: *carallo* (very frequent and versatile), *merda*, *hostia*, *cona* [I].
- **Use:** Recognition in media; learners need to gauge strength, not produce [I].
- **Pitfalls:** Learners over-use *carallo* because it is frequent in media [I]. Spanish speakers misjudge strength by Spanish equivalents [I]. Brazilian Portuguese speakers misjudge *cona* by Portuguese use [I].
- **Teach and prove:** Rate strength and register of a heard word (choose). Recognition only.
- **Sources:** Spoken-usage note [I].

### `literary-and-journalistic-register`
- **Form:** Features: simple pluperfect *-ra*, consistent enclisis, inflected infinitive, *mais* (but), *porén*, *xa que logo*, nominal style [I].
- **Use:** Reading the Galician press (Nós Diario, Praza) and literary prose [V-doc brief §3.3 for the outlets].
- **Pitfalls:** Spanish speakers misread *cantara* as a subjunctive [V-doc map §5 es]. English speakers find long sentences hard to parse [I].
- **Teach and prove:** Identify register features in a cited passage (choose). Recognition first; one productive use = a short text written in journalistic style with correct features.
- **Sources:** Brief §3.3 [V-doc]; GLG Gramática [I].

### `reintegrationist-spelling-recognition`
- **Form:** Spellings *nh*, *lh*, *ç*, *-çom* or *-ção*, etymological *g*/*j*, *ss* [I]; promoted by AGAL among others [I].
- **Use:** Reading texts written in the reintegrationist norms; Okiri teaches and grades the RAG norm and presents the debate neutrally [V-doc map C1; brief §6].
- **Pitfalls:** Learners take these texts for Portuguese or for errors [I]. Brazilian Portuguese speakers find them easiest and may carry the spellings into graded writing [V-doc map §5 pt-BR].
- **Teach and prove:** Read a cited text and answer content questions; map spellings to RAG forms. Recognition only.
- **Sources:** Map C1 [V-doc map]; brief §6 [V-doc].

### `familiar-speech-and-slang`
- **Form:** Familiar words *rapaz*, *rapaza*, *neno*, softeners *home*, *muller*; intensifiers *moi*, *ben* (*ben bo*), *de carallo*, *a tope*; Spanish-origin slang heard in young speech [I].
- **Use:** Recognised in media and conversation, used with care in casual scenes [I]. Spanish-origin slang is taught without judgement [V-doc map policy].
- **Pitfalls:** Learners use slang in neutral contexts [I]. Spanish speakers assume all Spanish slang works in Galician [I].
- **Teach and prove:** Recognition first (choose the meaning); scene targets for casual production. One productive use = a familiar word used appropriately in a casual scene.
- **Sources:** Spoken-usage note [I]; map header [V-doc map].

## C2

### `grammar-for-style`
- **Form:** Choices the norm allows: inflected or plain infinitive where both are grammatical (same-subject clauses); *ter* or *haber* as the auxiliary of compound forms (*tería* / *habería* + participle); simple pluperfect (*cantara*) or compound (*tiña cantado*, *había cantado*); pronoun on the auxiliary or on the infinitive in verb groups [I].
- **Use:** Choosing among allowed forms for rhythm, clarity, emphasis and register in formal prose and careful speech. The simple pluperfect and consistent use of the inflected infinitive read as literary and elevated [I].
- **Pitfalls:** Spanish speakers default to *haber* compounds and avoid the simple pluperfect; Brazilian Portuguese speakers default to *ter* and overuse the inflected infinitive [I]. French and English speakers overuse compound pasts generally [I]. Chinese and Hindi speakers tend to settle on one safe form and need side-by-side contrasts of effect [I].
- **Teach and prove:** Rewrite a passage for a stated effect (more formal, more literary, plainer); choose which of two allowed versions fits a genre. One productive use = an allowed variant correctly formed and chosen for a stated effect.
- **Sources:** GLG Gramática, compound tenses and infinitive [I]; map C2 [V-doc map].

### `connotation-and-nuance`
- **Form:** Words with strong connotation in Galician: *labrego* (farmer or peasant, proud or pejorative by context), *aldea* against *vila*, affective *-iño* (warmth or condescension), *parvo* (from teasing to insulting) [I]. Scope: a few hundred C2 words at the ~12,000+ band of map §3 [V-doc map].
- **Use:** Reading literature and opinion writing, and choosing words with the intended colour [I].
- **Pitfalls:** All groups miss pejorative or affective overtones [I]. Spanish speakers transfer Spanish connotations (*aldea*, *-ito*) [I]. Brazilian Portuguese speakers transfer *-inho* irony well, a positive transfer [I].
- **Teach and prove:** Choose the connotation of a word in a cited context; pick the word that fits a stated attitude. One productive use = a word chosen for its connotation in a typed text.
- **Sources:** RAG dictionary [I]; map §3 [V-doc map].

### `rare-and-literary-lexicon`
- **Form:** Rural, maritime and weather words of literature and rural speech: *orballo* and *poalla* (drizzle), *brétema* (mist), *treboada* (storm), *nordés* (north-east wind), *corredoira* (lane), *hórreo* (granary), *lareira* (hearth) [I]. Galician is known for many words for kinds of rain [I].
- **Use:** Reading poetry, novels and rural memoirs; understanding older speakers [I].
- **Pitfalls:** No native group has these words; Spanish speakers guess from Spanish cognates wrongly (*hórreo* is shared, most others are not) [I]. Learners use them in neutral modern texts, where they sound poetic [I].
- **Teach and prove:** Match word to picture or definition; read a cited literary passage. Recognition first; one productive use = a literary word used in a descriptive writing task.
- **Sources:** RAG dictionary [I].

### `prosody-for-precision`
- **Form:** Contrastive stress to mark focus; stress-distinguished diacritic pairs *é* / *e*, *máis* / *mais*, *só* / *so*, *nós* / *nos*, *vós* / *vos* [I]; intonation for parentheticals and lists [I].
- **Use:** Carrying fine distinctions of focus and contrast in speech [I].
- **Pitfalls:** Chinese and Hindi speakers produce flat or syllable-timed contours; English speakers reduce unstressed vowels, which Galician does not [V-doc map §4]. French speakers put phrase-final stress everywhere [V-doc map §5 fr]. Not counted for level-up [V-doc map §1].
- **Teach and prove:** Listen and choose the focused word; Say-it imitation. Feedback only, never scored [V-doc map §4].
- **Sources:** Normas §2.7.1 (diacritic accents) [V Normas 23rd ed., https://publicacions.academia.gal/index.php/rag/catalog/download/252/248/152?inline=1, read 2026-12-09]; map §4 [V-doc map].

### `regional-accents`
- **Form:** The gheada (a breathy h-like sound for *g*), seseo, open and closed vowel differences, and the melodies of the western, central and eastern blocs, coast and inland [I]. Galician is also spoken in western Asturias, El Bierzo and Sanabria [I].
- **Use:** Following regional speakers at speed in interviews, series and comedy; all regional accents are accepted [V-doc map header].
- **Pitfalls:** Spanish speakers hear the gheada as Spanish *j* and misparse words [I]. English, Chinese and Hindi speakers lose words in western sing-song melodies [I]. Not counted for level-up [V-doc map §1].
- **Teach and prove:** Listening items: transcribe or choose the word heard in a regional clip. Listening only; never scored for production.
- **Sources:** ALGa (ILG) [I]; map §4 [V-doc map].

### `older-spellings`
- **Form:** Spellings before the 1982 norms, as in Rosalía de Castro's *Cantares gallegos* (the title shows the older *ll* spelling, modern *galegos*) [V-doc romance.md §6.1]; apostrophes in contracted forms and Spanish-based spelling habits in nineteenth-century texts [I].
- **Use:** Reading the Rexurdimento and early twentieth-century texts in original editions [I].
- **Pitfalls:** Learners copy old spellings into graded writing; Spanish speakers find them easy to read and so do not notice the difference from the norm [I].
- **Teach and prove:** Read a cited older passage and map forms to modern spelling (choose). Recognition only (register category since the review of 2026-12-09; not counted for level-up until FE-21).
- **Sources:** romance.md §6.1 [V-doc]; history of the norms [I].

### `letters-and-diacritics-history`
- **Form:** The RAG/ILG norms of 1982, revised in 1995 and 2003 [V-doc map header, itself V secondary]. Double forms in the current norms: *-ble* or *-bel* (*amable* or *amábel*; plural *-bles* or *-beis*) (Normas §9.7) [V]; *-aría* preferred for the -ería suffix generally (*enxeñaría*, *cervexaría*, *panadaría*, *libraría*) (Normas §9.20) [V]; *Galiza* a legitimate Galician form beside *Galicia*, the official name (Normas §9.1) [V]; *ao* or *ó* as the contraction of *a* + *o* (Normas §14.1.2.1) [V]. Which of these were new in 2003 is [V, secondary: Cadernos de Lingua summary, map §7].
- **Use:** Understanding why texts from different years spell differently and which forms are current [I].
- **Pitfalls:** Learners mix forms from different norm versions; Spanish speakers favour *-ble* and *-ería*, Portuguese speakers *-vel* [I]. Recognition only: not counted for level-up until the owner's FE-21 exemption (register category since the review of 2026-12-09) [V-doc map §1].
- **Teach and prove:** Choose the current form; date a cited text by its spelling. Recognition first; typed spelling of current forms is checked elsewhere.
- **Sources:** Map header and §7 [V-doc map]; Normas §9.1, §9.7, §9.20, §14.1.2.1 [V, read 2026-12-09, https://publicacions.academia.gal/index.php/rag/catalog/download/216/212/101].

### `allusion-and-wordplay`
- **Form:** Allusions to Rosalía de Castro, Castelao, Eduardo Pondal (author of the anthem's words) [V-doc romance.md §6.1], the *Nunca Máis* movement after the 2002 *Prestige* oil spill [I], folk songs and proverbs.
- **Use:** Understanding allusions in literature, headlines, satire and popular culture [I].
- **Pitfalls:** All groups miss references without the cultural background; Spanish speakers know some through Spanish media but not the Galician framing [I].
- **Teach and prove:** Identify the source of a cited allusion (choose). Recognition first; one productive use = an allusion explained in the learner's own Galician words.
- **Sources:** romance.md §6.1 [V-doc]; [I] for *Nunca Máis*.

### `building-consensus`
- **Form:** *punto en común*, *chegar a un acordo*, *consenso*, *acordo* (*estar de acordo*), summaries with *entón* and conditional proposals [I].
- **Use:** Guiding a complex discussion towards agreement [I].
- **Pitfalls:** Spanish speakers write *acuerdo*; Galician *acordo* [I]. English speakers push for a decision too directly; Hindi and Chinese speakers may avoid stating disagreement openly [I]. Pragmatic: French and Brazilian Portuguese speakers may state the compromise as their own position rather than as a summary of both sides [I].
- **Teach and prove:** Scene target: bring two positions to agreement; choose-the-move item. One productive use = a reply that contains a Form marker, uses the scene's address form, and meets the LLM-rubric criterion "restates both positions and proposes a compromise".
- **Sources:** CEFR shared id [V-doc can-do.md].

### `explaining-how-a-text-works`
- **Form:** Analytical labels: *ton*, *rexistro*, *ironía*, *nesgo* (bias), *punto de vista*, *intención* [I].
- **Use:** Explaining slant, register and irony in a text (mediation) [I].
- **Pitfalls:** Learners summarise instead of analysing (all groups) [I]. Spanish speakers write *sesgo* for *nesgo* [I]. Pragmatic: Hindi and Chinese speakers may avoid naming a text's bias directly, and French speakers may analyse style at the cost of slant [I].
- **Teach and prove:** Analyse a cited text (typed answer); choose the best description of its slant. One productive use = a correct analytical point in Galician.
- **Sources:** CEFR shared id [V-doc can-do.md].

### `fine-modification`
- **Form:** Degree and qualifying words: *ben*, *abondo*, *dabondo*, *algo*, *un chisco*, *un pouco*, *de todo*, *máis ben* [I].
- **Use:** Precise qualifying and intensifying [I].
- **Pitfalls:** Spanish speakers overuse *bastante* and *un poco*; Galician has *abondo* and *un chisco* [I]. *máis* against *mais* is a diacritic trap for all groups [I].
- **Teach and prove:** Choose the modifier for a stated degree; rewrite a claim more precisely. One productive use = an accurate modifier in context.
- **Sources:** CEFR shared id [V-doc can-do.md]; RAG dictionary [I].

### `genre-conventions`
- **Form:** Genre labels and structures: *informe*, *recensión*, *discurso*, *ensaio*, *artigo de opinión*, *carta ao director* [I].
- **Use:** Writing and recognising the conventions of reports, reviews, speeches and essays [I].
- **Pitfalls:** Transferring native-language conventions (all groups); Spanish speakers write *reseña* for *recensión* [I]. Pragmatic: Hindi and Chinese speakers may open with long contextual framing where a Galician *informe* states its purpose first; English speakers write reviews more personally than a Galician *recensión* [I].
- **Teach and prove:** Write a short text in a named genre; choose the conventional opening. One productive use = a text that follows the genre's structure.
- **Sources:** CEFR shared id [V-doc can-do.md].

### `managing-online-friction`
- **Form:** *desculpa*, *perdoa*, *mal entendido*, *intención*, *razón* (*ter razón*) [I].
- **Use:** Handling misunderstandings and emotional reactions online [I].
- **Pitfalls:** Escalating with bare imperatives; English speakers' sarcasm misread [I]. Spanish speakers write *perdona* [I]. Pragmatic: English and Chinese speakers may use indirectness that reads as cold in Galician threads; Brazilian Portuguese speakers may use warmth markers (diminutives, emoji) where the thread is formal [I].
- **Teach and prove:** Scene target: de-escalate a comment thread; choose-the-move item. One productive use = a reply that contains an apology or acknowledgement marker from the Form list, no bare imperative, the register of the thread (ti or vostede), and meets the LLM-rubric criterion "acknowledges the other person's point and lowers the tone".
- **Sources:** CEFR shared id [V-doc can-do.md].

### `self-repair-and-restructuring`
- **Form:** *digo*, *quero dicir*, *mellor dito*, *como se di*, *isto*, *ou sexa* [I].
- **Use:** Restructuring around a difficulty smoothly without leaving Galician [I].
- **Pitfalls:** Switching to Spanish under pressure, especially Spanish speakers [I]; English speakers use *like* fillers [I].
- **Teach and prove:** Say-it with a planned gap; scene target. One productive use = a smooth self-repair in Galician.
- **Sources:** CEFR shared id [V-doc can-do.md].

### `social-meaning-of-variation`
- **Form:** Labels: *neofalantes* (new speakers), gheada, seseo, *castrapo* (a mixed variety term), Spanish-origin forms [I].
- **Use:** Discussing what variation signals in Galicia, with respect [V-doc brief §6].
- **Pitfalls:** Judging or mocking speakers, which Okiri never does [V-doc brief §6]. Spanish speakers may bring Spanish stereotypes of Galician speech [I].
- **Teach and prove:** Discussion or mediation task about a cited source; choose-the-description item. One productive use = a reply that uses at least one Form label correctly, attributes the view to the source, and meets the LLM-rubric criterion "describes the variety without judging its speakers".
- **Sources:** Brief §6 [V-doc].

### `institutional-and-diplomatic-register`
- **Form:** Institutions: Xunta, Parlamento de Galicia, DOG (Diario Oficial de Galicia) [V-doc map §7 for the DOG]; text types *orde*, *decreto*, *resolución*; formal address with *vostede* and *vostedes* [I].
- **Use:** Understanding and writing to the Xunta, Parliament and courts [I].
- **Pitfalls:** Spanish speakers write Spanish forms (*orden*, *resolución* with Spanish morphology) [I]. English speakers underestimate formality [I].
- **Teach and prove:** Read a cited official text; write a formal request. One productive use = a formal paragraph in correct institutional register.
- **Sources:** Map §7 [V-doc]; [I].

### `cross-cultural-mediation`
- **Form:** Diaspora references: Buenos Aires, Montevideo, Havana, Switzerland [I]; *morriña* [V-doc brief §6].
- **Use:** Mediating between Galician-speaking and other communities, including the diaspora [I].
- **Pitfalls:** Clichés about emigration and *morriña*, which the brief says to treat with warmth, not cliché [V-doc brief §6]. Spanish speakers in Argentina may know the use of *gallego* for any Spaniard [I].
- **Teach and prove:** Mediation task between two characters; choose-the-move item. One productive use = a reply that relays each side's point in the other's terms, uses the address form the scene requires, and meets the LLM-rubric criterion "accurate to both sides, no cliché about emigration or *morriña*".
- **Sources:** Brief §6 [V-doc].
